import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/core/network/dio_client.dart';
import 'package:ytm_tracker/features/analytics/data/datasources/videos_list_remote_datasource.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_model.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_sort_option.dart';

class VideoListState {
  final List<VideoModel> originalList;
  final List<VideoModel> filteredList;
  final VideoSortOption sortType;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;
  final bool isRefreshing;

  VideoListState({
    this.originalList = const [],
    this.filteredList = const [],
    this.sortType = VideoSortOption.recentlyPlayed,
    this.searchQuery = '',
    this.isLoading = false,
    this.errorMessage,
    this.isRefreshing = false,
  });

  VideoListState copyWith({
    List<VideoModel>? originalList,
    List<VideoModel>? filteredList,
    VideoSortOption? sortType,
    String? searchQuery,
    bool? isLoading,
    bool? isRefreshing,
    String? errorMessage,
  }) {
    return VideoListState(
      originalList: originalList ?? this.originalList,
      filteredList: filteredList ?? this.filteredList,
      sortType: sortType ?? this.sortType,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

final videoListProvider =
    StateNotifierProvider<VideoListNotifier, VideoListState>((ref) {
      final dio = DioClient().dio;
      return VideoListNotifier(VideosListRemoteDataSource(dio));
    });

class VideoListNotifier extends StateNotifier<VideoListState> {
  VideoListNotifier(this._dataSource) : super(VideoListState());

  final VideosListRemoteDataSource _dataSource;

  Future<void> deleteVideo(String videoId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final isSuccess = await _dataSource.deleteVideo(videoId);
      if (isSuccess) {
        state = state.copyWith(isLoading: false);
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to delete video',
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> fetchVideos({bool isRefresh = false}) async {
    if (isRefresh) {
      state = state.copyWith(isRefreshing: true, errorMessage: null);
    } else {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final videos = await _dataSource.fetchVideos();

      state = state.copyWith(
        originalList: videos,
        isLoading: false,
        isRefreshing: false,
      );
      _applyFilterAndSort(videos, state.sortType, state.searchQuery);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        errorMessage: e.toString(),
      );
    }
  }

  void changeSort(VideoSortOption type) {
    _applyFilterAndSort(state.originalList, type, state.searchQuery);
  }

  void updateSearch(String query) {
    _applyFilterAndSort(state.originalList, state.sortType, query);
  }

  void _applyFilterAndSort(
    List<VideoModel> list,
    VideoSortOption sortType,
    String query,
  ) {
    var sortedList = list
        .where(
          (v) =>
              v.title.toLowerCase().contains(query.toLowerCase()) ||
              v.channelName.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    switch (sortType) {
      case VideoSortOption.recentlyPlayed:
        sortedList.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;

      case VideoSortOption.playCount:
        sortedList.sort((a, b) => b.playCount.compareTo(a.playCount));
        break;

      case VideoSortOption.totalDuration:
        sortedList.sort(
          (a, b) => b.totalDurationSpent.compareTo(a.totalDurationSpent),
        );
        break;

      case VideoSortOption.name:
        sortedList.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
        break;
    }

    state = state.copyWith(
      originalList: list,
      filteredList: sortedList,
      sortType: sortType,
      searchQuery: query,
    );
  }
}
