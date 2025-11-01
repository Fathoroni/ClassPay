import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool isNotificationOn = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person, color: Colors.grey[700]),
            title: Text("Edit Profil", style: GoogleFonts.montserrat()),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              print("Tombol Edit Profil ditekan");
            },
          ),

          ListTile(
            leading: Icon(Icons.notifications, color: Colors.grey[700]),
            title: Text("Notifikasi", style: GoogleFonts.montserrat()),
            trailing: Switch(
              value: isNotificationOn,
              onChanged: (bool value) {
                setState(() {
                  isNotificationOn = value;
                });
              },
              activeColor: Colors.blue,
            ),
          ),

          ListTile(
            leading: Icon(Icons.info_outline, color: Colors.grey[700]),
            title: Text("Tentang Aplikasi", style: GoogleFonts.montserrat()),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              print("Tombol Tentang Aplikasi ditekan");
            },
          ),

          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text(
              "Keluar",
              style: GoogleFonts.montserrat(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              print("Tombol Keluar ditekan");
            },
          ),
        ],
      ),
    );
  }
}
