import 'package:flutter/material.dart';
import 'package:cardieone/screens/connect/contact_connect_screen.dart';

class ConnectScreen extends StatelessWidget {
  final List<String>? names;
  final List<String>? images;

  const ConnectScreen({super.key, this.names, this.images});

  final List<String> _names = const ['Ethan hunt', 'Jess Shija', 'Kyle walker'];

  final List<String> _images = const [
    'https://i.pravatar.cc/100?img=9',
    'https://i.pravatar.cc/100?img=10',
    'https://i.pravatar.cc/100?img=11',
  ];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final map = args is Map ? args : null;

    final List<String> resolvedNames =
        names ?? (map?['names'] as List<String>?) ?? _names;
    final List<String> resolvedImages =
        images ?? (map?['images'] as List<String>?) ?? _images;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          color: const Color(0xFF0D1321),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.crop_free),
            color: const Color(0xFF0D1321),
            onPressed: () {},
          ),
        ],
        title: const Text(
          'All contacts',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF0D1321),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 280,
                height: 280,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 260,
                      height: 260,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFF58A6).withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFF58A6).withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                    ),
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFF58A6).withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 18,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          final n = resolvedNames.isNotEmpty
                              ? resolvedNames[0]
                              : 'Contact';
                          final i = resolvedImages.isNotEmpty
                              ? resolvedImages[0]
                              : '';
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  ContactConnectScreen(name: n, imageUrl: i),
                            ),
                          );
                        },
                        child: _avatar(
                          resolvedNames.isNotEmpty
                              ? resolvedNames[0]
                              : 'Contact',
                          resolvedImages.isNotEmpty ? resolvedImages[0] : null,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 6,
                      top: 72,
                      child: GestureDetector(
                        onTap: () {
                          final n = resolvedNames.length > 1
                              ? resolvedNames[1]
                              : 'Contact';
                          final i = resolvedImages.length > 1
                              ? resolvedImages[1]
                              : '';
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  ContactConnectScreen(name: n, imageUrl: i),
                            ),
                          );
                        },
                        child: _avatar(
                          resolvedNames.length > 1
                              ? resolvedNames[1]
                              : 'Contact',
                          resolvedImages.length > 1 ? resolvedImages[1] : null,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 22,
                      bottom: 38,
                      child: GestureDetector(
                        onTap: () {
                          final n = resolvedNames.length > 2
                              ? resolvedNames[2]
                              : 'Contact';
                          final i = resolvedImages.length > 2
                              ? resolvedImages[2]
                              : '';
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  ContactConnectScreen(name: n, imageUrl: i),
                            ),
                          );
                        },
                        child: _avatar(
                          resolvedNames.length > 2
                              ? resolvedNames[2]
                              : 'Contact',
                          resolvedImages.length > 2 ? resolvedImages[2] : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          GestureDetector(
            onVerticalDragEnd: (details) {
              if (details.velocity.pixelsPerSecond.dy > 400) {
                Navigator.of(context).pop();
              }
            },
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF6A34F4),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 56,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '13 people are in range',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Click on any contact to connect with them',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      SizedBox(
                        width: 120,
                        height: 40,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 0,
                              child: CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                  resolvedImages.isNotEmpty
                                      ? resolvedImages[0]
                                      : 'https://i.pravatar.cc/100?img=1',
                                ),
                                backgroundColor: Colors.white,
                              ),
                            ),
                            Positioned(
                              left: 28,
                              child: CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                  resolvedImages.length > 1
                                      ? resolvedImages[1]
                                      : 'https://i.pravatar.cc/100?img=2',
                                ),
                                backgroundColor: Colors.white,
                              ),
                            ),
                            Positioned(
                              left: 56,
                              child: CircleAvatar(
                                radius: 20,
                                backgroundImage: NetworkImage(
                                  resolvedImages.length > 2
                                      ? resolvedImages[2]
                                      : 'https://i.pravatar.cc/100?img=3',
                                ),
                                backgroundColor: Colors.white,
                              ),
                            ),
                            Positioned(
                              left: 84,
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  '+10',
                                  style: TextStyle(
                                    color: Color(0xFF0D1321),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${resolvedNames.isNotEmpty ? resolvedNames[0] : 'Contact'}, ${resolvedNames.length > 1 ? resolvedNames[1] : 'Contact'}, ${resolvedNames.length > 2 ? resolvedNames[2] : 'Contact'} +10 more',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF6A34F4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Connect'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar(String label, [String? image]) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xFFE5E7EB),
          backgroundImage: image != null ? NetworkImage(image) : null,
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF0D1321),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
