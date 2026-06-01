import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:solar_icons/solar_icons.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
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
          "Yardım Merkezi",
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
            _buildSearchBar(),
            const SizedBox(height: 32),
            _buildSectionHeader("Sıkça Sorulan Sorular"),
            _buildFaqAccordion(),
            const SizedBox(height: 32),
            _buildSectionHeader("Bize Ulaşın"),
            _buildSettingsGroup([
              _buildContactItem(context, SolarIconsOutline.letter, "E-posta Destek", "destek@antway.com"),
              _buildContactItem(context, SolarIconsOutline.chatLine, "Canlı Destek", "Çevrimiçi"),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: const Icon(SolarIconsOutline.magnifier, color: Colors.black26),
          hintText: "Nasıl yardımcı olabiliriz?",
          hintStyle: GoogleFonts.poppins(color: Colors.black26, fontSize: 14),
          border: InputBorder.none,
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

  Widget _buildFaqAccordion() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: Column(
          children: [
            _buildExpansionItem(
              "Ant Coin nasıl kazanılır?",
              "Görevlerini tamamladıkça ve odaklanma sürelerini artırdıkça Ant Coin kazanırsın. Ayrıca günlük giriş ödülleri de mevcuttur.",
            ),
            _buildExpansionItem(
              "Görevlerimi nasıl düzenlerim?",
              "Ana ekrandaki görevler listesinde düzenlemek istediğin görevin üzerine basılı tutarak veya görev detay sayfasından düzenleyebilirsin.",
            ),
            _buildExpansionItem(
              "Premium üyelik avantajları nelerdir?",
              "Premium ile reklamsız deneyim, özel profil temaları, sınırsız görev oluşturma ve detaylı istatistik analizlerine erişebilirsin.",
            ),
            _buildExpansionItem(
              "Hesabımı nasıl silebilirim?",
              "Hesap ayarları sayfasının en altında bulunan 'Hesabı Sil' butonuna tıklayarak verilerini kalıcı olarak silebilirsin.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionItem(String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      iconColor: const Color(0xFF2F80ED),
      collapsedIconColor: Colors.black12,
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      expandedAlignment: Alignment.centerLeft,
      children: [
        Text(
          answer,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.black54,
            height: 1.5,
          ),
        ),
      ],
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

  Widget _buildContactItem(BuildContext context, IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF2F80ED), size: 22),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 13,
          color: Colors.black38,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black12),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$title ile iletişime geçiliyor...")),
        );
      },
    );
  }
}
