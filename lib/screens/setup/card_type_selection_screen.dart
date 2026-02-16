import 'package:flutter/material.dart';
import 'package:cardieone/screens/setup/card_setup_screen.dart';


class CardTypeSelectionScreen extends StatefulWidget {
  const CardTypeSelectionScreen({super.key});

  @override
  State<CardTypeSelectionScreen> createState() =>
      _CardTypeSelectionScreenState();
}

class _CardTypeSelectionScreenState extends State<CardTypeSelectionScreen> {
  String? _selectedCardType;
  String? _selectedCardAssetPath;

  void _handleCreateAccount() {
    if (_selectedCardType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a card type'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CardSetupScreen(
          cardType: _selectedCardType!,
          assetPath: _selectedCardAssetPath,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    const Text(
                      'Choose a card type',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Basic Card (from asset)
                    _buildCardOption(
                      type: 'Basic Card',
                      title: 'Basic Card',
                      assetPath: 'assets/images/cards/basic-card.png',
                    ),

                    const SizedBox(height: 24),

                    // Executive Card (from asset)
                    _buildCardOption(
                      type: 'Executive card',
                      title: 'Executive card',
                      assetPath: 'assets/images/cards/executive-card.png',
                    ),

                    const SizedBox(height: 24),

                    // Business Card (from asset)
                    _buildCardOption(
                      type: 'Business Cards',
                      title: 'Business Cards',
                      assetPath: 'assets/images/cards/business-card.png',
                    ),
                  ],
                ),
              ),
            ),

            // Create account button (fixed at bottom)
            Center(
              child: SizedBox(
                width: 160,
                height: 56,
                child: ElevatedButton(
                  onPressed: _handleCreateAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size.fromHeight(56),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    shadowColor: const Color(0xFF6366F1).withOpacity(0.3),
                  ),
                  child: const Text(
                    'Create account',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardOption({
    required String type,
    required String title,
    String? assetPath,
    Color backgroundColor = Colors.white,
    Color? borderColor,
    bool hasPattern = false,
  }) {
    final isSelected = _selectedCardType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCardType = type;
          _selectedCardAssetPath = assetPath;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card preview (asset-first; fallback to previous layout)
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: assetPath == null ? backgroundColor : null,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF6366F1)
                    : (borderColor ?? Colors.transparent),
                width: isSelected ? 3 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: assetPath != null
                  ? Image.asset(
                      assetPath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey[500],
                          size: 40,
                        ),
                      ),
                    )
                  : Stack(
                      children: [
                        // Pattern for Executive card
                        if (hasPattern)
                          Positioned(
                            right: -20,
                            top: -20,
                            child: Icon(
                              Icons.hexagon_outlined,
                              size: 100,
                              color: Colors.grey[300],
                            ),
                          ),

                        // 
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 12),
          // Card type label with radio button
          Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF6366F1)
                        : Colors.grey[400]!,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF6366F1),
                          ),
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
