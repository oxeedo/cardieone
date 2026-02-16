import 'package:flutter/material.dart';
import 'package:cardieone/state/selected_card.dart';
import 'package:cardieone/screens/home/dashboard_screen.dart';

class SetupReadyScreen extends StatelessWidget {
  final String selectedCardType;
  final String? assetPath;

  const SetupReadyScreen({
    super.key,
    required this.selectedCardType,
    this.assetPath,
  });

  String _resolveAsset(String type) {
    switch (type) {
      case 'Personal':
        return 'assets/personal.png';
      case 'Business':
        return 'assets/business.png';
      case 'Creator':
        return 'assets/creator.png';
      case 'Minimal':
        return 'assets/minimal.png';
      default:
        return 'assets/personal.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    final String path = assetPath ?? _resolveAsset(selectedCardType);
    SelectedCard.assetPath = path;
    SelectedCard.type = selectedCardType;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // centered vertically
            crossAxisAlignment:
                CrossAxisAlignment.center, // centered horizontally
            children: [
              const SizedBox(height: 8),
              const Text(
                'Your card is all\nready...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: SizedBox(
                  width: 300,
                  height: 180,
                  // decoration: BoxDecoration(
                  //   color: Colors.white,
                  //   borderRadius: BorderRadius.circular(16),
                  //   // boxShadow: const [
                  //   //   BoxShadow(
                  //   //     color: Color(0x1A000000),
                  //   //     blurRadius: 24,
                  //   //     spreadRadius: 0,
                  //   //     offset: Offset(0, 12),
                  //   //   ),
                  //   // ],
                  // ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      path,
                      fit: BoxFit.cover,
                      errorBuilder: (context, _, __) => Container(
                        color: Colors.white,
                        alignment: Alignment.center,
                        child: Text(
                          selectedCardType,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: 180,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
