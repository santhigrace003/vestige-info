import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/reels_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  runApp(const VestigeApp());
}

class VestigeApp extends StatelessWidget {
  const VestigeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vestige Info',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.navy, primary: AppColors.navy),
        scaffoldBackgroundColor: AppColors.bg,
        splashFactory: InkRipple.splashFactory,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  void goTab(int i) => setState(() => index = i);

  @override
  Widget build(BuildContext context) {
    final dark = index == 1;
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: dark ? Colors.black : Colors.white,
    ));
    return Scaffold(
      backgroundColor: dark ? Colors.black : AppColors.bg,
      body: IndexedStack(
        index: index,
        children: [
          HomeScreen(onOpenReels: () => goTab(1)),
          ReelsScreen(active: index == 1),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: dark ? Colors.black : Colors.white,
          borderRadius: dark ? null : const BorderRadius.vertical(top: Radius.circular(14)),
          boxShadow: dark ? null : [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(0, -8))],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 62,
            child: Row(children: [
              _navItem(0, Icons.home_outlined, Icons.home_rounded, 'Home', dark),
              _navItem(1, Icons.smart_display_outlined, Icons.smart_display_rounded, 'Reels', dark),
              _navItem(2, Icons.person_outline_rounded, Icons.person_rounded, 'Profile', dark),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int i, IconData icon, IconData active, String label, bool dark) {
    final on = index == i;
    final color = dark ? (on ? Colors.white : const Color(0xFF8E8E93)) : (on ? AppColors.navy : const Color(0xFF8A93A3));
    return Expanded(
      child: InkWell(
        onTap: () => goTab(i),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(on ? active : icon, color: color, size: 24),
          const SizedBox(height: 3),
          Text(label, style: body(11, color: color, weight: FontWeight.w600)),
        ]),
      ),
    );
  }
}
