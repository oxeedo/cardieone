import 'dart:math' as math show pi;

import 'package:flutter/material.dart';
import 'package:cardieone/screens/setup/setup_ready_screen.dart';

class CardProcessingScreen extends StatefulWidget {
  final String selectedCardType;
  final String? assetPath;

  const CardProcessingScreen({
    super.key,
    required this.selectedCardType,
    this.assetPath,
  });

  @override
  State<CardProcessingScreen> createState() => _CardProcessingScreenState();
}

class _CardProcessingScreenState extends State<CardProcessingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SetupReadyScreen(
            selectedCardType: widget.selectedCardType,
            assetPath: widget.assetPath,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(backgroundColor: const Color(0xFFF5F5F7), elevation: 0),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const Text(
              'Your card is being\nset up…',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 50),

            // Collage of cards (matching card-type-selection assets)
            // GridView.count(
            //   shrinkWrap: true,
            //   physics: const NeverScrollableScrollPhysics(),
            //   crossAxisCount: 2,
            //   padding: EdgeInsets.zero,
            //   mainAxisSpacing: 12,
            //   crossAxisSpacing: 12,
            //   childAspectRatio: 2.0,
            //   children: [
            //     _cardTile(
            //       'Basic Card',
            //       'assets/images/cards/basic-card.png',
            //       widget.selectedCardType == 'Basic Card',
            //     ),
            //     _cardTile(
            //       'Executive card',
            //       'assets/images/cards/executive-card.png',
            //       widget.selectedCardType == 'Executive card',
            //     ),
            //     _cardTile(
            //       'Business Cards',
            //       'assets/images/cards/business-card.png',
            //       widget.selectedCardType == 'Business Cards',
            //     ),
            //     _cardTile(
            //       'Business Cards',
            //       'assets/images/cards/business-card.png',
            //       widget.selectedCardType == 'Business Cards',
            //     ),
            //   ],
            // ),

           
            // Collage of cards: selected card appears twice; others are blank
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              padding: EdgeInsets.zero,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.0,
              children: [
                // Selected card twice
                _cardTile(
                  'Blank Card',
                  'assets/images/cards/blank-card.png',
                  false,
                ),
                _cardTile(
                  widget.selectedCardType,
                  widget.assetPath ?? _resolveAsset(widget.selectedCardType),
                  true,
                ),                
                // Remaining are blank card placeholders
                
                _cardTile(
                  widget.selectedCardType,
                  widget.assetPath ?? _resolveAsset(widget.selectedCardType),
                  true,
                ),
                _cardTile(
                  'Blank Card',
                  'assets/images/cards/blank-card.png',
                  false,
                ),
              ],
            ),

            const SizedBox(height: 50),

            // Processing ring below the collage
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF7C8EF0), // soft blue
                        width: 3,
                      ),
                    ),
                  ),
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFFF58A6), // pink
                        width: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  String _resolveAsset(String type) {
    switch (type) {
      case 'Basic Card':
        return 'assets/images/cards/basic-card.png';
      case 'Executive card':
        return 'assets/images/cards/executive-card.png';
      case 'Business Cards':
        return 'assets/images/cards/business-card.png';
      default:
        return 'assets/images/cards/basic-card.png';
    }
  }

  Widget _emptyCardTile() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black, width: 2),
      ),
    );
  }

  Widget _cardTile(String type, String asset, bool selected) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        // Use a consistent border width for all tiles; change color on selection
        border: Border.all(
          color: selected ? const Color(0xFF6366F1) : Colors.transparent,
          width: 2, // consistent width (was 3 when selected)
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          asset,
          fit: BoxFit.cover, // ensures image fills uniformly
        ),
      ),
    );
  }
}

// Custom animated processing ring and painters
class ProcessingRing extends StatelessWidget {
  final AnimationController controller;
  const ProcessingRing({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // Outer base ring + two accent arcs rotating clockwise
              Transform.rotate(
                angle: controller.value * 2 * math.pi,
                child: CustomPaint(
                  size: const Size(120, 120),
                  painter: ProcessingRingPainter(),
                ),
              ),
              // Inner thin ring rotating counter‑clockwise
              Transform.rotate(
                angle: -controller.value * 2 * math.pi,
                child: CustomPaint(
                  size: const Size(90, 90),
                  painter: InnerRingPainter(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ProcessingRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;

    // Soft blue base circle
    final basePaint = Paint()
      ..color = const Color(0xFF7C8EF0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, outerRadius - 1.5, basePaint);

    // Two rounded pink arcs at the top, like the reference wedges
    final arcPaint = Paint()
      ..color = const Color(0xFFFF58A6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final arcRect = Rect.fromCircle(
      center: center,
      radius: outerRadius - 8, // inset so the thick stroke fits cleanly
    );

    // Left/top arc
    canvas.drawArc(
      arcRect,
      -math.pi / 6, // start near top-left
      math.pi / 3, // sweep to form the wedge
      false,
      arcPaint,
    );

    // Right/top arc
    canvas.drawArc(
      arcRect,
      math.pi - math.pi / 6, // start near top-right
      math.pi / 3,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class InnerRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final innerRadius = size.width / 2;

    final innerPaint = Paint()
      ..color = const Color(0xFFFF58A6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, innerRadius - 1, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
