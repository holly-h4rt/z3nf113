import 'package:flutter/material.dart';

/// 播放页进度组件：细进度条 + 当前进度/总时长标注。
///
/// 进度条是唯一承载 seek 手势的控件（点击/拖动），快按/慢按/长按/拖动走同一条
/// Listener 路径（见 [_seekPointerId] 注释）；其下两侧分别显示当前进度与总时长。
class AudioWaveformWidget extends StatefulWidget {
  final Duration position;
  final Duration duration;
  final Color accentColor;
  final ValueChanged<Duration> onSeek;
  final VoidCallback? onSeekStart;

  /// 拖动/点击被取消（既没落成 tap 也没落成 pan）时回调。
  ///
  /// 必须提供：调用方用 [onSeekStart] 把「正在拖动」标志置真、在 onSeek 里
  /// 复位；一旦手势被取消，onSeek 永不触发，标志会**永久卡在真**，进度流被
  /// 全部丢弃 ⇒ 歌词/进度条从此不再更新。之前只处理了 tap 取消，pan 取消
  /// （手指滑出控件又被父级接管）没有出口。
  final VoidCallback? onSeekCancel;

  /// 紧凑模式（横屏等矮视口）：进度条整体收缩。
  final bool compact;

  const AudioWaveformWidget({
    super.key,
    required this.position,
    required this.duration,
    required this.accentColor,
    required this.onSeek,
    this.onSeekStart,
    this.onSeekCancel,
    this.compact = false,
  });

  @override
  State<AudioWaveformWidget> createState() => _AudioWaveformWidgetState();
}

class _AudioWaveformWidgetState extends State<AudioWaveformWidget> {
  double? _dragPercentage;
  double? _pendingPositionPercentage;
  DateTime? _pendingSetTime;

  double get _trackHeight => widget.compact ? 12 : 16;

  /// 正在按压 / 拖动进度条的指针 id（只跟踪第一个按下的指针，避免多指互相打断）。
  ///
  /// 这里用 Listener 而不是 GestureDetector：后者若同时挂 tap 与 pan，两者会进
  /// 手势竞技场互相竞争 —— 慢点 / 长按时手指微动超过 touch slop，pan 抢占导致
  /// tap 被 cancel，而 cancel 回调会把共享的拖动值清空，抬起时无值可提交
  /// ⇒ 表现为「必须快按，慢按或长按进度条会弹回原点」。Listener 不参与竞技场，
  /// 快按 / 慢按 / 长按 / 拖动走同一条路径，行为一致。
  int? _seekPointerId;

  void _updateDragPercentage(Offset localPosition, double width) {
    if (width <= 0) return;
    setState(() {
      _dragPercentage = (localPosition.dx / width).clamp(0.0, 1.0);
      _pendingPositionPercentage = null;
    });
  }

  void _finalizeSeek(double safeDur) {
    if (_dragPercentage != null) {
      final targetMs = safeDur * _dragPercentage!;
      widget.onSeek(Duration(milliseconds: targetMs.toInt()));
      setState(() {
        _pendingPositionPercentage = _dragPercentage;
        _pendingSetTime = DateTime.now();
        _dragPercentage = null;
      });
    } else {
      // 没有落到有效拖动值时也必须给调用方一个出口，否则它那边置真的
      // 「正在拖动」标志会永久卡住，进度流被整段丢弃（见下方注释里的旧坑）。
      widget.onSeekCancel?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final safeDur = widget.duration.inMilliseconds > 0
        ? widget.duration.inMilliseconds.toDouble()
        : 1.0;

    if (_pendingPositionPercentage != null) {
      final targetMs = safeDur * _pendingPositionPercentage!;
      final diff = (widget.position.inMilliseconds - targetMs).abs();
      final elapsed = _pendingSetTime != null
          ? DateTime.now().difference(_pendingSetTime!).inMilliseconds
          : 1000;

      if (diff < 1200 || elapsed > 800) {
        _pendingPositionPercentage = null;
        _pendingSetTime = null;
      }
    }

    final percentage = _dragPercentage ??
        _pendingPositionPercentage ??
        (widget.position.inMilliseconds / safeDur).clamp(0.0, 1.0);

    final accent = widget.accentColor;

    // 进度条填充：水平强调色渐变。
    final trackFill = LinearGradient(
      colors: [accent, Color.lerp(accent, Colors.white, 0.35)!],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final track = MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (e) {
              if (_seekPointerId != null) return;
              _seekPointerId = e.pointer;
              widget.onSeekStart?.call();
              _updateDragPercentage(e.localPosition, constraints.maxWidth);
            },
            onPointerMove: (e) {
              if (_seekPointerId != e.pointer) return;
              _updateDragPercentage(e.localPosition, constraints.maxWidth);
            },
            onPointerUp: (e) {
              if (_seekPointerId != e.pointer) return;
              _seekPointerId = null;
              _finalizeSeek(safeDur);
            },
            onPointerCancel: (e) {
              if (_seekPointerId != e.pointer) return;
              _seekPointerId = null;
              setState(() {
                _dragPercentage = null;
              });
              widget.onSeekCancel?.call();
            },
            child: SizedBox(
              height: _trackHeight,
              child: Center(
                child: SizedBox(
                  height: 5,
                  width: constraints.maxWidth,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // 轨道底
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                      // 已播放填充
                      Positioned.fill(
                        child: FractionallySizedBox(
                          widthFactor: percentage,
                          alignment: Alignment.centerLeft,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: trackFill,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                      // 拖动把手
                      Align(
                        alignment: Alignment(percentage * 2 - 1, 0),
                        child: Container(
                          width: widget.compact ? 9 : 11,
                          height: widget.compact ? 9 : 11,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: accent,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

        // ── 时间标注：当前进度在左、总时长在右 ────────────────
        // 拖动中即时显示拖动目标时间（松手后由 position 流接管）。
        String fmt(double ms) {
          final d = Duration(milliseconds: ms.round());
          final h = d.inHours;
          final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
          final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
          return h > 0 ? '$h:$m:$s' : '$m:$s';
        }

        final shownMs = _dragPercentage != null
            ? safeDur * _dragPercentage!
            : widget.position.inMilliseconds.toDouble();
        final timeStyle = theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
          fontFeatures: const [FontFeature.tabularFigures()],
        );
        final timeRow = Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(fmt(shownMs), style: timeStyle),
              Text(fmt(safeDur), style: timeStyle),
            ],
          ),
        );

        return Column(
          children: [
            track,
            timeRow,
          ],
        );
      },
    );
  }
}
