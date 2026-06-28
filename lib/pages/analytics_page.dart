import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/analytics_grid.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/listening_clock_card.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/time_filter_dropdown.dart';
import 'package:ytm_tracker/features/analytics/presentation/widgets/time_navigator.dart';

class AnalyticsPage extends ConsumerStatefulWidget {
  const AnalyticsPage({super.key});

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage> {
  String _currentPeriod = 'day';
  DateTime _focusedDate = DateTime.now();
  bool _isRefreshing = false;

  bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _refreshData() async {
    setState(() => _isRefreshing = true);

    await ref
        .read(analyticsProvider.notifier)
        .fetchAnalyticsData(
          timeFrame: _currentPeriod,
          date: _focusedDate,
          isRefresh: true,
        );
    setState(() => _isRefreshing = false);
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(analyticsProvider.notifier)
          .fetchAnalyticsData(timeFrame: _currentPeriod, date: _focusedDate),
    );
  }

  @override
  Widget build(BuildContext context) {
    final analyticsState = ref.watch(analyticsProvider);

    final data = analyticsState.valueOrNull;
    final isInitialLoading = analyticsState.isLoading;
    final hasError = analyticsState.hasError;

    return Scaffold(
      backgroundColor: Colors.transparent,

      bottomNavigationBar: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: AppColors.inkBlack.withValues(alpha: 0.7),
          border: Border(
            top: BorderSide(
              color: AppColors.azureMist.withValues(alpha: 0.08),
              width: 1.0,
            ),
          ),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TimeFilterDropdown(
                initialPeriod: _currentPeriod,
                onChanged: (String newPeriod) {
                  setState(() {
                    _currentPeriod = newPeriod;
                  });
                  ref
                      .read(analyticsProvider.notifier)
                      .fetchAnalyticsData(
                        timeFrame: newPeriod,
                        date: _focusedDate,
                      );
                },
              ),
              const SizedBox(width: 8),

              Flexible(
                child: TimeNavigator(
                  currentPeriod: _currentPeriod,
                  focusedDate: _focusedDate,
                  onDateChanged: (newDate) {
                    setState(() {
                      _focusedDate = newDate;
                    });
                    _refreshData();
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // 2. Sử dụng hệ CustomScrollView (Sliver) - Giải pháp tối thượng chống sập layout và tràn pixel
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.strongCyan,
          onRefresh: _refreshData,
          child: Column(
            children: [
              // Thanh trạng thái loading vẫn nằm cố định trên cùng, độc lập với vùng cuộn
              if (_isRefreshing)
                const LinearProgressIndicator(
                  color: AppColors.strongCyan,
                  backgroundColor: Colors.transparent,
                  minHeight: 2,
                )
              else
                const SizedBox(height: 2),

              // Dùng Expanded bọc CustomScrollView để nó chiếm trọn phần không gian còn lại một cách an toàn
              Expanded(
                child: hasError
                    ? CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: Text(
                                'An error occurred: ${analyticsState.error}',
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          ),
                        ],
                      )
                    : CustomScrollView(
                        // Thuộc tính ép buộc để kéo RefreshIndicator luôn chạy ổn định
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 8.0,
                            ),
                            sliver: SliverList(
                              delegate: SliverChildListDelegate([
                                if (data != null) ...[
                                  // Bọc trong một Block an toàn để Grid tính toán layout không bị lỗi RenderBox
                                  AnalyticsGrid(data: data),
                                  const SizedBox(height: 32),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Listening clocks',
                                        style: TextStyle(
                                          color: AppColors.azureMist,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (isInitialLoading)
                                        const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            color: AppColors.strongCyan,
                                            strokeWidth: 2,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  ListeningClockCard(
                                    title: 'streams',
                                    hourlyData: data.hourlyStreams,
                                    currentPeriod: _currentPeriod,
                                    isToday: isSameDay(
                                      _focusedDate,
                                      DateTime.now(),
                                    ),
                                  ),
                                  ListeningClockCard(
                                    title: 'minutes streamed',
                                    hourlyData: data.hourlyMinutes,
                                    currentPeriod: _currentPeriod,
                                    isToday: isSameDay(
                                      _focusedDate,
                                      DateTime.now(),
                                    ),
                                  ),
                                ] else ...[
                                  const Padding(
                                    padding: EdgeInsets.only(top: 140.0),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.strongCyan,
                                      ),
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 16),
                              ]),
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
