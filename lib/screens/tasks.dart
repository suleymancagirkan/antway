import 'package:antway/models/TaskModel.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:antway/services/TaskService.dart';
import 'package:antway/widgets/BottomBar.dart';
import 'package:antway/widgets/ProfileLevel.dart';
import 'package:antway/widgets/TasksWidget.dart';
import 'package:antway/widgets/modals/AddTaskModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  int _selectedIndex = 1;
  final TaskService _taskService = TaskService();

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileService>();
    final uid = profile.user?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SizedBox.expand(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.3,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF2F80ED), Color(0xFFF2F2F2)],
                  stops: [0.0, 0.8],
                ),
              ),
            ),
            Positioned.fill(
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new, size: 18),
                            ),
                          ),
                          Text(
                            "Görevlerim",
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const ProfileLevel(),
                        ],
                      ),
                      const SizedBox(height: 35),
                      Text(
                        "Hedeflerine\nOdaklan",
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (uid != null)
                        StreamBuilder<List<TaskModel>>(
                          stream: _taskService.getTasks(uid),
                          builder: (context, snapshot) {
                            final count = snapshot.data?.where((t) => !t.isCompleted).length ?? 0;
                            return Text(
                              "Bugün tamamlaman gereken $count görevin var.",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black.withOpacity(0.5),
                                fontWeight: FontWeight.w400,
                              ),
                            );
                          },
                        ),
                      const SizedBox(height: 30),
                      TasksWidget(),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 10,
              child: BottomBar(
                currentIndex: _selectedIndex,
                onTap: (index) {},
              ),
            ),
            // GÖREV EKLEME BUTONU (FAB)
            Positioned(
              right: 24,
              bottom: 100,
              child: FloatingActionButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => AddTaskModal(),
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
      ),
    );
  }
}
