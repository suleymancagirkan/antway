import 'dart:ui';
import 'package:antway/screens/profile.dart';
import 'package:antway/screens/progress.dart';
import 'package:antway/screens/home.dart';
import 'package:antway/screens/tasks.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:google_fonts/google_fonts.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

class BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Container(
        height: 66,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.black.withValues(alpha: 0.08), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(5, 5),
              inset: true
            )
          ]
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _BarItem(
                  icon: SolarIconsOutline.home2,
                  activeIcon: SolarIconsBold.home2,
                  label: "Menü",
                  active: currentIndex == 0,
                  onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage())
                  ),
                ),
                _BarItem(
                  icon: SolarIconsOutline.clipboardList,
                  activeIcon: SolarIconsBold.clipboardList,
                  label: "Görevler",
                  active: currentIndex == 1,
                  onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const TasksPage())
                  ),
                ),
                _BarItem(
                  icon: SolarIconsOutline.graphUp,
                  activeIcon: SolarIconsBold.graphUp,
                  label: "İlerleme",
                  active: currentIndex == 2,
                  onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const ProgressPage())
                  ),
                ),
                _BarItem(
                  icon: SolarIconsOutline.user,
                  activeIcon: SolarIconsBold.user,
                  label: "Profil",
                  active: currentIndex == 3,
                  onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const ProfilePage())
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BarItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _BarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: Container(
            width: 65,
            height: 54,
            decoration: BoxDecoration(
              color: active ? Colors.black.withValues(alpha: 0.05) : Colors
                  .transparent,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: active ? Colors.black.withValues(alpha: 0.1) : Colors
                    .transparent,
                width: 1,
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  active ? activeIcon : icon,
                  size: 22, // İkonu 24'ten 22'ye çektik, daha zarif oldu
                  color: active ? Colors.black : Colors.black26,
                ),
                // Mesafeyi neredeyse sıfıra çektik
                const SizedBox(height: 1),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 9.5, // Fontu yarım tık küçülttük
                    fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                    color: active ? Colors.black : Colors.black38,
                    letterSpacing: -0.5, // Daha da sıkıştırdık
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}