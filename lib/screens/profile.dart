import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/BottomBar.dart';
import 'package:antway/widgets/ProfileCard.dart';
import 'package:antway/screens/home.dart';
import 'package:antway/screens/tasks.dart';
import 'package:antway/screens/profile/account_settings.dart';
import 'package:antway/screens/profile/notifications.dart';
import 'package:antway/screens/profile/security.dart';
import 'package:antway/screens/profile/help_center.dart';
import 'package:antway/screens/store.dart';
import 'package:antway/widgets/modals/LogoutConfirmationModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final int _selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  const ProfileCard(),

                  const SizedBox(height: 32),

                  Consumer<ProfileService>(
                    builder: (context, profile, child) {
                      return Row(
                        children: [
                          _buildSimpleStat(
                            profile.coins.toString(), 
                            "Ant Coin", 
                            "assets/images/coin.png", 
                            const Color(0xFFFFB300),
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StorePage())),
                          ),
                          const SizedBox(width: 12),
                          _buildSimpleStat(
                            profile.gems.toString(), 
                            "Ant Mücevher", 
                            "assets/images/gem.png", 
                            const Color(0xFF2F80ED),
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StorePage())),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFF0F0F0)),
                    ),
                    child: Column(
                      children: [
                        _buildMenuOption(SolarIconsBold.shop, "Antway Mağaza", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const StorePage()));
                        }),
                        _buildMenuOption(SolarIconsBold.user, "Hesap Ayarları", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AccountSettingsPage()));
                        }),
                        _buildMenuOption(SolarIconsBold.bell, "Bildirimler", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsSettingsPage()));
                        }),
                        _buildMenuOption(SolarIconsBold.shieldCheck, "Güvenlik", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const SecuritySettingsPage()));
                        }),
                        _buildMenuOption(SolarIconsBold.help, "Yardım Merkezi", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const HelpCenterPage()));
                        }),
                        _buildMenuOption(SolarIconsOutline.logout, "Çıkış Yap", isLast: true, color: Colors.redAccent, onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => const LogoutConfirmationModal(),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),

          // Bottom Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 10,
            child: BottomBar(
              currentIndex: _selectedIndex,
              onTap: (index) {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleStat(String value, String label, String imagePath, Color color, {VoidCallback? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF0F0F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                imagePath.toString(),
                width: 24,
                height: 24,
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black38,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuOption(IconData icon, String title, {bool isLast = false, Color color = Colors.black87, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: color, size: 22),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black12),
      shape: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFF5F5F5))),
      onTap: onTap,
    );
  }
}
