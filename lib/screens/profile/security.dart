import 'package:antway/screens/profile/active_sessions.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/modals/ChangePasswordModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class SecuritySettingsPage extends StatelessWidget {
  const SecuritySettingsPage({super.key});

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
          "Güvenlik",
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
            _buildSectionHeader("Hesap Güvenliği"),
            _buildSettingsGroup([
              _buildSimpleItem(context, "Şifre Değiştir", SolarIconsOutline.key),
              _buildSwitchItem(
                context,
                "İki Faktörlü Doğrulama",
                profile.getSetting('2fa_enabled', false),
                (val) => profile.updateSetting('2fa_enabled', val),
              ),
              _buildSwitchItem(
                context,
                "Biyometrik Giriş",
                profile.getSetting('biometrics_enabled', false),
                (val) => profile.updateSetting('biometrics_enabled', val),
              ),
            ]),
            const SizedBox(height: 32),
            _buildSectionHeader("Cihazlar"),
            _buildSettingsGroup([
              _buildSimpleItem(context, "Aktif Oturumlar", SolarIconsOutline.monitor),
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

  Widget _buildSimpleItem(BuildContext context, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87, size: 22),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black12),
      onTap: () {
        if (title == "Şifre Değiştir") {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const ChangePasswordModal(),
          );
        } else if (title == "Aktif Oturumlar") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ActiveSessionsPage()),
          );
        }
      },
    );
  }
}
