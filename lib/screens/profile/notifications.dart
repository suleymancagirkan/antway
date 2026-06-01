import 'package:antway/services/ProfileService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class NotificationsSettingsPage extends StatelessWidget {
  const NotificationsSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileService>();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Bildirimler",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Genel Ayarlar"),
            _buildSettingsGroup([
              _buildSwitchItem(
                context,
                "Anlık Bildirimler",
                profile.getSetting('push_enabled', true),
                (val) => profile.updateSetting('push_enabled', val),
              ),
              _buildSwitchItem(
                context,
                "E-posta Bildirimleri",
                profile.getSetting('email_enabled', false),
                (val) => profile.updateSetting('email_enabled', val),
              ),
            ]),
            const SizedBox(height: 32),
            _buildSectionHeader("Hatırlatıcılar"),
            _buildSettingsGroup([
              _buildSwitchItem(
                context,
                "Görev Hatırlatıcıları",
                profile.getSetting('task_reminders', true),
                (val) => profile.updateSetting('task_reminders', val),
              ),
              _buildSwitchItem(
                context,
                "Seviye Atladığımda",
                profile.getSetting('level_up_notifications', true),
                (val) => profile.updateSetting('level_up_notifications', val),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black45,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Column(children: items),
    );
  }

  Widget _buildSwitchItem(BuildContext context, String title, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      trailing: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFF2F80ED),
      ),
      onTap: () => onChanged(!value),
    );
  }
}
