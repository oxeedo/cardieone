import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  bool pushEnabled = true;
  bool emailEnabled = true;
  bool featuresEnabled = true;

  bool generalNotification = true;
  bool sound = true;
  bool vibrate = true;
  bool appUpdates = true;
  bool billReminder = true;
  bool promotion = true;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new),
            color: const Color(0xFF0D1321),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text(
            'Notifications',
            style:
                TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0D1321)),
          ),
          centerTitle: true,
          bottom: TabBar(
            indicatorColor: const Color(0xFF6A34F4),
            labelColor: const Color(0xFF6A34F4),
            unselectedLabelColor: const Color(0xFF8A97A6),
            tabs: const [
              Tab(text: 'General'),
              Tab(text: 'In-App notifications'),
            ],
          ),
        ),
        backgroundColor: const Color(0xFFF4F6F8),
        body: Column(
          children: [
            Expanded(
              child: TabBarView(
                children: [
                  _generalTab(),
                  _inAppTab(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A34F4),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text('Save'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _generalTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      children: [
        _toggleCard(
          title: 'Push Notifications',
          subtitle:
              'You will be notified of in-app updates, progress, announcements and so on.',
          value: pushEnabled,
          onChanged: (v) => setState(() => pushEnabled = v),
        ),
        _toggleCard(
          title: 'Email Notifications',
          subtitle:
              'Receive helpful resources and important updates via mail.',
          value: emailEnabled,
          onChanged: (v) => setState(() => emailEnabled = v),
        ),
        _toggleCard(
          title: 'New features, services & tips',
          subtitle:
              'You will be notified of new features, services & tips via mail.',
          value: featuresEnabled,
          onChanged: (v) => setState(() => featuresEnabled = v),
        ),
      ],
    );
  }

  Widget _inAppTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Common',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B7280)),
          ),
        ),
        _toggleCard(
          title: 'General Notification',
          subtitle: 'You will be notified of in-app updates, progress, announcements and so on.',
          value: generalNotification,
          onChanged: (v) => setState(() => generalNotification = v),
        ),
        _toggleCard(
          title: 'Sound',
          subtitle: 'Receive helpful resources and important updates via mail.',
          value: sound,
          onChanged: (v) => setState(() => sound = v),
        ),
        _toggleCard(
          title: 'Vibrate',
          subtitle: 'You will be notified with sound when your followed creators create new courses',
          value: vibrate,
          onChanged: (v) => setState(() => vibrate = v),
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'System and services updates',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B7280)),
          ),
        ),
        _toggleCard(
          title: 'App updates',
          subtitle: 'You will be notified of in-app updates, progress, announcements and so on.',
          value: appUpdates,
          onChanged: (v) => setState(() => appUpdates = v),
        ),
        _toggleCard(
          title: 'Bill Reminder',
          subtitle: 'Receive helpful resources and important updates via mail.',
          value: billReminder,
          onChanged: (v) => setState(() => billReminder = v),
        ),
        _toggleCard(
          title: 'Promotion',
          subtitle: 'You will be notified of new features, services & tips via mail.',
          value: promotion,
          onChanged: (v) => setState(() => promotion = v),
        ),
      ],
    );
  }

  Widget _toggleCard({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDDE3EA)),
        boxShadow: const [
          BoxShadow(color: Color(0x16000000), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0D1321),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style:
                        const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF6A34F4),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: const Color(0xFFE5E7EB),
            ),
          ],
        ),
      ),
    );
  }
}