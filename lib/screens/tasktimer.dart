import 'dart:async';
import 'package:antway/models/TaskModel.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:antway/services/TaskService.dart';
import 'package:antway/widgets/modals/DoneTaskModal.dart';
import 'package:antway/widgets/modals/LevelUpModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class TaskTimerPage extends StatefulWidget {
  final TaskModel task;
  const TaskTimerPage({super.key, required this.task});

  @override
  State<TaskTimerPage> createState() => _TaskTimerPageState();
}

class _TaskTimerPageState extends State<TaskTimerPage> with WidgetsBindingObserver {
  Timer? _timer;
  late int _seconds;
  late final int _totalSeconds;
  bool _isActive = false;
  final TaskService _taskService = TaskService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _totalSeconds = widget.task.duration * 60;
    _seconds = _totalSeconds;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Uygulama arka plana giderse timer'ı durdur ve ilerlemeyi kaydet
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      if (_isActive) {
        _toggleTimer();
        _updateFirestoreProgress();
      }
    }
  }

  void _toggleTimer() {
    if (_isActive) {
      _timer?.cancel();
      _updateFirestoreProgress(); // Durdurulduğunda ana sayfadaki kartı güncelle
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_seconds > 0) {
          setState(() {
            _seconds--;
          });
          
          // Her 10 saniyede bir ana sayfadaki ilerleme çubuğunu sessizce güncelle
          if (_seconds % 10 == 0) {
            _updateFirestoreProgress();
          }

          if (_seconds == 0) {
            _timer?.cancel();
            setState(() => _isActive = false);
            _completeTask();
          }
        }
      });
    }
    setState(() => _isActive = !_isActive);
  }

  Future<void> _updateFirestoreProgress() async {
    final profile = context.read<ProfileService>();
    if (profile.user == null) return;

    double progressValue = 1 - (_seconds / _totalSeconds);
    int progressPercent = (progressValue * 100).toInt();
    
    // Firestore'da 'currentProgress' alanını güncelliyoruz
    await _taskService.updateTaskProgress(
      profile.user!.uid, 
      widget.task.id, 
      progressPercent
    );
  }

  Future<void> _completeTask() async {
    final profile = context.read<ProfileService>();
    
    // Ödül hesaplama: Dakika başına 20 XP ve 5 Coin
    int earnedXp = widget.task.duration * 20;
    int earnedCoins = widget.task.duration * 5;

    await _taskService.completeTask(profile.user!.uid, widget.task.id);
    bool leveledUp = await profile.addRewards(earnedXp, earnedCoins);

    if (mounted) {
      _showDoneModal(earnedXp, earnedCoins, leveledUp ? profile.level : null);
    }
  }

  void _showDoneModal(int xp, int coins, int? newLevel) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DoneTaskModal(taskName: widget.task.title),
    ).then((_) {
      if (newLevel != null && mounted) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => LevelUpModal(newLevel: newLevel),
        ).then((_) {
          if (mounted) Navigator.of(context).pop();
        });
      } else {
        if (mounted) Navigator.of(context).pop();
      }
    });
  }

  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progressValue = 1 - (_seconds / _totalSeconds);
    int progressPercent = (progressValue * 100).toInt();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 500, height: 500,
              decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF2F80ED).withValues(alpha: 0.1)),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                const SizedBox(height: 20),
                _buildTaskHeader(),
                const Spacer(),
                _buildTimerCircle(progressValue, progressPercent),
                const Spacer(),
                _buildActionButton(),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildHeaderIcon(icon: Icons.arrow_back_ios_new, onTap: () {
            _updateFirestoreProgress(); // Çıkarken son ilerlemeyi kaydet
            Navigator.pop(context);
          }),
          Text("Odaklanma Modu", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
          const SizedBox(width: 45),
        ],
      ),
    );
  }

  Widget _buildTaskHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 30, offset: const Offset(0, 15))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFF2F80ED).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(18)),
              child: const Icon(SolarIconsBold.mapPoint, color: Color(0xFF2F80ED), size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("GÖREV", style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w800, color: const Color(0xFF2F80ED), letterSpacing: 1.2)),
                  Text(widget.task.title, style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.black, height: 1.2)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerCircle(double progress, int percent) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 300, height: 300,
          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 50, offset: const Offset(0, 25))]),
        ),
        SizedBox(
          width: 260, height: 260,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 12,
            backgroundColor: const Color(0xFFF1F3F5),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2F80ED)),
            strokeCap: StrokeCap.round,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_formatTime(_seconds), style: GoogleFonts.poppins(fontSize: 72, fontWeight: FontWeight.w700, color: Colors.black, letterSpacing: -3)),
            Text("%$percent TAMAMLANDI", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w800, color: const Color(0xFF2F80ED), letterSpacing: 2)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GestureDetector(
        onTap: _toggleTimer,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 76,
          decoration: BoxDecoration(
            color: _isActive ? Colors.white : const Color(0xFF2F80ED),
            borderRadius: BorderRadius.circular(38),
            border: Border.all(color: _isActive ? const Color(0xFF2F80ED).withValues(alpha: 0.3) : Colors.transparent, width: 2),
            boxShadow: _isActive ? [] : [BoxShadow(color: const Color(0xFF2F80ED).withValues(alpha: 0.3), blurRadius: 30, offset: const Offset(0, 15))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_isActive ? Icons.pause_rounded : Icons.play_arrow_rounded, color: _isActive ? const Color(0xFF2F80ED) : Colors.white, size: 32),
              const SizedBox(width: 12),
              Text(_isActive ? "DURAKLAT" : "ODAKLANMAYA BAŞLA", style: GoogleFonts.poppins(color: _isActive ? const Color(0xFF2F80ED) : Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIcon({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.black.withValues(alpha: 0.05))),
        child: Icon(icon, size: 20, color: Colors.black),
      ),
    );
  }
}
