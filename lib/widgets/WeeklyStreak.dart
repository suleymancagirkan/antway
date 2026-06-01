import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class WeeklyStreak extends StatelessWidget {
  const WeeklyStreak({super.key});

  @override
  Widget build(BuildContext context) {
    // Haftanın başlangıcını (Pazartesi) bul
    DateTime now = DateTime.now();
    int currentWeekday = now.weekday; // 1 (Mon) - 7 (Sun)
    DateTime monday = now.subtract(Duration(days: currentWeekday - 1));

    List<DateTime> weekDays = List.generate(7, (index) => monday.add(Duration(days: index)));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2F80ED).withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: weekDays.map((date) {
          bool isToday = DateFormat('yyyy-MM-dd').format(date) == DateFormat('yyyy-MM-dd').format(now);
          // İleride burası ProfileService'den gelen 'tamamlanan görevler' verisine bağlanacak
          bool isDone = date.isBefore(now) && !isToday; 

          return Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                color: isToday ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isToday
                    ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]
                    : null,
                border: isToday ? Border.all(color: Colors.grey.shade100) : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    DateFormat('E').format(date).substring(0, 3), // Mon, Tue...
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                      color: isToday ? Colors.black : Colors.grey.shade400,
                    ),
                  ),
                  const SizedBox(height: 10),
                  isDone
                      ? const Icon(
                    Icons.local_fire_department_rounded,
                    size: 22,
                    color: Color(0xFF2F80ED),
                  )
                      : Text(
                    date.day.toString(),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isToday ? const Color(0xFF2F80ED) : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
