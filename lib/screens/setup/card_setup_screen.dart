import 'package:flutter/material.dart';
import 'package:cardieone/screens/setup/company_details_screen.dart';

class CardSetupScreen extends StatefulWidget {
  final String cardType;
  final String? assetPath;

  const CardSetupScreen({super.key, required this.cardType, this.assetPath});

  @override
  State<CardSetupScreen> createState() => _CardSetupScreenState();
}

class _CardSetupScreenState extends State<CardSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController(text: 'Mr/Mrs/');
  final _firstNameController = TextEditingController(text: 'Bruce');
  final _lastNameController = TextEditingController(text: 'Wayne');

  @override
  void dispose() {
    _titleController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CompanyDetailsScreen(
            cardType: widget.cardType,
            assetPath: widget.assetPath,
            title: _titleController.text,
            firstName: _firstNameController.text,
            lastName: _lastNameController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkHeader = false;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F7),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header title
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                'Set up your\n${widget.cardType.toLowerCase()}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
            ),

            // Selected card preview (first item at the top)
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Background card preview
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: SizedBox(
                      width: double.infinity,
                      height: 220,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: widget.assetPath != null
                            ? Image.asset(
                                widget.assetPath!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              )
                            : Center(child: Text('Card preview')),
                      ),
                    ),
                  ),

                  // Form container (overlaid on the card preview)
                  Positioned(
                    top: 70,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      width: double.infinity,
                      height: 750,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Stack(
                                children: [
                                  Container(
                                    height: 16,
                                    width: double.infinity,
                                    color: Colors.grey[200],
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: 0.4,
                                    child: Container(
                                      height: 16,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF6366F1),
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(8),
                                          bottomRight: Radius.circular(8),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'YOUR INITIALS',
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Divider(color: Colors.grey[300], height: 1),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _label('Title'),
                                      const SizedBox(height: 8),
                                      _input(
                                        controller: _titleController,
                                        hint: 'Mr/Mrs/',
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _label('First name'),
                                      const SizedBox(height: 8),
                                      _input(
                                        controller: _firstNameController,
                                        hint: 'Bruce',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Last name
                            _label('Last name'),
                            const SizedBox(height: 8),
                            _input(
                              controller: _lastNameController,
                              hint: 'Wayne',
                            ),
                            const SizedBox(height: 24),
                            // Next button
                            Center(
                              child: SizedBox(
                                width: 160,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: _handleNext,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6366F1),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                    shadowColor: const Color(
                                      0xFF6366F1,
                                    ).withOpacity(0.3),
                                  ),
                                  child: const Text(
                                    'Next',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.grey,
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String hint,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        return null;
      },
    );
  }
}
