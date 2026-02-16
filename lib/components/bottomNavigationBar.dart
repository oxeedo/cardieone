import 'package:flutter/material.dart';
import 'cards/cards_screen.dart';
import 'profile/profile_screen.dart';
import 'package:cardieone/screens/home/dashboard_screen.dart';

class BottomNavigationBarExample extends StatefulWidget {
  final int initialIndex;
  const BottomNavigationBarExample({super.key, this.initialIndex = 0});

  @override
  _BottomNavigationBarExampleState createState() =>
      _BottomNavigationBarExampleState();
}

class _BottomNavigationBarExampleState
    extends State<BottomNavigationBarExample> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onTab(int index) {
    setState(() => _selectedIndex = index);
    if (index == 0) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CardsScreen()),
      );
    } else if (index == 2) {
      Navigator.of(context).pushNamed('/connect');
    } else if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    }
  }

  double _indicatorX() {
    // Tune these alignment values to match your item spacing
    switch (_selectedIndex) {
      case 0:
        return -0.80; // HOME
      case 1:
        return -0.20; // CARDS
      case 2:
        return 0.20; // CONTACTS
      case 3:
      default:
        return 0.80; // PROFILE
    }
  }

  @override
  Widget build(BuildContext context) {
    // Custom pill-shaped bar with a centered purple action button
    return SizedBox(
      height: 108,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Pill-shaped bar
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: const Color(0xFFDDE3EA)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1A000000),
                            blurRadius: 20,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildItem(icon: Icons.home, label: 'HOME', index: 0),
                          _buildItem(
                            icon: Icons.credit_card,
                            label: 'CARDS',
                            index: 1,
                          ),
                          SizedBox(width: 45), // gap between CARDS and CONTACTS
                          _buildItem(
                            icon: Icons.contact_page,
                            label: 'CONTACTS',
                            index: 2,
                          ),
                          _buildItem(
                            icon: Icons.person,
                            label: 'PROFILE',
                            index: 3,
                          ),
                        ],
                      ),
                    ),
                    // Moving notch indicator above selected item
                    Positioned(
                      top: 2,
                      left: 0,
                      right: 0,
                      child: AnimatedAlign(
                        alignment: Alignment(_indicatorX(), 0),
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,
                        child: Container(
                          width: 42,
                          height: 6,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D1321),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Center purple action button
          Positioned(
            top: 22,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed('/connect');
                },
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF6A34F4), Color(0xFF5D2AF2)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/cards/icon_img.png',
                      width: 82,
                      height: 82,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = _selectedIndex == index;
    const Color activeColor = Color(0xFF0D1321);
    const Color inactiveColor = Color(0xFF8A97A6);

    return InkWell(
      onTap: () => _onTab(index),
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? activeColor : inactiveColor,
            ),
            SizedBox(height: 6),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? activeColor : inactiveColor,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
