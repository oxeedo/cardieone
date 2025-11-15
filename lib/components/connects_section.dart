// connects_section.dart
import 'package:flutter/material.dart';

class ConnectsSection extends StatelessWidget {
  final List<String> names;
  final List<String> images;

  const ConnectsSection({super.key, required this.names, required this.images});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Connects',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[400],
                ),
              ),

              Icon(Icons.chevron_right, size: 40, color: Colors.grey[400]),
            ],
          ),
          SizedBox(height: 16),
          SizedBox(
            height: 150, // bound the height so horizontal ListView can layout
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: names.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(right: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(images[index]),
                        backgroundColor: Colors.grey[300],
                      ),
                      SizedBox(height: 8),
                      Text(names[index], style: TextStyle(fontSize: 14)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
