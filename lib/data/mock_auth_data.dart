import '../models/auth_config.dart';
import 'package:flutter/material.dart';

class MockAuthData {
  // Example of custom data that can be replaced with API data
  static AuthConfig getAuthConfig() {
    return AuthConfig(
      logoUrl: 'https://your-api.com/logo.png', // Replace with your API logo URL
      title: 'THE FUTURE',
      subtitle: 'OF FIRST IMPRESSIONS.',
      footerText: 'Already have an account?',
      footerLinkText: 'Log in',
      onFooterLinkTap: () {
        // Navigate to login screen
        debugPrint('Navigate to login');
      },
      authMethods: [
        AuthMethod(
          id: 'email',
          label: 'Continue with mail',
          icon: 'mail',
          type: AuthMethodType.primary,
          onTap: () {
            // Handle email authentication
            debugPrint('Email auth clicked');
          },
        ),
        AuthMethod(
          id: 'phone',
          label: 'Continue with phone number',
          icon: 'phone',
          type: AuthMethodType.secondary,
          onTap: () {
            // Handle phone authentication
            debugPrint('Phone auth clicked');
          },
        ),
        AuthMethod(
          id: 'google',
          label: 'Continue with google',
          icon: 'google',
          type: AuthMethodType.social,
          onTap: () {
            // Handle Google authentication
            debugPrint('Google auth clicked');
          },
        ),
        AuthMethod(
          id: 'apple',
          label: 'Continue with apple',
          icon: 'apple',
          type: AuthMethodType.social,
          onTap: () {
            // Handle Apple authentication
            debugPrint('Apple auth clicked');
          },
        ),
      ],
    );
  }

  // Example of how to structure API response
  static Map<String, dynamic> getMockApiResponse() {
    return {
      'logo_url': 'https://your-api.com/logo.png',
      'title': 'THE FUTURE',
      'subtitle': 'OF FIRST IMPRESSIONS.',
      'footer_text': 'Already have an account?',
      'footer_link_text': 'Log in',
      'auth_methods': [
        {
          'id': 'email',
          'label': 'Continue with mail',
          'icon': 'mail',
          'type': 'primary',
        },
        {
          'id': 'phone',
          'label': 'Continue with phone number',
          'icon': 'phone',
          'type': 'secondary',
        },
        {
          'id': 'google',
          'label': 'Continue with google',
          'icon': 'google',
          'type': 'social',
        },
        {
          'id': 'apple',
          'label': 'Continue with apple',
          'icon': 'apple',
          'type': 'social',
        },
      ],
    };
  }

  // Example of loading from API
  static Future<AuthConfig> fetchAuthConfigFromApi() async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));
    
    // In real implementation:
    // final response = await http.get(Uri.parse('https://your-api.com/auth-config'));
    // final jsonData = json.decode(response.body);
    // return AuthConfig.fromJson(jsonData);
    
    final jsonData = getMockApiResponse();
    return AuthConfig.fromJson(jsonData);
  }

  // Card items model used by the mock cards API
  static Future<List<CardItem>> fetchCardsFromApi() async {
    await Future.delayed(const Duration(milliseconds: 600));
    final jsonList = getMockCardsApiResponse();
    return jsonList.map((j) => CardItem.fromJson(j)).toList();
  }

  static List<Map<String, dynamic>> getMockCardsApiResponse() {
    return [
      {
        'type': 'Basic Card',
        'title': 'Basic Card',
        'assetPath': 'assets/images/cards/basic-card.png',
      },
      {
        'type': 'Executive card',
        'title': 'Executive card',
        'assetPath': 'assets/images/cards/executive-card.png',
      },
      {
        'type': 'Business Cards',
        'title': 'Business Cards',
        'assetPath': 'assets/images/cards/business-card.png',
      },
    ];
  }
}

class CardItem {
  final String type;
  final String title;
  final String assetPath;

  CardItem({
    required this.type,
    required this.title,
    required this.assetPath,
  });

  factory CardItem.fromJson(Map<String, dynamic> json) {
    return CardItem(
      type: json['type'] as String,
      title: json['title'] as String,
      assetPath: json['assetPath'] as String,
    );
  }
}
