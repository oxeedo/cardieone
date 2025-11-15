import 'package:flutter/material.dart';

class AuthConfig {
  final String logoUrl;
  final String title;
  final String subtitle;
  final List<AuthMethod> authMethods;
  final String footerText;
  final String footerLinkText;
  final VoidCallback? onFooterLinkTap;

  AuthConfig({
    required this.logoUrl,
    required this.title,
    required this.subtitle,
    required this.authMethods,
    required this.footerText,
    required this.footerLinkText,
    this.onFooterLinkTap,
  });

  // Factory constructor for API data
  factory AuthConfig.fromJson(Map<String, dynamic> json) {
    return AuthConfig(
      logoUrl: json['logo_url'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      authMethods: (json['auth_methods'] as List<dynamic>?)
              ?.map((method) => AuthMethod.fromJson(method))
              .toList() ??
          [],
      footerText: json['footer_text'] ?? '',
      footerLinkText: json['footer_link_text'] ?? '',
    );
  }
}

class AuthMethod {
  final String id;
  final String label;
  final String icon;
  final AuthMethodType type;
  final VoidCallback? onTap;

  AuthMethod({
    required this.id,
    required this.label,
    required this.icon,
    required this.type,
    this.onTap,
  });

  factory AuthMethod.fromJson(Map<String, dynamic> json) {
    return AuthMethod(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      icon: json['icon'] ?? '',
      type: AuthMethodType.fromString(json['type'] ?? 'primary'),
    );
  }
}

enum AuthMethodType {
  primary,
  secondary,
  social;

  static AuthMethodType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'primary':
        return AuthMethodType.primary;
      case 'secondary':
        return AuthMethodType.secondary;
      case 'social':
        return AuthMethodType.social;
      default:
        return AuthMethodType.secondary;
    }
  }
}
