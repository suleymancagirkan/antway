import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/BottomBar.dart';
import 'package:antway/widgets/ProgressProfileBar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileService>(context);
    final int currentLevel = profile.level;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Stack(
        children: [
          Positioned(
            left: 50,
            top: 0,
            bottom: 0,
            child: Container(
              width: 4,
              color: Colors.black.withValues(alpha: 0.03),
            ),
          ),

          Positioned.fill(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(top: 190, bottom: 120, left: 16, right: 16),
              child: Column(
                children: [
                  _buildRoadmapNode(level: 10, title: "Altın Sandık", isLocked: true, rewardIcon: SolarIconsBold.box),
                  _buildRoadmapNode(level: 9, title: "50 Elmas", isLocked: true, rewardIcon: SolarIconsBold.plain),
                  _buildRoadmapNode(level: 8, title: "Hızlandırıcı", isLocked: true, rewardIcon: SolarIconsBold.bolt),
                  
                  _buildRoadmapNode(
                    level: currentLevel,
                    title: "Sıradaki Ödül",
                    isActive: true,
                    rewardIcon: SolarIconsBold.gift,
                  ),

                  if (currentLevel > 1)
                    _buildRoadmapNode(level: currentLevel - 1, title: "1000 Altın", isCompleted: true, rewardIcon: SolarIconsBold.wadOfMoney),
                  
                  if (currentLevel > 2)
                    _buildRoadmapNode(level: currentLevel - 2, title: "Başlangıç Paketi", isCompleted: true, rewardIcon: SolarIconsBold.star),
                  
                  if (currentLevel == 1)
                    _buildRoadmapNode(level: 0, title: "Maceraya Başla", isCompleted: true, rewardIcon: SolarIconsBold.flag),
                  
                  const SizedBox(height: 40),
                  Text(
                    "Maceran Devam Ediyor",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: const Color(0xFFF2F2F2).withValues(alpha: 0.95),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 10,
                left: 24,
                right: 24,
                bottom: 15,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ProgressProfileBar(),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildHeaderButton("Level", currentLevel.toString(), Colors.blue, true),
                      _buildHeaderButton("Sıralama", "", Colors.white, false),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // BOTTOM BAR (Sabit)
          Positioned(
            left: 0,
            right: 0,
            bottom: 10,
            child: BottomBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoadmapNode({
    required int level,
    required String title,
    required IconData rewardIcon,
    bool isActive = false,
    bool isLocked = false,
    bool isCompleted = false,
  }) {
    // Renk Ayarları
    Color cardColor = isActive ? const Color(0xFFFFA726) : (isCompleted ? const Color(0xFF2F80ED) : Colors.white);
    Color textColor = (isActive || isCompleted) ? Colors.white : Colors.black87;
    Color subTextColor = (isActive || isCompleted) ? Colors.white70 : Colors.black38;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            children: [
              // Sol Kısım: Seviye Kartı
              Expanded(
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Text(
                        level.toString(),
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "Level",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Sağ Kısım: Ödül İkonu (Altıgenimsi/Yuvarlak Tasarım)
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: isLocked ? Colors.white : cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isActive ? Colors.white : (isLocked ? Colors.black12 : Colors.transparent),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isLocked ? Colors.black : cardColor).withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: isCompleted 
                    ? const Icon(Icons.check_circle, color: Colors.white, size: 36)
                    : Icon(rewardIcon, color: isLocked ? Colors.black12 : Colors.white, size: 36),
                ),
              ),
            ],
          ),
          // "Next" veya "Current" Etiketi
          if (isActive)
            Positioned(
              top: -8,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4B4B),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 4)],
                ),
                child: Text(
                  "SIRADAKİ",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(String title, String val, Color color, bool isLevel) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: color,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5, offset: const Offset(0, 2))]),
      child: Row(
        children: [
          if (!isLevel) const Icon(Icons.leaderboard_rounded, size: 16),
          if (!isLevel) const SizedBox(width: 6),
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 13, color: Colors.black)),
          if (isLevel) const SizedBox(width: 6),
          if (isLevel) Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13, color: Colors.black)),
        ],
      ),
    );
  }
}
