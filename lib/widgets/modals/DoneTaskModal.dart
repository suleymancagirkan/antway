import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/modals/LevelUpModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class DoneTaskModal extends StatelessWidget {
  final String taskName;
  final int earnedXP;
  final int earnedCoins;

  const DoneTaskModal({
    super.key,
    required this.taskName,
    this.earnedXP = 25,
    this.earnedCoins = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 32),

          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF00E676).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                SolarIconsBold.checkCircle,
                color: Color(0xFF00E676),
                size: 40,
              ),
            ),
          ),
          const SizedBox(height: 24),

          Text(
            "Tebrikler!",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "\"$taskName\"\ngörevini başarıyla tamamladın.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.black54,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(
                child: _buildRewardCard(
                  label: "DENEYİM PUANI",
                  value: "$earnedXP XP",
                  iconWidget: const Icon(SolarIconsBold.star, color: Color(0xFF2F80ED), size: 24),
                  color: const Color(0xFF2F80ED),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildRewardCard(
                  label: "ANT COIN",
                  value: "$earnedCoins AC",
                  iconWidget: Image.asset("assets/images/coin.png", width: 28, height: 28),
                  color: Colors.amber,
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: () async {
                final profile = Provider.of<ProfileService>(context, listen: false);
                // addRewards artık async ve Future<bool> döndürüyor.
                bool leveledUp = await profile.addRewards(earnedXP, earnedCoins);
                int newLevel = profile.level;

                // DoneTaskModal'ı kapat ve seviye atlayıp atlamadığını geri döndür
                if (context.mounted) {
                  Navigator.pop(context, leveledUp ? newLevel : null);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
              ),
              child: Text(
                "YOLCULUĞA DEVAM ET",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildRewardCard({
    required String label,
    required String value,
    required Widget iconWidget,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          iconWidget,
          const SizedBox(height: 14),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: Colors.black38,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
