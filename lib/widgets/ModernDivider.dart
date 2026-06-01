import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ModernDivider extends StatelessWidget {
  final String title;
  const ModernDivider({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Tüm genişliği kaplamasını zorla
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
      child: Row(
        children: [
          // Sol Çizgi
          Expanded(
            child: Container(
              height: 1.2, // Biraz daha belirgin olması için kalınlığı artırdık
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.0),
                    Colors.black.withOpacity(0.15), // Opaklığı artırdık
                  ],
                ),
              ),
            ),
          ),

          // Orta Yazı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.4),
                letterSpacing: 1.5,
              ),
            ),
          ),

          // Sağ Çizgi
          Expanded(
            child: Container(
              height: 1.2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.15),
                    Colors.black.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}