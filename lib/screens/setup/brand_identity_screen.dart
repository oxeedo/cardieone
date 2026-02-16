// Top-level imports
import 'package:cardieone/screens/setup/card_processing_screen.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class BrandIdentityScreen extends StatefulWidget {
  final String cardType;
  final String? assetPath;
  final String title;
  final String firstName;
  final String lastName;

  const BrandIdentityScreen({
    super.key,
    required this.cardType,
    this.assetPath,
    required this.title,
    required this.firstName,
    required this.lastName,
  });

  @override
  State<BrandIdentityScreen> createState() => _BrandIdentityScreenState();
}

class _BrandIdentityScreenState extends State<BrandIdentityScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _taglineController = TextEditingController();
  String? _logoFileName;

  @override
  void dispose() {
    _taglineController.dispose();
    super.dispose();
  }

  void _finish() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CardProcessingScreen(
            selectedCardType: widget.cardType,
            assetPath: widget.assetPath,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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

            // Selected card preview + overlaid form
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
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Transform.translate(
                            offset: const Offset(-8, 8),
                            child: Transform.rotate(
                              angle: -0.2,
                              child: _stackedCardPreview(widget.assetPath),
                            ),
                          ),
                          Transform.translate(
                            offset: const Offset(12, -4),
                            child: Transform.rotate(
                              angle: 0.02,
                              child: _stackedCardPreview(widget.assetPath),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Form container (overlaid)
                  Positioned(
                    top: 70,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      width: double.infinity,
                      height: 750,
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.95,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        color: Colors.white,
                      ),
                      child: Form(
                        key: _formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Progress bar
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
                                      widthFactor: 1.0,
                                      child: Container(
                                        height: 16,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF6366F1),
                                          borderRadius: const BorderRadius.only(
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
                                'BRAND IDENTITY',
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

                              _label('Add your logo'),
                              const SizedBox(height: 8),

                              // Placeholder for logo upload
                              GestureDetector(
                                onTap: () {
                                  // Handle logo upload action here
                                },
                                child: Container(
                                  height: 56,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF8FAFC),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.file_upload_outlined,
                                        color: Color(0xFF6366F1),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: _pickLogoImage, // open gallery on tap
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                _logoFileName ??
                                                    'Upload logo image',
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              const Text(
                                                'jpeg, png',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              if (_logoImageFile != null)
                                                SizedBox(
                                                  height: 48,
                                                  width: 48,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(8),
                                                    child: Image.file(
                                                      _logoImageFile!,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              _label('Tagline/slogan'),
                              const SizedBox(height: 8),

                              _input(
                                controller: _taglineController,
                                hint: 'The future of first impressions.',
                                isRequired: true,
                              ),

                              const SizedBox(height: 24),

                              Center(
                                child: SizedBox(
                                  width: 160,
                                  height: 56,
                                  child: ElevatedButton(
                                    onPressed: _finish,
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
                                      'Finish',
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
    TextInputType? keyboardType,
    bool isRequired = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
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
        if (!isRequired) return null;
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        return null;
      },
    );
  }

  Widget _stackedCardPreview(String? assetPath) {
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: assetPath != null
            ? Image.asset(assetPath, fit: BoxFit.cover)
            : Container(
                color: Colors.grey[200],
                child: Center(
                  child: Text(
                    'Card preview',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ),
      ),
    );
  }
  // Picker state
  final ImagePicker _picker = ImagePicker();
  File? _logoImageFile;

  Future<void> _pickLogoImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery, // change to ImageSource.camera if needed
      maxWidth: 1024,
      imageQuality: 85,
    );
    if (picked != null) {
      setState(() {
        _logoImageFile = File(picked.path);
        // assumes _logoFileName already exists in state
        _logoFileName = picked.name;
      });
    }
  }
}
