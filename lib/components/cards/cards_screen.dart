import 'package:flutter/material.dart';
import 'package:cardieone/components/bottomNavigationBar.dart';
import '../../data/mock_auth_data.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  late Future<List<CardItem>> _cardsFuture;

  @override
  void initState() {
    super.initState();
    _cardsFuture = MockAuthData.fetchCardsFromApi();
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
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'My cards',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF0D1321),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.add_circle_outline,
                color: Color(0xFF6A34F4),
              ),
              label: const Text('Add card'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0D1321),
                side: const BorderSide(color: Color(0xFFDDE3EA)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFF4F6F8),
      body: FutureBuilder<List<CardItem>>(
        future: _cardsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final cards = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final item = cards[index];
              return _buildCard(index, item);
            },
          );
        },
      ),
      bottomNavigationBar: const Padding(
        padding: EdgeInsets.only(bottom: 60),
        child: BottomNavigationBarExample(initialIndex: 1),
      ),
    );
  }

  Widget _buildCard(int index, CardItem item) {
    final bool isDark = index == 2;
    final bool isGradient = index == 0;
    final Color textColor = isDark ? Colors.white : const Color(0xFF0D1321);
    final double cardHeight = isGradient ? 230 : 200;

    return Container(
      height: cardHeight,
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: isGradient ? null : Border.all(color: const Color(0xFFDDE3EA)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x16000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
        gradient: isGradient
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6A34F4), Color(0xFF5D2AF2)],
              )
            : null,
        color: isGradient
            ? null
            : (isDark ? const Color(0xFF0D1321) : Colors.white),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(
                      item.assetPath,
                      width: 28,
                      height: 28,
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) =>
                          const SizedBox(width: 28, height: 28),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'CARDIEONE',
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'KPAMSAR SHIJA',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Director of Operations, Cardione',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark || isGradient
                        ? Colors.white70
                        : const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Barkowska 67 Old Trafford Ave,\nManchester, UK',
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark || isGradient
                        ? Colors.white70
                        : const Color(0xFF6B7280),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 4),
                Text(
                  '+48 571 555 555',
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark || isGradient
                        ? Colors.white70
                        : const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'www.cardieone.ai',
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark || isGradient
                        ? Colors.white70
                        : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),

          if (isGradient)
            Positioned(
              left: 14,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Default',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0D1321),
                  ),
                ),
              ),
            ),

          Positioned(
            right: -6,
            bottom: -6,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
