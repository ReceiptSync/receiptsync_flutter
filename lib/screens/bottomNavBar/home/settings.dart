import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsOn = true;

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF6F4FA);
    final purple = Colors.black87;
    final cardRadius = 14.0;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back + Title
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.maybePop(context),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(color: Color(0x0A000000), blurRadius: 6, offset: Offset(0,2))
                        ],
                      ),
                      child: const Icon(Icons.arrow_back, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Settings',
                      style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Account card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                  boxShadow: const [ BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0,6)) ],
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0xFFCCE6FF),
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      title: const Text('Alex Johnson', style: TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: const Text('alex.j@email.com'),
                    ),
                    const Divider(height: 0.5, thickness: 0.5),
                    ListTile(
                      onTap: () {
                        // open google sheets connection settings
                      },
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      title: const Text('Google Sheets'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text('Connected', style: TextStyle(color: Colors.black54)),
                          SizedBox(width: 8),
                          Icon(Icons.check_circle, color: Color(0xFF2ECC71), size: 20),
                          SizedBox(width: 8),
                          Icon(Icons.chevron_right, color: Colors.black38),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Preferences card
              _sectionCard(children: [
                _settingsTile(
                  label: 'Default Category',
                  trailingText: 'Groceries',
                  onTap: () {
                    // choose default category
                  },
                ),
                _divider(),
                _settingsTile(
                  label: 'Currency',
                  trailingText: 'USD',
                  onTap: () {
                    // choose currency
                  },
                ),
                _divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Row(
                    children: [
                      const Expanded(child: Text('Notifications', style: TextStyle(fontSize: 16))),
                      Switch(
                        value: notificationsOn,
                        onChanged: (v) => setState(() => notificationsOn = v),
                      ),
                    ],
                  ),
                ),
              ]),

              const SizedBox(height: 18),

              // Data card
              _sectionCard(children: [
                _settingsTile(label: 'Export All Data', onTap: () {}),
                _divider(),
                _settingsTile(label: 'Clear Cache', onTap: () {}),
              ]),

              const SizedBox(height: 18),

              // Support card
              _sectionCard(children: [
                _settingsTile(label: 'Help Center', onTap: () {}),
                _divider(),
                _settingsTile(label: 'Contact Us', onTap: () {}),
                _divider(),
                _settingsTile(label: 'Privacy Policy', onTap: () {}),
              ]),

              const SizedBox(height: 26),

              // Sign out button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onSignOut,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    side: const BorderSide(color: Color(0x00FF0000), width: 0),
                  ),
                  child: const Text('Sign Out', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.red)),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  void _onSignOut() {
    // show confirmation or perform sign out
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              // perform sign out logic here
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Signed out (stub)')));
            },
            child: const Text('Sign Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  static Widget _divider() => const Divider(height: 0.5, thickness: 0.5, color: Color(0xFFEAEAEA));

  static Widget _settingsTile({required String label, String? trailingText, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(label, style: const TextStyle(fontSize: 16)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null) Text(trailingText, style: const TextStyle(color: Colors.black54)),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: Colors.black38),
        ],
      ),
    );
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [ BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0,6)) ],
      ),
      child: Column(children: children),
    );
  }
}
