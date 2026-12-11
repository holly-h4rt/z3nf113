import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:z3nf113/services/archive_service.dart';
import 'package:z3nf113/services/backup_secrets_codec.dart';
import 'package:z3nf113/services/crypt/crypt_mount.dart';
import 'package:z3nf113/services/crypt/crypt_mount_service.dart';
import 'package:z3nf113/services/crypt/crypt_operations.dart';
import 'package:z3nf113/services/crypt/vault_crypt_service.dart';

/// 保险箱「便携备份 → 恢复」的回归。
///
/// 覆盖用户反馈：备份成功后删掉沙盒加密列表里的文件，再从备份导入恢复 ——
/// 提示「恢复成功」、条目数量也对，但**沙盒加密列表里看不到恢复回来的文件**。
///
/// 根因：[VaultCryptService.importBackup] 里的 `saveMountPoints(const [])`
/// （语义是「主密码可能已随备份变化 → 旧挂载点全部作废」）会把**沙盒挂载点**
/// 与原地加密挂载点**一并清空**（两者同表存储），而它注释里那句
/// 「沙盒挂载点由 ensureSandboxMount 按需重建」其实**没有任何人调用**：
/// 保险箱列表 `vault_explorer_screen._loadCryptSandboxRecords` 是直接读
/// `CryptMountService.loadMountPoints()` 找 `isSandboxMode` 挂载点的，
/// 查不到就 `return const []`。密文其实已经写回磁盘，只是列表列不出来。
///
/// 这里钉住恢复后的**不变式**（比断言 UI 更稳）：挂载点登记表里必须存在沙盒
/// 挂载点，且它拿到的密钥能解开备份里的密文（解出的文件名 == 原文件名）。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const backupPass = 'backup-pass';

  late Directory tmp; // 代替 getApplicationDocumentsDirectory()
  late String sandboxDir; // tmp/vault_crypt

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      VaultCryptService.kMasterPasswordKey: 'master-pw',
      VaultCryptService.kMasterSaltKey: 'master-salt',
    });
    FlutterSecureStorage.setMockInitialValues({});
    tmp = await Directory.systemTemp.createTemp('vault_backup_');
    VaultCryptService.sandboxDocsDirOverride = tmp.path;
    sandboxDir = await VaultCryptService.instance.getSandboxDir();
  });

  tearDown(() async {
    VaultCryptService.sandboxDocsDirOverride = null;
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  /// 模拟保险箱列表的读法：**直接看登记表**，不经 `ensureSandboxMount()`。
  /// （`listSandboxFiles()` 会顺手把挂载点建出来，会掩盖这个 bug。）
  Future<CryptMountPoint?> sandboxMountFromRegistry() async {
    final mounts = await CryptMountService.loadMountPoints();
    for (final m in mounts) {
      if (m.isSandboxMode) return m;
    }
    return null;
  }

  Future<List<File>> sandboxCipherFiles() async {
    if (!await Directory(sandboxDir).exists()) return const <File>[];
    return Directory(sandboxDir)
        .listSync()
        .whereType<File>()
        .where((f) => p.basename(f.path) != '.nomedia')
        .toList();
  }

  test('备份 → 删文件 → 恢复：沙盒挂载点必须重建，列表能解出恢复的文件', () async {
    // 1) 造一份沙盒密文（等同用户「导入文件到保险箱」）
    final src = File(p.join(tmp.path, 'secret.mp4'));
    await src.writeAsBytes(List.filled(4096, 7));
    await VaultCryptService.instance.encryptToSandbox(sourcePath: src.path);
    expect(await src.exists(), isFalse, reason: '沙盒加密应把原文件移走');

    final before = await sandboxCipherFiles();
    expect(before, hasLength(1), reason: '沙盒里应有 1 份密文');
    expect(await sandboxMountFromRegistry(), isNotNull,
        reason: '前置：加密后登记表里应有沙盒挂载点');

    // 2) 导出备份
    final zip = await VaultCryptService.instance.exportBackup(
      p.join(tmp.path, 'backup'),
      passphrase: backupPass,
    );
    expect(File(zip).existsSync(), isTrue, reason: '备份包应落盘');

    // 3) 用户把沙盒加密列表里的文件删掉
    for (final f in before) {
      await f.delete();
    }
    expect(await sandboxCipherFiles(), isEmpty);

    // 4) 从备份导入恢复
    final imported = await VaultCryptService.instance.importBackup(
      zip,
      askPassphrase: (_) async => backupPass,
    );
    expect(imported, 1, reason: '提示给用户的条目数');
    expect(await sandboxCipherFiles(), hasLength(1),
        reason: '密文应已写回沙盒目录');

    // 5) 关键不变式：登记表里必须重新出现沙盒挂载点。
    //    缺了它，保险箱列表 `_loadCryptSandboxRecords` 会直接返回空 ——
    //    正是用户看到的「提示成功但列表里没有文件」。
    final sandbox = await sandboxMountFromRegistry();
    expect(sandbox, isNotNull,
        reason: '恢复后没有沙盒挂载点 → 保险箱列表必然为空');
    expect(sandbox!.physicalPath, sandboxDir);
    expect(sandbox.isSandboxMode, isTrue);
    expect(sandbox.config.password, isNotEmpty,
        reason: '挂载点必须带上（刚恢复的）主密码，否则解不开备份里的密文');

    // 6) 列表真的能列出恢复回来的文件（等价的 _loadCryptSandboxRecords 调用）
    final entries =
        await CryptDirectoryLister(sandbox).listDirectory(sandbox.physicalPath);
    expect(entries.map((e) => e.name), contains('secret.mp4'),
        reason: '恢复后必须能解出原文件名，而不是密文名/空列表');
  });

  test('空沙盒也能导出/导入，不报错也不留下坏状态', () async {
    final zip = await VaultCryptService.instance.exportBackup(
      p.join(tmp.path, 'backup'),
      passphrase: backupPass,
    );
    expect(
      await VaultCryptService.instance.importBackup(
        zip,
        askPassphrase: (_) async => backupPass,
      ),
      0,
    );
    expect(await sandboxCipherFiles(), isEmpty);
  });

  test('恶意备份条目不能写出沙盒（Zip Slip）', () async {
    // 先放一份合法密文，确认被拒绝的导入不会先清空现有保险箱。
    final src = File(p.join(tmp.path, 'keep.txt'));
    await src.writeAsString('keep');
    await VaultCryptService.instance.encryptToSandbox(sourcePath: src.path);
    expect(await sandboxCipherFiles(), hasLength(1));

    final evil = Archive()
      ..addFile(ArchiveFile('sandbox/../escaped.txt', 4, utf8.encode('evil')));
    final zipPath = p.join(tmp.path, 'evil.zip');
    await File(zipPath).writeAsBytes(ZipEncoder().encode(evil)!);

    await expectLater(
      VaultCryptService.instance.importBackup(zipPath),
      throwsA(isA<ArchiveUnsafeEntryException>()),
    );

    expect(File(p.join(tmp.path, 'escaped.txt')).existsSync(), isFalse,
        reason: '../ 条目不能写到沙盒之外');
    expect(await sandboxCipherFiles(), hasLength(1),
        reason: '条目校验发生在清空沙盒之前，现有密文必须保留');
  });

  test('恢复后主密码换成备份里的那一组（挂载点重建用的是新密码）', () async {
    // 备份时用 A 密码
    final src = File(p.join(tmp.path, 'a.txt'));
    await src.writeAsString('vault content');
    await VaultCryptService.instance.encryptToSandbox(sourcePath: src.path);
    final zip = await VaultCryptService.instance.exportBackup(
      p.join(tmp.path, 'backupA'),
      passphrase: backupPass,
    );

    // 用户把当前主密码改成了 B（模拟换机/改密码后误导入旧备份）
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(VaultCryptService.kMasterPasswordKey, 'other-pw');

    await VaultCryptService.instance.importBackup(
      zip,
      askPassphrase: (_) async => backupPass,
    );

    final sandbox = await sandboxMountFromRegistry();
    expect(sandbox, isNotNull);
    expect(sandbox!.config.password, 'master-pw',
        reason: '必须用备份里的主密码重建，否则恢复出来的密文永远解不开');
    final entries =
        await CryptDirectoryLister(sandbox).listDirectory(sandbox.physicalPath);
    expect(entries.map((e) => e.name), contains('a.txt'));
  });

  test('导出的配置块已加密，包内不出现明文主密码/盐', () async {
    final zip = await VaultCryptService.instance.exportBackup(
      p.join(tmp.path, 'backup'),
      passphrase: backupPass,
    );
    final archive = ZipDecoder().decodeBytes(await File(zip).readAsBytes());
    final cfg = archive.firstWhere((f) => f.name == 'crypt_config.json');
    final raw = utf8.decode(cfg.content as List<int>);

    expect(raw, isNot(contains('master-pw')), reason: '明文里不能出现主密码');
    expect(raw, isNot(contains('master-salt')), reason: '明文里不能出现盐');

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    expect(decoded['scheme'], BackupSecretsCodec.scheme);
    final config = await BackupSecretsCodec.decrypt(decoded, backupPass);
    expect(config['password'], 'master-pw',
        reason: '用备份口令应能解出真实主密码');
  });

  test('口令错误会重试；取消导入不改动现有沙盒', () async {
    final src = File(p.join(tmp.path, 'keep.txt'));
    await src.writeAsString('keep');
    await VaultCryptService.instance.encryptToSandbox(sourcePath: src.path);
    expect(await sandboxCipherFiles(), hasLength(1));

    final zip = await VaultCryptService.instance.exportBackup(
      p.join(tmp.path, 'backup'),
      passphrase: 'right-pass',
    );

    // 第一次输错、第二次输对：应当成功，且第二次回调要带 wrong=true。
    final asked = <bool>[];
    final imported = await VaultCryptService.instance.importBackup(
      zip,
      askPassphrase: (wrong) async {
        asked.add(wrong);
        return asked.length == 1 ? 'wrong-pass' : 'right-pass';
      },
    );
    expect(imported, 1);
    expect(asked, [false, true], reason: '第二次回调应标记上一次口令错误');

    // 用户取消口令：抛异常且不清空沙盒。
    final beforeCancel = await sandboxCipherFiles();
    await expectLater(
      VaultCryptService.instance.importBackup(
        zip,
        askPassphrase: (_) async => null,
      ),
      throwsA(isA<BackupPassphraseCancelledException>()),
    );
    expect(await sandboxCipherFiles(), hasLength(beforeCancel.length),
        reason: '取消口令不得清空现有沙盒');
  });
}
