import 'package:antway/services/ProfileService.dart';
import 'package:antway/widgets/BottomBar.dart';
import 'package:antway/widgets/ModernDivider.dart';
import 'package:antway/widgets/ProfileLevel.dart';
import 'package:antway/widgets/TasksWidget.dart';
import 'package:antway/widgets/WeeklyStreak.dart';
import 'package:antway/widgets/modals/AddTaskModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
        extendBodyBehindAppBar: true, // İçeriği status barın altına kadar uzatır
        extendBody: true,
      body: SizedBox.expand(
        child: Stack(

        children: [
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                Stack(
                  children: [
                    ShaderMask(
                      shaderCallback: (rect) {
                        return const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black, Colors.transparent],
                          stops: [0.5, 0.9],
                        ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
                      },
                      blendMode: BlendMode.dstIn,
                      child: Container(
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.55,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFF2F80ED), Color(0xFFF2F2F2)],
                          ),
                          image: DecorationImage(
                            image: NetworkImage('https://i.pinimg.com/1200x/31/86/4c/31864cfbd94d431fda1ceaffbbbbc029.jpg'),
                            fit: BoxFit.cover,
                            alignment: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),

                    // İçerik (SafeArea ile birlikte)
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Consumer<ProfileService>(
                          builder: (context, profile, child) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const ProfileLevel(),
                                Container(
                                  margin: const EdgeInsets.only(top: 140),
                                  child: Center(
                                    child: Column(
                                      children: [
                                        Text(
                                          "Hey, ${profile.user?.name.split(' ')[0] ?? 'Karınca'}",
                                          style: GoogleFonts.poppins(
                                            letterSpacing: -0.8,
                                            fontSize: 35,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Bugün hedeflere odaklanalım!",
                                          style: GoogleFonts.playfairDisplay(
                                            fontStyle: FontStyle.italic,
                                            letterSpacing: -0.2,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 30),
                                WeeklyStreak(),
                                const SizedBox(height: 20),
                                ModernDivider(title: "Görevler"),
                                TasksWidget(),
                                const SizedBox(height: 100),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).padding.bottom > 0 ? 10 : 10,
            child: BottomBar(
              currentIndex: _selectedIndex,
              onTap: (index) {},
            ),
          ),
          // GÖREV EKLEME BUTONU (FAB)
          Positioned(
            right: 24,
            bottom: 100, // BottomBar'ın üstünde durması için
            child: FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const AddTaskModal(),
                );
              },
              backgroundColor: const Color(0xFF2F80ED),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: const Icon(Icons.add, color: Colors.white, size: 30),
            ),
          ),
        ],
      ),
    )
    );
  }
}