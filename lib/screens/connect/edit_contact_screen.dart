import 'package:flutter/material.dart';

class EditContactScreen extends StatefulWidget {
  final String name;
  final String imageUrl;

  const EditContactScreen({super.key, required this.name, required this.imageUrl});

  @override
  State<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState extends State<EditContactScreen> {
  final TextEditingController _notesController = TextEditingController();
  final List<String> _tags = ['Product management', 'Project management', 'Cyber Security'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: const Color(0xFF0D1321),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Edit contact',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D1321)),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(widget.imageUrl),
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0D1321),
                        ),
                      ),
                      const Text(
                        'Senior product designer',
                        style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: Color(0xFFF4F6F8),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF4F6F8), width: 2),
                boxShadow: const [
                  BoxShadow(color: Color(0x16000000), blurRadius: 16, offset: Offset(0, 8)),
                ],
              ),
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: _notesController,
                maxLength: 1500,
                maxLines: null,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Add a short notes of this contact',
                  counterText: '',
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${_notesController.text.length}/1500',
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D1321), width: 2),
                boxShadow: const [
                  BoxShadow(color: Color(0x16000000), blurRadius: 16, offset: Offset(0, 8)),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.search, color: Color(0xFF6B7280)),
                      Spacer(),
                      Icon(Icons.expand_more, color: Color(0xFF6B7280)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _tags
                        .map(
                          (t) => Chip(
                            label: Text(t),
                            labelStyle: const TextStyle(color: Colors.white),
                            backgroundColor: _tagColor(t),
                            deleteIcon: const Icon(Icons.close, size: 16, color: Colors.white),
                            onDeleted: () {
                              setState(() {
                                _tags.remove(t);
                              });
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _tagColor(String tag) {
    if (tag.toLowerCase().contains('product')) return const Color(0xFF10B981);
    if (tag.toLowerCase().contains('project')) return const Color(0xFFF59E0B);
    if (tag.toLowerCase().contains('cyber')) return const Color(0xFF8B5CF6);
    return const Color(0xFF6366F1);
  }
}
