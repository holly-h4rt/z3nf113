import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:z3nf113/l10n/generated/app_localizations.dart';

import '../../core/icon_fonts/broken_icons.dart';

/// 「版本更新」全屏页面（入口在左抽屉：设置 与 关于Z3nF113 之间）。
///
/// 仅展示硬编码的中英双语更新日志（最新版展开，旧版本默认折叠，可逐版复制）。
class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = L10n.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ui_view_update),
        centerTitle: true,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.msg305734ce,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          _buildChangelogList(theme, l10n),
        ],
      ),
    );
  }

  // ── 更新日志（自「关于」页迁移，硬编码中英双语，不走 l10n） ──────
  //
  // 上游 ZenFile 的旧版本日志（v3.8.8 及更早）已删除，只保留本分支自 v0.1.4 起的日志。
  // 当前版本**始终展开**；本分支的旧版本**保留**，默认**折叠**。
  // 每张卡片带复制按钮，把中英双语全文复制为**纯文本**；界面与复制文本同源
  // （都自 [_Changelog] 生成）。
  //
  // 换版时只做两件事：① 在 [_changelogs] **最前面**插入新版本的 [_Changelog]；
  // ② 把 [_latestChangelogVersion] 改成新版本号。其余卡片会自动变为折叠态。

  /// 当前版本（那张始终展开、不可折叠的卡片）的版本号。
  static const String _latestChangelogVersion = 'v0.1.6';

  /// 全部版本的更新日志，**最新在最前**。
  static const List<_Changelog> _changelogs = <_Changelog>[
    _v016,
    _v015,
    _v014,
  ];

  /// ── 当前版本：v0.1.6 ────────────────────────────────────────────────
  static const _Changelog _v016 = _Changelog(
    version: 'v0.1.6',
    date: '2026-12-10',
    en: [
      _ChangeSection('✨ Changes', [
        'Removed the audio spectrum visualization from the player',
      ]),
    ],
  );

  /// ── 上一版本：v0.1.5 ────────────────────────────────────────────────
  static const _Changelog _v015 = _Changelog(
    version: 'v0.1.5',
    date: '2026-12-10',
    en: [
      _ChangeSection('✨ Changes', [
        'Removed the obsolete aggregated netdisk feature (Quark / Aliyun Drive)',
        'Removed the unused microphone permission',
        'Upgraded the Android plugins and moved to AGP 9 built-in Kotlin',
        'Updated the file picker integration to the latest API',
      ]),
    ],
  );

  /// ── 上一版本：v0.1.4 ────────────────────────────────────────────────
  static const _Changelog _v014 = _Changelog(
    version: 'v0.1.4',
    date: '2026-12-08',
    en: [
      _ChangeSection('✨ Changes', [
        'Renamed the app to Z3nF113 with a new application ID (com.n1g31.z3nf113)',
        'Removed the online update check and APK download links',
        'Removed the social, contact, donation and share links from the About page',
        'Removed the Sound Meter tool from the toolbox, side drawer and feature search',
        'Removed the upstream changelog history; release notes now start at v0.1.4',
      ]),
    ],
  );

  /// 折叠状态：旧版本卡片默认收起，键为版本号（如 `v0.1.4`）。
  final Set<String> _expandedOldChangelogs = <String>{};

  void _toggleOldChangelog(String version) {
    setState(() {
      if (!_expandedOldChangelogs.remove(version)) {
        _expandedOldChangelogs.add(version);
      }
    });
  }

  /// 把某版本的更新日志（中英双语）复制成**纯文本**。
  ///
  /// 与屏幕展示同源（都从 [_Changelog] 生成）⇒ 粘出去的内容不会跟界面走偏；
  /// 不带任何界面文案，粘出去就是干净的 release notes。
  Future<void> _copyChangelogText(L10n l10n, _Changelog data) async {
    final buffer = StringBuffer()
      ..writeln('Z3nF113 ${data.version} (${data.date})')
      ..writeln();
    void writeSections(List<_ChangeSection> sections) {
      for (var k = 0; k < sections.length; k++) {
        if (k > 0) buffer.writeln();
        buffer.writeln(sections[k].title);
        for (final it in sections[k].items) {
          buffer.writeln('\u00b7 $it');
        }
      }
    }

    writeSections(data.en);

    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: buffer.toString().trimRight()));
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.msg4fb42e6e), // 「已复制到剪贴板」
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// 全部版本的更新日志列表：最新版展开，其余折叠。
  Widget _buildChangelogList(ThemeData theme, L10n l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final c in _changelogs)
          _buildChangelogCard(
            theme: theme,
            l10n: l10n,
            data: c,
            collapsible: c.version != _latestChangelogVersion,
          ),
      ],
    );
  }

  /// 一张更新日志卡片。
  ///
  /// [collapsible] 为 true = 旧版本（默认收起，点标题行展开）；
  /// false = 当前版本（始终展开，不给折叠入口）。
  Widget _buildChangelogCard({
    required ThemeData theme,
    required L10n l10n,
    required _Changelog data,
    required bool collapsible,
  }) {
    final expanded =
        !collapsible || _expandedOldChangelogs.contains(data.version);
    final textStyle = TextStyle(
      fontSize: 13.5,
      height: 1.6,
      color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
    );
    final dividerColor = theme.colorScheme.onSurface.withValues(alpha: 0.15);

    Widget item(String text) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('\u00b7 $text', style: textStyle),
        );
    Widget section(String title) => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 4),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
    Widget divider() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Container(height: 1, color: dividerColor),
        );
    /// 一个语言的全部分区（区间插分隔线）。
    List<Widget> sectionsOf(List<_ChangeSection> sections) {
      final out = <Widget>[];
      for (var k = 0; k < sections.length; k++) {
        if (k > 0) out.add(divider());
        out.add(section(sections[k].title));
        for (final t in sections[k].items) {
          out.add(item(t));
        }
      }
      return out;
    }

    final copyButton = IconButton(
      onPressed: () => _copyChangelogText(l10n, data),
      tooltip: l10n.ui_copy,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.all(4),
      constraints: const BoxConstraints(),
      icon: Icon(Broken.copy, size: 16, color: theme.colorScheme.primary),
    );

    final title = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            data.version,
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          data.date,
          style: TextStyle(
            fontSize: 12,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
      ],
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!collapsible)
            Row(
              children: [title, const Spacer(), copyButton],
            )
          else
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => _toggleOldChangelog(data.version),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          title,
                          const Spacer(),
                          Icon(
                            expanded
                                ? Icons.expand_less
                                : Icons.expand_more,
                            size: 20,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.55),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                copyButton,
              ],
            ),
          if (expanded) ...[
            const SizedBox(height: 14),
            ...sectionsOf(data.en),
          ],
        ],
      ),
    );
  }
}

/// 更新日志里的一个分区（标题 + 若干条目）。
class _ChangeSection {
  const _ChangeSection(this.title, this.items);

  final String title;
  final List<String> items;
}

/// 一个版本的完整更新日志（中文 + 英文双语，硬编码，不走 l10n）。
///
/// 界面与「复制按钮」的纯文本**都从这里生成** ⇒ 两处永远一致。
class _Changelog {
  const _Changelog({
    required this.version,
    required this.date,
    required this.en,
  });

  /// 形如 `v3.3.0`。同时用作折叠状态表的键。
  final String version;

  /// 形如 `2026-09-28`。
  final String date;

  final List<_ChangeSection> en;
}
