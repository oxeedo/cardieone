import 'package:flutter/material.dart';
import '../../models/auth_config.dart';
import 'login_screen.dart';
import 'email_signup_screen.dart';

class AuthScreen extends StatelessWidget {
  final AuthConfig config;

  const AuthScreen({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(flex: 2),
              
              // Logo
              _buildLogo(),
              
              const SizedBox(height: 32),
              
              // Title and Subtitle
              _buildHeader(),
              
              const Spacer(flex: 3),
              
              // Authentication Buttons
              ...config.authMethods.map((method) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildAuthButton(context, method),
              )),
              
              const SizedBox(height: 24),
              
              // Footer
              _buildFooter(context),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
// logo widget
  Widget _buildLogo() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        'assets/core/logo.png',
        width: 80,
        height: 80,
        fit: BoxFit.cover,
      ),
    );
  }
// title widget
  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          config.title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
        if (config.subtitle.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            config.subtitle,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
// button widget
  Widget _buildAuthButton(BuildContext context, AuthMethod method) {
    final bool isPrimary = method.type == AuthMethodType.primary;
    
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: method.onTap ?? () => _handleAuthMethod(context, method),
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFF6366F1) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : Colors.black87,
          elevation: 0,
          side: isPrimary ? null : const BorderSide(color: Color(0xFFE5E7EB)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(method, isPrimary),
            const SizedBox(width: 12),
            Text(
              method.label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
// icon widget
  Widget _buildIcon(AuthMethod method, bool isPrimary) {
    final name = method.icon.toLowerCase();

    // Map method.icon → asset path in assets/core
    String assetPath;
    IconData fallbackIcon;

    switch (name) {
      case 'mail':
      case 'email':
        assetPath = 'assets/core/mail.png';
        fallbackIcon = Icons.mail_outline;
        break;
      case 'phone':
        assetPath = 'assets/core/phone.png';
        fallbackIcon = Icons.phone_outlined;
        break;
      case 'google':
        assetPath = 'assets/core/google.png';
        fallbackIcon = Icons.g_mobiledata;
        break;
      case 'apple':
      case 'ios':
        assetPath = 'assets/core/apple.png';
        fallbackIcon = Icons.apple;
        break;
      default:
        assetPath = 'assets/core/login.png';
        fallbackIcon = Icons.login;
    }

    // Keep original brand colors for Google/Apple; tint others to fit button
    final bool applyTint = !(name == 'google' || name == 'apple');
    final Color? tintColor = applyTint
        ? (isPrimary ? Colors.white : Colors.black87)
        : null;

    return Image.asset(
      assetPath,
      width: 20,
      height: 20,
      color: tintColor,
      errorBuilder: (context, error, stackTrace) => Icon(
        fallbackIcon,
        color: isPrimary ? Colors.white : Colors.black87,
        size: 20,
      ),
    );
  }
// bottom text
  Widget _buildFooter(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          config.footerText,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: config.onFooterLinkTap ?? () => _handleFooterLink(context),
          child: Text(
            config.footerLinkText,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6366F1),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _handleAuthMethod(BuildContext context, AuthMethod method) {
    // Navigate to email signup screen for email option
    if (method.id == 'email') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const EmailSignupScreen()),
      );
    } else {
      // Handle other auth methods
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${method.label} clicked - Connect to your API here'),
          backgroundColor: const Color(0xFF6366F1),
        ),
      );
    }
  }

  void _handleFooterLink(BuildContext context) {
    // Navigate to login screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }
}
