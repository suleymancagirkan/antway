import 'package:antway/services/ProfileService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            // --- KAPAK FOTOĞRAFI ---
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://img.freepik.com/premium-vector/sky-background-minimal-nature-design-vector_53876-1123682.jpg?w=740",
                  ),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
            
            // --- PROFİL RESMİ (AVATAR) ---
            Positioned(
              bottom: -45,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFFF1F3F5),
                  backgroundImage: NetworkImage(
                    "https://i.pinimg.com/236x/14/cf/8d/14cf8d9576e01f87a886162c2dfdd3bc.jpg",
                  ),
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 55),
        
        // --- İSİM VE ÜNVAN ---
        Consumer<ProfileService>(
          builder: (context, profile, child) {
            return Column(
              children: [
                Text(
                  profile.fullName,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  "${profile.level < 5 ? 'Acemi' : profile.level < 15 ? 'İşçi' : 'Usta'} Karınca • Seviye ${profile.level}",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2F80ED),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
