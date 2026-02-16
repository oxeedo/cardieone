import 'package:flutter/material.dart';
import 'package:cardieone/screens/connect/connect_success_screen.dart';
import 'package:cardieone/state/selected_card.dart';

class ConnectProgressScreen extends StatefulWidget {
  final String name;
  final String imageUrl;

  const ConnectProgressScreen({
    super.key,
    required this.name,
    required this.imageUrl,
  });

  @override
  State<ConnectProgressScreen> createState() => _ConnectProgressScreenState();
}

class _ConnectProgressScreenState extends State<ConnectProgressScreen> {
  bool _canceled = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted || _canceled) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ConnectSuccessScreen(
            name: widget.name,
            imageUrl: widget.imageUrl,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: const Color(0xFF0D1321),
          onPressed: () {
            _canceled = true;
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Connect',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF0D1321),
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 118,
                  height: 118,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF6A34F4), width: 2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    width: 106,
                    height: 106,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFF58A6), width: 3),
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 46,
                  backgroundImage: NetworkImage(widget.imageUrl),
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SelectedCard.assetPath != null
              ? Image.asset(
                  SelectedCard.assetPath!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Text(
                      widget.name.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D1321),
                      ),
                    ),
                  ),
                )
              : Center(
                  child: Text(
                    widget.name.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0D1321),
                    ),
                  ),
                ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Waiting for '${widget.name}' to accept your invite",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 160,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                _canceled = true;
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE5E7EB),
                foregroundColor: const Color(0xFF0D1321),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
              ),
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}