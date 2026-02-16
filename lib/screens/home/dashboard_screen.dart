import 'package:cardieone/components/bottomNavigationBar.dart';
import 'package:cardieone/components/connects_section.dart';
import 'package:flutter/material.dart';

// Convert to StatefulWidget and add pop toggle
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const String walletBgAsset = 'assets/images/cards/bg.png';
  bool _cardsPopped = false;

  // Placeholder data for ConnectsSection
  final List<String> _connectNames = [
    'Kpamsar',
    'Diana',
    'Michael',
    'Ava',
    'Liam',
    'Emma',
    'Noah',
    'Olivia',
  ];

  final List<String> _connectImages = [
    'https://i.pravatar.cc/100?img=1',
    'https://i.pravatar.cc/100?img=2',
    'https://i.pravatar.cc/100?img=3',
    'https://i.pravatar.cc/100?img=4',
    'https://i.pravatar.cc/100?img=5',
    'https://i.pravatar.cc/100?img=6',
    'https://i.pravatar.cc/100?img=7',
    'https://i.pravatar.cc/100?img=8',
  ];

  void _goToConnect() {
    Navigator.of(context).pushNamed('/connect');
  }

  void _goToShare() {
    Navigator.of(context).pushNamed('/share');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: const AssetImage('assets/core/logo.png'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good evening',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                            height: 1.0,
                          ),
                        ),
                        const Text(
                          'Kpamsar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 100,
                    height: 30,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Text('🔥', style: TextStyle(fontSize: 16)),
                      label: const Text('Update'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 4,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.notifications_none),
                    iconSize: 28,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Transform.translate(
                offset: const Offset(0, -8),
                child: SizedBox(
                  height: 180,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Background image
                      SizedBox(
                        height: 160,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(walletBgAsset, fit: BoxFit.cover),
                        ),
                      ),

                      // Cards protruding from the wallet
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        top: _cardsPopped ? -30 : 20,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 280),
                            scale: _cardsPopped ? 1.06 : 1.0,
                            child: SizedBox(
                              width: 260,
                              height: 92,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  // Back blue card
                                  Positioned(
                                    top: -2,
                                    left: 24,
                                    right: -12,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF1E40AF),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x33000000),
                                            blurRadius: 10,
                                            offset: Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Front white card with name
                                  Positioned(
                                    top: 8,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      height: 84,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFFFFF),
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x33000000),
                                            blurRadius: 10,
                                            offset: Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'KRAMSAR SHUA',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: const Color(0xFF1F2937),
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.4,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Wallet on top
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 50,
                        ), // add top padding
                        child: Align(
                          alignment: Alignment.center,
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _cardsPopped = !_cardsPopped),
                            child: SizedBox(
                              height: 160,
                              width: 300,
                              child: Image.asset(
                                'assets/images/cards/wallet.png',
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const SizedBox(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _goToConnect,
                      child: Container(
                        height: 72,
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/images/cards/connect.png',
                          height: 72,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: _goToShare,
                      child: Container(
                        height: 72,
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/images/cards/share.png',
                          height: 70,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            // Call ConnectsSection after the Share button row
            ConnectsSection(names: _connectNames, images: _connectImages),
          ],
        ),
      ),
      bottomNavigationBar: const Padding(
        padding: EdgeInsets.only(bottom: 60),
        child: BottomNavigationBarExample(initialIndex: 0),
      ),
    );
  }
}
