import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/login_controller.dart';
import '../../utils/assets.dart';

class SocialProofScreen extends StatefulWidget {
  const SocialProofScreen({super.key});

  @override
  State<SocialProofScreen> createState() => _SocialProofScreenState();
}

class _SocialProofScreenState extends State<SocialProofScreen> {
  LoginController _loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: Get.height * 0.18),

            /// Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'ReceiptSync was made\nfor people like you',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, height: 1.2),
              ),
            ),

            const SizedBox(height: 28),

            /// Rating card
            const _RatingCard(),

            const SizedBox(height: 24),

            /// Join users
            const Text('Join 10,000+ users', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),

            const SizedBox(height: 16),

            /// Avatars
            Center(
              child: const OverlappingRow(
                items: [
                  _Avatar(left: -40, image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869141.jpg'),
                  _Avatar(
                    left: -15,
                    image:
                        'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
                  ),
                  _Avatar(left: 10, image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869145.jpg'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Testimonial
            const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: _TestimonialCard()),

            const Spacer(),

            /// Continue button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: const LinearGradient(colors: [Color(0xFF7C6AED), Color(0xFF6A5AE0)]),
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      await _loginController.submitQuesAns(context: context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingCard extends StatelessWidget {
  const _RatingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppAssets.ratingsLeafLeftIc, height: 70),

          const SizedBox(width: 12),

          Column(
            children: [
              Row(
                children: const [
                  Text(
                    '4.8',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF6A5AE0)),
                  ),
                  SizedBox(width: 6),
                  _StarRow(),
                ],
              ),
              const SizedBox(height: 4),
              const Text('10,000+ App Ratings', style: TextStyle(fontSize: 13, color: Colors.black54)),
            ],
          ),

          const SizedBox(width: 12),

          Image.asset(AppAssets.ratingsLeafRightIc, height: 70),
        ],
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow();

  @override
  Widget build(BuildContext context) {
    return Row(children: List.generate(5, (_) => const Icon(Icons.star, size: 16, color: Color(0xFFFFC107))));
  }
}

class _AvatarRow extends StatelessWidget {
  const _AvatarRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: Get.width,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: const [
            _Avatar(
              left: -40,
              image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
            ),
            _Avatar(
              left: -15,
              image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
            ),
            _Avatar(
              left: 10,
              image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
            ),
          ],
        ),
      ),
    );
  }
}

class OverlappingRow extends StatelessWidget {
  final List<Widget> items;
  final double overlap; // how much they overlap

  const OverlappingRow({super.key, required this.items, this.overlap = 27});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50, // height of items
      width: 50 + (items.length - 1) * overlap,
      child: Stack(
        children: List.generate(items.length, (index) {
          return Positioned(left: index * overlap, child: items[index]);
        }),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final double left;
  final String image;

  const _Avatar({required this.left, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white, // border color
          width: 2,
        ),
      ),
      child: CircleAvatar(radius: 20, backgroundImage: NetworkImage(image), backgroundColor: Colors.blue),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  const _TestimonialCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Sarah Johnson', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                _StarRow(),
                SizedBox(height: 6),
                Text(
                  'Saved me \$2,000 in tax deductions!\nThis app is a game-changer.',
                  style: TextStyle(fontSize: 14, height: 1.35, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
