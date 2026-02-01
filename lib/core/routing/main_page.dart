import 'package:alham_project/config/colors.dart';
import 'package:alham_project/features/screens/home.dart';
import 'package:alham_project/features/services/screens/services_page.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 2;

  final List<Widget> _pages = [
    const ServicesPage(),    // index 0 - الخدمات
    const Placeholder(),     // index 1 - المجتمع
    const HomePage(),        // index 2 - الرئيسية
    const Placeholder(),     // index 3 - مساحه
    const Placeholder(),     // index 4 - ملفي
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  icon: Icons.grid_view_rounded,
                  label: 'الخدمات',
                ),
                _buildNavItem(
                  index: 1,
                  icon: Icons.people_outline,
                  label: 'المجتمع',
                ),
                _buildNavItem(
                  index: 2,
                  icon: Icons.home_outlined,
                  label: 'الرئيسية',
                  isHome: true,
                ),
                _buildNavItem(
                  index: 3,
                  icon: Icons.wb_sunny_outlined,
                  label: 'مساحه',
                ),
                _buildNavItem(
                  index: 4,
                  icon: Icons.person_outline,
                  label: 'ملفي',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    bool isHome = false,
  }) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected && isHome
              ? AppColor.orangePrimary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? (isHome ? Colors.white : AppColor.orangePrimary)
                  : Colors.grey[600],
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? (isHome ? Colors.white : AppColor.orangePrimary)
                    : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}