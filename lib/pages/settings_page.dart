import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifLowongan = true;
  bool modeGelap = false;
  bool notifLamaran = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pengaturan')),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Notifikasi Lowongan Baru'),
            value: notifLowongan,
            onChanged: (val) => setState(() => notifLowongan = val),
          ),
          SwitchListTile(
            title: Text('Mode Gelap'),
            value: modeGelap,
            onChanged: (val) => setState(() => modeGelap = val),
          ),
          SwitchListTile(
            title: Text('Notifikasi Status Lamaran'),
            value: notifLamaran,
            onChanged: (val) => setState(() => notifLamaran = val),
          ),
        ],
      ),
    );
  }
}
