import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("PROFILE"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),


      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile picture
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://i.pinimg.com/originals/f3/15/8a/f3158a0e2e7096eb0cfe7186ce4c6652.gif"), // your local image
            ),
            const SizedBox(height: 12),

            // Name
            const Text(
              "Rang Monyvorn",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),

            // Email
            const Text(
              "monyvornrang89@gmail.com",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("Account"),

            _buildListTile(Icons.edit, "Edit Profile"),
            _buildListTile(Icons.lock, "Change Password"),
            _buildListTile(Icons.notifications, "Notifications"),
            _buildListTile(Icons.privacy_tip, "Privacy"),



            const SizedBox(height: 20),
            _buildSectionTitle("Settings"),

            _buildListTile(Icons.language, "Language"),
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode),
              title: const Text("Dark Mode"),
              value: true,
              onChanged: (val) {},
            ),

            const SizedBox(height: 20),

            // Logout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () {
                  // TODO: add logout logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Log Out",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Section title widget
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }

  // Reusable list tile widget
  Widget _buildListTile(IconData icon, String text) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // TODO: add navigation
      },
    );
  }
}
