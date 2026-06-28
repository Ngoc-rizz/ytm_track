import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/auth/presentation/providers/auth_provider.dart';
import 'package:ytm_tracker/features/settings/presentation/providers/settings_provider.dart';
import 'package:ytm_tracker/pages/home_page.dart';
import 'package:ytm_tracker/pages/login_page.dart';
import 'package:ytm_tracker/pages/profile_page.dart';
import 'package:ytm_tracker/pages/settings_page.dart';
import 'package:ytm_tracker/shared/widgets/app_background_wrapper.dart';
import 'package:ytm_tracker/shared/widgets/persistent_app_header.dart';
import 'package:ytm_tracker/shared/widgets/bottom_nav_bar.dart';
import 'pages/analytics_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingProvider);
    final userFont = settings.fontFamily;

    final TextTheme baseTextTheme = ThemeData.dark().textTheme;

    TextTheme buildTextTheme(String? fontName) {
      if (fontName == null || fontName.isEmpty || fontName == 'System') {
        return baseTextTheme;
      }
      try {
        return GoogleFonts.getTextTheme(fontName, baseTextTheme);
      } catch (e) {
        return baseTextTheme;
      }
    }

    final authState = ref.watch(authProvider);
    return MaterialApp(
      title: 'YTM Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(textTheme: buildTextTheme(userFont)),
      home: authState.isAuthenticated ? const MainPage() : const LoginPage(),
    );
  }
}

class MainPage extends ConsumerStatefulWidget {
  const MainPage({super.key});

  @override
  ConsumerState<MainPage> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage> {
  int _currentIdx = 0;
  final List<String> _titles = ["YTM Tracker", "Analytics", "Settings"];

  void _onTabTapped(int index) {
    setState(() => _currentIdx = index);
  }

  Widget _buildPage(int index, Widget page) {
    final bool active = _currentIdx == index;
    return IgnorePointer(
      ignoring: !active,
      child: AnimatedOpacity(
        opacity: active ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.of(context).padding.top + 56),
        child: PersistentAppHeader(
          title: _titles[_currentIdx],
          onMenuSelected: (action) {
            switch (action) {
              case 'profile':
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const ProfilePage()));
                break;
              case 'settings':
                _onTabTapped(2);
                break;
              case 'logout':
                ref.read(authProvider.notifier).logout();
                break;
            }
          },
        ),
      ),
      body: AppBackgroundWrapper(
        child: Stack(
          children: [
            _buildPage(0, const HomePage()),
            _buildPage(1, const AnalyticsPage()),
            _buildPage(2, const SettingsPage()),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIdx: _currentIdx,
        onTap: _onTabTapped,
      ),
    );
  }
}
