import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/modals/EditProfileFieldModal.dart';
import 'package:antway/widgets/modals/DeleteAccountConfirmationModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch kullanarak veriler Firestore'da değiştikçe ekranın yenilenmesini sağlıyoruz.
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
          "Hesap Ayarları",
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
          children: [
            _buildProfileSection(context),
            const SizedBox(height: 32),
            _buildSettingsGroup([
              _buildSettingItem(context, "Ad Soyad", profile.fullName),
              _buildSettingItem(context, "E-posta", profile.email),
              _buildSettingItem(context, "Telefon", profile.phone),
            ]),
            const SizedBox(height: 24),
            _buildSettingsGroup([
              _buildSettingItem(context, "Doğum Tarihi", profile.birthDate),
              _buildSettingItem(context, "Cinsiyet", profile.gender),
            ]),
            const SizedBox(height: 40),
            TextButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const DeleteAccountConfirmationModal(),
                );
              },
              child: Text(
                "Hesabı Sil",
                style: GoogleFonts.poppins(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://i.pinimg.com/236x/14/cf/8d/14cf8d9576e01f87a886162c2dfdd3bc.jpg",
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFF2F80ED),
                shape: BoxShape.circle,
              ),
              child: const Icon(SolarIconsOutline.camera, color: Colors.white, size: 20),
            ),
          ),
        ],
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

  Widget _buildSettingItem(BuildContext context, String label, String value) {
    final profile = context.read<ProfileService>();
    return ListTile(
      title: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Colors.black38,
        ),
      ),
      subtitle: Text(
        value.isEmpty ? "Belirtilmemiş" : value,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black12),
      onTap: () {
        if (label == "Doğum Tarihi") {
          _showDatePicker(context);
        } else if (label == "Cinsiyet") {
          _showGenderPicker(context);
        } else {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => EditProfileFieldModal(
              fieldName: label,
              currentValue: value,
            ),
          );
        }
      },
    );
  }

  void _showDatePicker(BuildContext context) async {
    final profile = context.read<ProfileService>();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2F80ED),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      profile.updateBirthDate(DateFormat('dd MMMM yyyy', 'tr_TR').format(picked));
    }
  }

  void _showGenderPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Cinsiyet Seçin", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 24),
            _buildGenderOption(context, "Erkek"),
            const SizedBox(height: 12),
            _buildGenderOption(context, "Kız"),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderOption(BuildContext context, String label) {
    final profile = context.read<ProfileService>();
    bool isSelected = profile.gender == label;

    return InkWell(
      onTap: () {
        profile.updateGender(label);
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2F80ED).withValues(alpha: 0.05) : const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? const Color(0xFF2F80ED) : Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(
              SolarIconsBold.user,
              color: isSelected ? const Color(0xFF2F80ED) : Colors.black38,
              size: 20,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? const Color(0xFF2F80ED) : Colors.black87,
              ),
            ),
            const Spacer(),
            if (isSelected) const Icon(Icons.check_circle, color: Color(0xFF2F80ED), size: 20),
          ],
        ),
      ),
    );
  }
}
