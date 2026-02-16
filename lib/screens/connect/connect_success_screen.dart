import 'package:flutter/material.dart';
import 'package:cardieone/screens/connect/edit_contact_screen.dart';

class ConnectSuccessScreen extends StatelessWidget {
  final String name;
  final String imageUrl;

  const ConnectSuccessScreen({super.key, required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          color: const Color(0xFF0D1321),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 130,
            height: 140,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFE5E7EB),
                    ),
                  ),
                ),
                Center(
                  child: CircleAvatar(
                    radius: 62,
                    backgroundImage: NetworkImage(imageUrl),
                    backgroundColor: Colors.white,
                  ),
                ),
                Positioned(
                  right: -4,
                  top: 8,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Color(0xFF22C55E),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.check, size: 20, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(
                  '\'$name\'',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0D1321),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Has been added to your connects...',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: 200,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => EditContactScreen(
                      name: name,
                      imageUrl: imageUrl,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A34F4),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
              ),
              child: const Text('Edit contact'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 200,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF4F6F8),
                foregroundColor: const Color(0xFF0D1321),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                elevation: 0,
              ),
              child: const Text('Share pitch'),
            ),
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                color: Color(0xFFF4F6F8),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Color(0x16000000), blurRadius: 16, offset: Offset(0, 8)),
                ],
                border: Border.all(color: const Color(0xFFF4F6F8), width: 2),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerLeft,
              child: _contactsGrid(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar(String image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(image),
        backgroundColor: Colors.white,
      ),
    );
  }

  Widget _gridItem(String label, String image) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(image),
          backgroundColor: Colors.white,
        ),
        const SizedBox(height: 8),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
        ),
      ],
    );
  }

  Widget _contactsGrid() {
    final items = [
      {'name': name, 'image': imageUrl},
      {'name': 'Guy Hawkins', 'image': 'https://i.pravatar.cc/100?img=2'},
      {'name': 'Ralph Edwards', 'image': 'https://i.pravatar.cc/100?img=3'},
      {'name': 'Floyd Miles', 'image': 'https://i.pravatar.cc/100?img=4'},
      {'name': 'Kristin Watson', 'image': 'https://i.pravatar.cc/100?img=5'},
      {'name': 'Guy Hawkins', 'image': 'https://i.pravatar.cc/100?img=6'},
    ];

    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      children: items
          .map((e) => _gridItem(e['name']!, e['image']!))
          .toList(),
    );
  }
}