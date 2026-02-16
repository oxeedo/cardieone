import 'package:cardieone/screens/setup/brand_identity_screen.dart';
import 'package:flutter/material.dart';

class CompanyDetailsScreen extends StatefulWidget {
  final String cardType;
  final String? assetPath;
  final String title;
  final String firstName;
  final String lastName;

  const CompanyDetailsScreen({
    super.key,
    required this.cardType,
    this.assetPath,
    required this.title,
    required this.firstName,
    required this.lastName,
  });

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _countryCodeController = TextEditingController(
    text: "+234",
  );
  String _selectedCountryCode = '+234';
  String _selectedFlagEmoji = '🇳🇬';

  void _showCountryCodePicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Text('🇳🇬', style: TextStyle(fontSize: 20)),
                title: const Text('+234 Nigeria'),
                onTap: () {
                  setState(() {
                    _selectedCountryCode = '+234';
                    _selectedFlagEmoji = '🇳🇬';
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Text('🇺🇸', style: TextStyle(fontSize: 20)),
                title: const Text('+1 United States'),
                onTap: () {
                  setState(() {
                    _selectedCountryCode = '+1';
                    _selectedFlagEmoji = '🇺🇸';
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Text('🇬🇧', style: TextStyle(fontSize: 20)),
                title: const Text('+44 United Kingdom'),
                onTap: () {
                  setState(() {
                    _selectedCountryCode = '+44';
                    _selectedFlagEmoji = '🇬🇧';
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _linkedinController.dispose();
    _websiteController.dispose();
    _locationController.dispose();
    _countryCodeController.dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BrandIdentityScreen(
            cardType: widget.cardType,
            assetPath: widget.assetPath,
            title: widget.title,
            firstName: widget.firstName,
            lastName: widget.lastName,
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
                  // Background card preview (stacked to show two images)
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
                              angle: 0.01,
                              child: _stackedCardPreview(widget.assetPath),
                            ),
                          ),
                        ],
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
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.7,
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
                          // make the form content scrollable
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 40% progress indicator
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
                                      widthFactor: 0.6,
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
                                'YOUR COMPANY DETAILS',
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

                              // Company email
                              _label('Company email'),
                              const SizedBox(height: 8),
                              _input(
                                controller: _emailController,
                                hint: 'company@mail.com',
                                keyboardType: TextInputType.emailAddress,
                              ),

                              const SizedBox(height: 16),

                              // Company phone (with country code)
                              _label('Company phone'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: _input(
                                      controller: _phoneController,
                                      hint: '+1234567890',
                                      keyboardType: TextInputType.phone,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),

                              // LinkedIn (optional)
                              _label('LinkedIn (optional)'),
                              const SizedBox(height: 8),
                              _input(
                                controller: _linkedinController,
                                hint: 'your-linkedin',
                                isRequired: false,
                              ),

                              const SizedBox(height: 16),

                              // Website
                              _label('Website'),
                              const SizedBox(height: 8),
                              _input(
                                controller: _websiteController,
                                hint: 'www.company.com',
                                keyboardType: TextInputType.url,
                              ),

                              const SizedBox(height: 16),

                              // Location
                              _label('Location'),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: _showCountryCodePicker,
                                    child: Container(
                                      height: 48,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF8FAFC),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: const Color(0xFFF8FAFC),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.03,
                                            ),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _selectedFlagEmoji,
                                            style: const TextStyle(
                                              fontSize: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            _selectedCountryCode,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          const Icon(
                                            Icons.keyboard_arrow_down,
                                            size: 18,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _input(
                                      controller: _locationController,
                                      hint: 'Lagos, Nigeria',
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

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
}

// Helper kept INSIDE the State class so `widget` is in scope.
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
