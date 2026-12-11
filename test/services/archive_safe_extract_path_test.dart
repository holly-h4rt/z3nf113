/// 压缩包条目路径安全校验回归（Zip Slip）。
///
/// 旧实现直接 `p.join(destinationDir, entry.name)`：条目名里的 `../` 或
/// 绝对路径会把文件写到目标目录之外。新实现要求所有条目名都经过
/// [ArchiveService.safeExtractPath]，本测试钉住经典绕过样本必须被拒绝。
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:z3nf113/services/archive_service.dart';

void main() {
  const root = '/storage/emulated/0/Download';
  String expected(String rel) => p.normalize(p.absolute(p.join(root, rel)));

  test('根内普通路径放行', () {
    expect(ArchiveService.safeExtractPath(root, 'a/b/c.txt'), expected('a/b/c.txt'));
    expect(ArchiveService.safeExtractPath(root, 'folder/'), expected('folder'));
    expect(ArchiveService.safeExtractPath(root, './a/b.txt'), expected('a/b.txt'));
    expect(ArchiveService.safeExtractPath(root, 'a//b.txt'), expected('a/b.txt'));
  });

  test('经典 Zip Slip 样本全部拒绝', () {
    expect(ArchiveService.safeExtractPath(root, '../evil.txt'), isNull);
    expect(ArchiveService.safeExtractPath(root, '../../evil.txt'), isNull);
    expect(ArchiveService.safeExtractPath(root, 'a/../../evil.txt'), isNull);
    expect(ArchiveService.safeExtractPath(root, 'a/../b.txt'), isNull,
        reason: '即使归一化后仍在根内也拒绝，避免符号链接竞态');
    expect(ArchiveService.safeExtractPath(root, '..'), isNull);
    expect(ArchiveService.safeExtractPath(root, 'a/..'), isNull);
  });

  test('绝对路径与反斜杠混淆拒绝', () {
    expect(ArchiveService.safeExtractPath(root, '/etc/passwd'), isNull);
    expect(ArchiveService.safeExtractPath(root, '//server/share/evil'), isNull);
    expect(ArchiveService.safeExtractPath(root, r'..\..\evil.txt'), isNull);
    expect(ArchiveService.safeExtractPath(root, r'a\..\b.txt'), isNull);
  });

  test('空名与 NUL 拒绝', () {
    expect(ArchiveService.safeExtractPath(root, ''), isNull);
    expect(ArchiveService.safeExtractPath(root, 'a\u0000b'), isNull);
  });

  test('根目录空操作条目识别', () {
    expect(ArchiveService.isNoopExtractEntry(''), isTrue);
    expect(ArchiveService.isNoopExtractEntry('.'), isTrue);
    expect(ArchiveService.isNoopExtractEntry('./'), isTrue);
    expect(ArchiveService.isNoopExtractEntry('/'), isTrue);
    expect(ArchiveService.isNoopExtractEntry('./a'), isFalse);
    expect(ArchiveService.isNoopExtractEntry('a/..'), isFalse);
  });

  test('Windows 盘符只在 Windows 上拒绝', () {
    if (Platform.isWindows) {
      expect(ArchiveService.safeExtractPath(root, r'C:\evil.txt'), isNull);
      expect(ArchiveService.safeExtractPath(root, 'C:/evil.txt'), isNull);
    } else {
      // POSIX 上 `C:` 是合法文件名，不应被误杀。
      expect(
        ArchiveService.safeExtractPath(root, 'C:evil.txt'),
        expected('C:evil.txt'),
      );
    }
  });
}
