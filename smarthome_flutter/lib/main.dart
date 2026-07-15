import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n.dart';
import 'screens/devices.dart';
import 'screens/menu.dart';
import 'screens/profile.dart';
import 'screens/rooms.dart';
import 'screens/sign_in.dart';
import 'screens/statistics.dart';
import 'screens/welcome.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(SmartHomeApp(prefs: prefs));
}

class SmartHomeApp extends StatefulWidget {
  const SmartHomeApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<SmartHomeApp> createState() => _SmartHomeAppState();
}

class _SmartHomeAppState extends State<SmartHomeApp> {
  late final LanguageController lang = LanguageController(widget.prefs);

  // mapping state: chưa đăng nhập -> Welcome/SignIn, đã đăng nhập -> MainTabs
  bool isLoggedIn = false;
  bool showSignIn = false;

  @override
  Widget build(BuildContext context) {
    return LanguageScope(
      notifier: lang,
      child: MaterialApp(
        title: 'Smart Home',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.pinkAccent),
          scaffoldBackgroundColor: AppColors.indigoDeep,
          // Dùng font hệ thống San Francisco của iOS thay cho Roboto
          fontFamily: 'CupertinoSystemText',
          splashFactory: NoSplash.splashFactory,
        ),
        home: Builder(builder: (context) {
          // Lắng nghe đổi ngôn ngữ để rebuild toàn cây
          LanguageScope.of(context);
          if (isLoggedIn) {
            return MainTabs(
              prefs: widget.prefs,
              onLogout: () => setState(() {
                isLoggedIn = false;
                showSignIn = false;
              }),
            );
          }
          if (showSignIn) {
            return SignInView(
              onSignIn: () => setState(() => isLoggedIn = true),
              onSignUp: () {},
              onBack: () => setState(() => showSignIn = false),
            );
          }
          return WelcomeView(onStart: () => setState(() => showSignIn = true));
        }),
      ),
    );
  }
}

/// Bottom nav 5 tab (tương đương MainTabView bên SwiftUI)
class MainTabs extends StatefulWidget {
  const MainTabs({super.key, required this.prefs, required this.onLogout});

  final SharedPreferences prefs;
  final VoidCallback onLogout;

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int selectedTab = 0; // menu "Tổng quan/Thiết bị/Thống kê" nhảy tab qua state này

  @override
  Widget build(BuildContext context) {
    final tabs = [
      const RoomsView(),
      DevicesView(prefs: widget.prefs),
      const StatisticsView(),
      MenuView(
        onSwitchTab: (i) => setState(() => selectedTab = i),
        onLogout: widget.onLogout,
      ),
      ProfileView(prefs: widget.prefs, onLogout: widget.onLogout),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedTab, children: tabs),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          // Bỏ ô oval Material, chỉ đổi màu icon như tab bar iOS
          indicatorColor: Colors.transparent,
          height: 64,
          iconTheme: WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? AppColors.pinkAccent
                  : AppColors.textGrey,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (i) => setState(() => selectedTab = i),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: ''),
            NavigationDestination(icon: Icon(Icons.grid_view), label: ''),
            NavigationDestination(icon: Icon(Icons.bar_chart), label: ''),
            NavigationDestination(icon: Icon(Icons.settings_outlined), label: ''),
            NavigationDestination(icon: Icon(Icons.person_outline), label: ''),
          ],
        ),
      ),
    );
  }
}
