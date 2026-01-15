import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/screen_tracker.dart';
import '../../widgets/glass_card.dart';
import 'extacting_data_from_image_screen.dart' show ExtractingReceiptScreen;

class StitchingProcessingScreen extends StatelessWidget {
  const StitchingProcessingScreen({Key? key,required this.images}) : super(key: key);
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    // Colors used directly
    const Color purple = Color(0xFF6C3DF4);
    const Color lightPurple = Color(0xFFEDE4FF);
    const Color neonGreen = Color(0xFF4EE3A1);

    return Scaffold(
      backgroundColor: Color(0xFFF3E9FF),
      appBar: AppBar(title:  Text(
        'Combining Your Photos...',
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),

      ),
      bottom: PreferredSize(preferredSize: Size(Get.width, 10), child:  Container(
        height: 18,
        padding: EdgeInsets.only(bottom: 8),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _miniDot(active: true, color: purple),
              const SizedBox(width: 6),
              _miniDot(active: true, color: purple),
              const SizedBox(width: 6),
              _miniDot(active: false, color: neonGreen),
              const SizedBox(width: 6),
              _miniDot(active: false, color: neonGreen),
              const SizedBox(width: 6),
              _miniDot(active: false, color: neonGreen),
            ],
          ),
        ),
      ),),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main column
            Column(
              children: [

                // Center area: stacked receipts with some vertical scroll
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for(var i in images)
                          _receiptCard(
                            assetPath: i,
                            glowColor: neonGreen.withOpacity(0.25),
                          ),
                          const SizedBox(height: 60),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Center frosted overlay text
            Center(
              child: GlassCard(
                borderRadius: 16,
                blurSigma: 10,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.6),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                borderColor: Colors.white.withOpacity(0.45),
                borderWidth: 1.0,
                child: const Text(
                  'AI is stitching your\nphotos together',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    height: 1.05,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black38,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ),


            // Bottom floating processing card
            Positioned(
              left: 20,
              right: 20,
              bottom: 26,
              child: Builder(
                builder: (context) {
                  return AnimatedProcessingCard(
                    title: 'Processing ${images.length} photos',
                    duration: const Duration(seconds: 2),
                    onComplete: () {
                     Get.off(()=> ExtractingReceiptScreen(images: images));
                    },
                  );
                }
              ),
            ),

          ],
        ),
      ),
    );
  }

  // mini dot used at top
  Widget _miniDot({required bool active, required Color color}) {
    return Container(
      width: active ? 12 : 8,
      height: active ? 12 : 8,
      decoration: BoxDecoration(
        color: active ? color : color.withOpacity(0.25),
        shape: BoxShape.circle,
      ),
    );
  }

  // receipt card with glow
  Widget _receiptCard({
    required String assetPath,
    Color glowColor = Colors.purpleAccent,
    double height = 140,
  }) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // glow
          Container(
            width: 200,
            // height: height + 12,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: glowColor,
                  blurRadius: 28,
                  spreadRadius: 6,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
          ),

          // receipt image card
          Container(
            width: 200,
            // height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withOpacity(0.8)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) {
                // fallback placeholder if asset missing
                return Container(
                  color: const Color(0xFFF6F6F6),
                  alignment: Alignment.center,
                  child: const Icon(Icons.receipt, size: 42, color: Colors.grey),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



/// Animated processing card that animates percent from 0->1 over [duration].
/// Calls [onComplete] when animation finishes.
class AnimatedProcessingCard extends StatefulWidget {
  final String title;
  final Duration duration;
  final VoidCallback? onComplete;

  const AnimatedProcessingCard({
    Key? key,
    required this.title,
    this.duration = const Duration(seconds: 2),
    this.onComplete,
  }) : super(key: key);

  @override
  State<AnimatedProcessingCard> createState() => _AnimatedProcessingCardState();
}

class _AnimatedProcessingCardState extends State<AnimatedProcessingCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctr;
  late final Animation<double> _anim;

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    super.initState();
    _ctr = AnimationController(vsync: this, duration: widget.duration);
    _anim = CurvedAnimation(parent: _ctr, curve: Curves.easeInOut);

    _ctr.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // call completion callback (e.g. navigate)
        widget.onComplete?.call();
      }
    });

    // start animation
    _ctr.forward();
  }

  @override
  void dispose() {
    _ctr.dispose();
    ScreenTracker.stop(Get.currentRoute);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color purple = Color(0xFF6C3DF4);
    const Color bg = Color(0xFFFFFFFF);

    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(16),
      color: bg,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Row: title + animated percent text
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF616161),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // animated percent text
                AnimatedBuilder(
                  animation: _anim,
                  builder: (context, child) {
                    final percentValue = (_anim.value * 100).round();
                    return Text(
                      '$percentValue%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF424242),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Animated rounded progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 12,
                child: LayoutBuilder(builder: (context, constraints) {
                  return Stack(
                    children: [
                      // background track
                      Container(
                        width: constraints.maxWidth,
                        height: 12,
                        color: const Color(0xFFF1F1F1),
                      ),

                      // animated fill
                      AnimatedBuilder(
                        animation: _anim,
                        builder: (context, child) {
                          final width = constraints.maxWidth * _anim.value;
                          return Container(
                            width: width,
                            height: 12,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6C3DF4), Color(0xFF7C53FF)],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6C3DF4).withOpacity(0.25),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



