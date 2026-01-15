import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/onboarding_screens/summary_screen.dart';
import 'package:receipt_sync/utils/global.dart';

import '../../utils/screen_tracker.dart';

class SetupLoadingScreen extends StatefulWidget {
  const SetupLoadingScreen({super.key});

  @override
  State<SetupLoadingScreen> createState() => _SetupLoadingScreenState();
}

class _SetupLoadingScreenState extends State<SetupLoadingScreen> {
  double progress = 0.0;
  int completedSteps = 0;

  final List<String> steps = ['Google Sheets sync', 'Receipt categories', 'Expense tracking', 'Smart notifications', 'Dashboard preferences'];

  Timer? _timer;

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _startProgress();
  }

  void _startProgress() {
    const totalDuration = 5; // seconds
    const tick = Duration(milliseconds: 50);
    final totalTicks = (totalDuration * 1000) ~/ tick.inMilliseconds;
    int currentTick = 0;

    _timer = Timer.periodic(tick, (timer) {
      setState(() {
        currentTick++;
        progress = currentTick / totalTicks;

        // Complete a step roughly every 20%
        completedSteps = (progress * steps.length).floor();
      });

      if (progress >= 1.0) {
        timer.cancel();
        _goNext();
      }
    });
  }

  void _goNext() {
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.offAll(() => const SummaryScreen());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    ScreenTracker.stop(Get.currentRoute);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              /// Percentage
              Text('${(progress * 100).floor()}%', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w700)),

              const SizedBox(height: 12),

              /// Title
              const Text(
                "We’re setting\neverything up for you",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, height: 1.3),
              ),

              const SizedBox(height: 30),

              /// Progress bar
              _GradientProgressBar(progress: progress),

              const SizedBox(height: 10),

              /// Subtext
              const Text('Analyzing your responses...', style: TextStyle(fontSize: 14, color: Colors.grey)),

              const SizedBox(height: 36),

              /// Section title
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Setting up your account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ),

              const SizedBox(height: 16),

              /// Steps list
              ...List.generate(
                steps.length,
                (index) => _SetupRow(
                  text: steps[index],
                  state: index < completedSteps
                      ? SetupState.done
                      : index == completedSteps
                      ? SetupState.loading
                      : SetupState.pending,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientProgressBar extends StatelessWidget {
  final double progress;

  const _GradientProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(20)),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: progress.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(colors: [Color(0xFFFF7A59), Color(0xFF8B5CF6), Color(0xFF3B82F6)]),
          ),
        ),
      ),
    );
  }
}

enum SetupState { pending, loading, done }

class _SetupRow extends StatelessWidget {
  final String text;
  final SetupState state;

  const _SetupRow({required this.text, required this.state});

  @override
  Widget build(BuildContext context) {
    Widget icon;

    switch (state) {
      case SetupState.done:
        icon = const Icon(Icons.check_circle, size: 22, color: AppColors.primary);
        break;
      case SetupState.loading:
        icon = const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2));
        break;
      case SetupState.pending:
      default:
        icon = const Icon(Icons.radio_button_unchecked, size: 22, color: Colors.grey);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 14),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
