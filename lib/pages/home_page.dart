import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/analytics/presentation/providers/video_list_provider.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/video_list_item.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/video_sort_ui.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  int? _revealedIndex;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      _revealedIndex = null;
      ref.read(videoListProvider.notifier).fetchVideos();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    _revealedIndex = null;
    await ref.read(videoListProvider.notifier).fetchVideos(isRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    final videoListState = ref.watch(videoListProvider);

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        color: AppColors.strongCyan,
        backgroundColor: AppColors.cardSurface.withValues(alpha: 0.5),
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardSurface.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.azureMist.withValues(alpha: 0.12),
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() {});
                          ref
                              .read(videoListProvider.notifier)
                              .updateSearch(val);
                        },
                        style: const TextStyle(color: AppColors.azureMist),
                        decoration: InputDecoration(
                          hintText: 'Search songs, artists...',
                          hintStyle: const TextStyle(
                            color: AppColors.icyBlue,
                            fontSize: 14,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.strongCyan,
                            size: 20,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: AppColors.icyBlue,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    ref
                                        .read(videoListProvider.notifier)
                                        .updateSearch('');
                                    setState(() {});
                                  },
                                )
                              : null,
                          // Tắt các thuộc tính fill cũ của InputDecoration để ăn theo Container cha
                          filled: false,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Text(
                          'Tracks History',
                          style: TextStyle(
                            color: AppColors.azureMist,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.inkBlack.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.strongCyan.withValues(alpha: 0.1),
                          width: 1.0,
                        ),
                      ),
                      child: VideoSortUi(
                        currentOption: videoListState.sortType,
                        onOptionChanged: (newOption) {
                          ref
                              .read(videoListProvider.notifier)
                              .changeSort(newOption);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            videoListState.isLoading
                ? const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 64.0),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.strongCyan,
                        ),
                      ),
                    ),
                  )
                : videoListState.filteredList.isEmpty
                ? const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 64.0),
                      child: Center(
                        child: Text(
                          'No songs found',
                          style: TextStyle(
                            color: AppColors.icyBlue,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  )
                : SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final video = videoListState.filteredList[index];
                        return VideoListItem(
                          video: video,
                          sortOption: videoListState.sortType,
                          isRevealed: _revealedIndex == index,
                          onReveal: () =>
                              setState(() => _revealedIndex = index),
                          onHide: () => setState(() => _revealedIndex = null),
                          onDelete: () async {
                            setState(() => _revealedIndex = null);
                            await ref
                                .read(videoListProvider.notifier)
                                .deleteVideo(video.youtubeVideoId);
                            await ref
                                .read(videoListProvider.notifier)
                                .fetchVideos();
                          },
                        );
                      }, childCount: videoListState.filteredList.length),
                    ),
                  ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }
}
