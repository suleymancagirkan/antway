import 'package:antway/models/TaskModel.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:antway/services/TaskService.dart';
import 'package:antway/widgets/TaskCard.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TasksWidget extends StatefulWidget {
  const TasksWidget({super.key});

  @override
  State<StatefulWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  final TaskService _taskService = TaskService();
  final List<String> tabs = ["Tümü", "Hedefler", "Bitenler"];
  String selectedTab = "Tümü";

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileService>();
    final uid = profile.user?.uid;

    if (uid == null) return const SizedBox.shrink();

    return Column(
      children: [
        // Sekme Menüsü
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Row(
            children: tabs.map((tab) {
              bool isSelected = selectedTab == tab;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selectedTab = tab),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: isSelected ? Colors.black : Colors.transparent,
                    ),
                    child: Text(
                      tab,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : Colors.black.withOpacity(0.4),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 15),
        // Gerçek Zamanlı Görev Listesi
        StreamBuilder<List<TaskModel>>(
          stream: _taskService.getTasks(uid),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: Padding(
                padding: EdgeInsets.all(20.0),
                child: CircularProgressIndicator(color: Color(0xFF2F80ED)),
              ));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    "Henüz bir görev yok.\n(+) butonu ile hemen ekle!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
                  ),
                ),
              );
            }

            var tasks = snapshot.data!;
            if (selectedTab == "Hedefler") {
              tasks = tasks.where((t) => !t.isCompleted).toList();
            } else if (selectedTab == "Bitenler") {
              tasks = tasks.where((t) => t.isCompleted).toList();
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tasks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) => TaskCard(task: tasks[index]),
            );
          },
        ),
      ],
    );
  }
}
