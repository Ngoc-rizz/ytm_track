import 'package:flutter/material.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_model.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_sort_option.dart';
import 'package:ytm_tracker/features/analytics/presentation/utils/format_vvideo_item.dart';

class VideoListItem extends StatefulWidget {
  const VideoListItem({
    super.key,
    required this.video,
    required this.sortOption,
    this.onTap,
    this.onDelete,
    this.isRevealed = false,
    this.onReveal,
    this.onHide,
  });

  final VideoModel video;
  final VideoSortOption sortOption;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final bool isRevealed;
  final VoidCallback? onReveal;
  final VoidCallback? onHide;

  @override
  State<VideoListItem> createState() => _VideoListItemState();
}

class _VideoListItemState extends State<VideoListItem>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _slideAnimation = Tween<double>(
      begin: 0,
      end: -68,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(VideoListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRevealed != oldWidget.isRevealed) {
      widget.isRevealed ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete() async {
    widget.onHide?.call();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xóa video'),
        content: const Text('Bạn có chắc muốn xóa video này không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirm == true) widget.onDelete?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) => _dragOffset += details.delta.dx,
      onHorizontalDragEnd: (_) {
        if (_dragOffset < -40) {
          widget.onReveal?.call();
        } else if (_dragOffset > 40) {
          widget.onHide?.call();
        }
        _dragOffset = 0;
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Opacity(
                    opacity: _opacityAnimation.value,
                    child: GestureDetector(
                      onTap: widget.isRevealed ? _confirmDelete : null,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.25),
                          border: Border.all(
                            color: Colors.red.withValues(alpha: 0.4),
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.redAccent,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(_slideAnimation.value, 0),
                child: child,
              ),
            ],
          );
        },
        child: _buildItem(),
      ),
    );
  }

  Widget _buildItem() {
    final metric = FormatVideo.metricText(widget.video, widget.sortOption);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      height: 72,
      decoration: BoxDecoration(
        color: AppColors.cardSurface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.azureMist.withValues(alpha: 0.12)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isRevealed ? () => widget.onHide?.call() : widget.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Row(
            children: [
              SizedBox(
                width: 100,
                height: 72,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: ShaderMask(
                    shaderCallback: (rect) => LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.transparent,
                        AppColors.cardSurface.withAlpha(30),
                        AppColors.cardSurface.withAlpha(160),
                        AppColors.cardSurface,
                      ],
                      stops: const [0.0, 0.25, 0.65, 0.95],
                    ).createShader(rect),
                    blendMode: BlendMode.srcOver,
                    child: OverflowBox(
                      maxWidth: 100 * 1.4,
                      maxHeight: 72 * 1.4,
                      alignment: Alignment.centerLeft,
                      child: Transform.scale(
                        scaleX: 1.78,
                        scaleY: 1.5,
                        alignment: Alignment.center,
                        child: Image.network(
                          widget.video.thumbnailUrl,
                          width: 100,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: AppColors.icyBlue.withAlpha(50),
                            child: const Icon(
                              Icons.music_note,
                              color: AppColors.icyBlue,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.video.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.azureMist,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.video.channelName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.icyBlue,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              if (metric.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 16, left: 8),
                  child: Text(
                    metric,
                    style: const TextStyle(
                      color: AppColors.icyBlue,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
