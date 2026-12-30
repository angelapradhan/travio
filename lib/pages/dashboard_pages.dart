import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/bottom_pages/home_pages.dart';
import 'package:travio/pages/bottom_pages/alerts_pages.dart';
import 'package:travio/pages/bottom_pages/my_reports_pages.dart';
import 'package:travio/pages/bottom_pages/profile_pages.dart';

class DashboardPages extends StatefulWidget {
  const DashboardPages({super.key});

  @override
  State<DashboardPages> createState() => _DashboardPagesState();
}

class _DashboardPagesState extends State<DashboardPages> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePages(),       // Tab 0: Prototype ko Dashboard/Home UI
    AlertsPages(),     // Tab 1: Alerts
    MyReportsPages(),  // Tab 2: My Reports
    ProfilePages(),    // Tab 3: Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF4A2511),
        unselectedItemColor: const Color(0xFF8C7A6E),
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shield_outlined),
            activeIcon: Icon(Icons.shield),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_location_alt_outlined),
            activeIcon: Icon(Icons.edit_location_alt),
            label: 'My Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}