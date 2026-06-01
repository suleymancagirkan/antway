import 'package:antway/models/TaskModel.dart';
import 'package:antway/screens/tasktimer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:solar_icons/solar_icons.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  
  const TaskCard({ super.key, required this.task });

  @override
  Widget build(BuildContext context) {
    int progress = task.currentProgress;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "Süre",
                      style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Colors.black.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: Colors.black.withValues(alpha: 0.05),
                        border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
                      ),
                      child: Row(
                        children: [
                          Icon(SolarIconsOutline.clockCircle, size: 14, color: Colors.black.withValues(alpha: 0.7)),
                          const SizedBox(width: 4),
                          Text(
                            "${task.duration} dk",
                            style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: Colors.black.withValues(alpha: 0.7)),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "İlerleme",
                      style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Colors.black.withValues(alpha: 0.6)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress / 100,
                          backgroundColor: const Color(0xFFF1F1F1),
                          color: const Color(0xFF2F80ED),
                          minHeight: 6,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "%$progress",
                      style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2F80ED)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          if (!task.isCompleted)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TaskTimerPage(task: task)),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF2F80ED), width: 2),
                  borderRadius: BorderRadius.circular(13)
                ),
                child: Text(
                  "Başlat",
                  style: GoogleFonts.poppins(
                      color: const Color(0xFF2F80ED),
                      fontWeight: FontWeight.w600,
                      fontSize: 13),
                ),
              )
            )
          else
            const Icon(Icons.check_circle, color: Colors.green, size: 28),
        ],
      ),
    );
  }
}
