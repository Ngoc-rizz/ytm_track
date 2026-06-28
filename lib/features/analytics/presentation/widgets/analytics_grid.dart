import 'package:flutter/material.dart';
import 'glass_card.dart';

class AnalyticsGrid extends StatelessWidget {
  const AnalyticsGrid({super.key, required this.data});

  final dynamic data;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.95,
      children: [
        GlassCard(
          value: data.totalMinutesStreamed.toString(),
          percent: '',
          label: 'minutes streamed',
          icon: Icons.timer,
        ),
        GlassCard(
          value: data.totalHoursStreamed.toString(),
          percent: '',
          label: 'hours streamed',
          icon: Icons.hourglass_empty,
        ),
        GlassCard(
          value: data.totalStreams.toString(),
          percent: '',
          label: 'streams',
          icon: Icons.play_circle_outline,
        ),
        GlassCard(
          value: data.totalTracks.toString(),
          percent: '',
          label: 'tracks',
          icon: Icons.music_note,
        ),
        GlassCard(
          value: data.totalArtists.toString(),
          percent: '',
          label: 'artists',
          icon: Icons.person_outline,
        ),
        GlassCard(
          value: data.totalDaysStreamed.toString(),
          percent: '',
          label: 'days',
          icon: Icons.calendar_today_outlined,
        ),
      ],
    );
  }
}
