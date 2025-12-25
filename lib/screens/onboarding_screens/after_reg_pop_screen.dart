// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../controllers/login_controller.dart';
// import '../../utils/assets.dart';
//
// class SocialProofScreen extends StatefulWidget {
//   const SocialProofScreen({super.key});
//
//   @override
//   State<SocialProofScreen> createState() => _SocialProofScreenState();
// }
//
// class _SocialProofScreenState extends State<SocialProofScreen> {
//   LoginController _loginController = Get.put(LoginController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             SizedBox(height: Get.height * 0.11),
//             /// Title
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 24),
//               child: Text(
//                 'ReceiptSync was made\nfor people like you',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, height: 1.2),
//               ),
//             ),
//
//             const SizedBox(height: 28),
//
//             /// Rating card
//             const _RatingCard(),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text('😊 🤓 ❤️ ', style: TextStyle(fontSize: 16)),
//                 Text('+10,000 people', style: TextStyle(fontSize: 13, color: Colors.black54)),
//               ],
//             ),
//
//             // Row(
//             //   children: [
//             //     Text()
//             //     Text('10,000+ App Ratings', style: TextStyle(fontSize: 13, color: Colors.black54)),
//             //   ],
//             // ),
//
//             // const SizedBox(height: 24),
//             //
//             // /// Join users
//             // const Text('Join 10,000+ users', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//             //
//             // const SizedBox(height: 16),
//
//             /// Avatars
//             // Center(
//             //   child: const OverlappingRow(
//             //     items: [
//             //       _Avatar(left: -40, image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869141.jpg'),
//             //       _Avatar(
//             //         left: -15,
//             //         image:
//             //             'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
//             //       ),
//             //       _Avatar(left: 10, image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869145.jpg'),
//             //     ],
//             //   ),
//             // ),
//             const SizedBox(height: 24),
//
//             /// Testimonial
//             // const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: _TestimonialCard()),
//
//
//           Column(
//             children: const [
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 child: _TestimonialCard(
//                   name: '',
//                   review:
//                   'Finally something personal! I really appreciated how easy it was to track my receipts. '
//                       'I didn\'t want complicated accounting software, just wanted to monitor my expenses. '
//                       'The Google Sheets sync is perfect and I was able to stay organized. '
//                       'When I was preparing for tax season I had everything ready!\n'
//                       'Thank you guys so much',
//                 ),
//               ),
//               SizedBox(height: 16),
//               _TestimonialCard(
//                 name: 'Chris Taylor',
//                 review:
//                 'Highly recommend\n'
//                     'This app helped me organize my business expenses for good. '
//                     'The features are easy to use, and the receipt scanning is fantastic. '
//                     'It\'s been a game changer for my finances.',
//               ),
//             ],
//           ),
//
//           // Column(
//           //   children: const [
//           //     TestimonialCard(
//           //       name: 'Sarah Johnson',
//           //       review: 'Saved me \$2,000 in tax deductions!\nThis app is a game-changer.',
//           //     ),
//           //     SizedBox(height: 16),
//           //     TestimonialCard(
//           //       name: 'Mark Lee',
//           //       review: 'Very easy to use and super helpful!',
//           //     ),
//           //   ],
//           // ),
//
//
//           const Spacer(),
//
//             /// Continue button
//             Padding(
//               padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 54,
//                 child: DecoratedBox(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(28),
//                     gradient: const LinearGradient(colors: [Color(0xFF7C6AED), Color(0xFF6A5AE0)]),
//                   ),
//                   child: ElevatedButton(
//                     onPressed: () async {
//                       await _loginController.submitQuesAns(context: context);
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.transparent,
//                       shadowColor: Colors.transparent,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
//                     ),
//                     child: const Text(
//                       'Continue',
//                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _RatingCard extends StatelessWidget {
//   const _RatingCard();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//       // decoration: BoxDecoration(
//       //   color: Colors.white,
//       //   borderRadius: BorderRadius.circular(16),
//       //   boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 8))],
//       // ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Image.asset(AppAssets.ratingsLeafLeftIc, height: 70),
//
//           // const SizedBox(width: 12),
//           _StarRow(),
//
//           // Column(
//           //   children: [
//           //     Row(
//           //       children: const [
//           //         // Text(
//           //         //   '4.8',
//           //         //   style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF6A5AE0)),
//           //         // ),
//           //         // SizedBox(width: 6),
//           //
//           //       ],
//           //     ),
//           //     // const SizedBox(height: 4),
//           //     // const Text('10,000+ App Ratings', style: TextStyle(fontSize: 13, color: Colors.black54)),
//           //   ],
//           // ),
//
//           // const SizedBox(width: 12),
//           Image.asset(AppAssets.ratingsLeafRightIc, height: 70),
//         ],
//       ),
//     );
//   }
// }
//
// class _StarRow extends StatelessWidget {
//   const _StarRow();
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(children: List.generate(5, (_) => const Icon(Icons.star, size: 25, color: Color(0xFFFFC107))));
//   }
// }
//
// class _AvatarRow extends StatelessWidget {
//   const _AvatarRow();
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 40,
//       width: Get.width,
//       child: Center(
//         child: Stack(
//           alignment: Alignment.center,
//           children: const [
//             _Avatar(
//               left: -40,
//               image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
//             ),
//             _Avatar(
//               left: -15,
//               image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
//             ),
//             _Avatar(
//               left: 10,
//               image: 'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class OverlappingRow extends StatelessWidget {
//   final List<Widget> items;
//   final double overlap; // how much they overlap
//
//   const OverlappingRow({super.key, required this.items, this.overlap = 27});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 50, // height of items
//       width: 50 + (items.length - 1) * overlap,
//       child: Stack(
//         children: List.generate(items.length, (index) {
//           return Positioned(left: index * overlap, child: items[index]);
//         }),
//       ),
//     );
//   }
// }
//
// class _Avatar extends StatelessWidget {
//   final double left;
//   final String image;
//
//   const _Avatar({required this.left, required this.image});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         border: Border.all(
//           color: Colors.white, // border color
//           width: 2,
//         ),
//       ),
//       child: CircleAvatar(radius: 20, backgroundImage: NetworkImage(image), backgroundColor: Colors.blue),
//     );
//   }
// }
//
// // class TestimonialCard extends StatelessWidget {
// //   final String name;
// //   final String review;
// //
// //   const TestimonialCard({
// //     super.key,
// //     required this.name,
// //     required this.review,
// //   });
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.08),
// //             blurRadius: 16,
// //             offset: const Offset(0, 8),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           /// ⭐ Stars first
// //           const StarRow(),
// //
// //           const SizedBox(height: 8),
// //
// //           /// 👤 Name
// //           Text(
// //             name,
// //             style: const TextStyle(
// //               fontSize: 15,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //
// //           const SizedBox(height: 6),
// //
// //           /// 💬 Review
// //           Text(
// //             review,
// //             style: const TextStyle(
// //               fontSize: 14,
// //               height: 1.35,
// //               color: Colors.black87,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// // class StarRow extends StatelessWidget {
// //   const StarRow({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       children: List.generate(
// //         5,
// //             (index) => const Icon(
// //           Icons.star,
// //           size: 16,
// //           color: Colors.amber,
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
//
// class _TestimonialCard extends StatelessWidget {
//   final String name;
//   final String review;
//
//   const _TestimonialCard({
//     super.key,
//     required this.name,
//     required this.review,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Optional: CircleAvatar here
//           // const CircleAvatar(
//           //   radius: 20,
//           //   backgroundImage: NetworkImage('https://...'),
//           // ),
//           // const SizedBox(width: 12),
//
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const _StarRow(), // Always 5 stars
//
//                 const SizedBox(height: 6),
//
//                 // Name
//                 Text(
//                   name,
//                   style: const TextStyle(
//                       fontSize: 15, fontWeight: FontWeight.w600),
//                 ),
//
//                 const SizedBox(height: 6),
//
//                 // Review text
//                 Text(
//                   review,
//                   style: const TextStyle(
//                       fontSize: 14, height: 1.35, color: Colors.black87),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // Star row widget
// class StarRow extends StatelessWidget {
//   const StarRow({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: List.generate(
//         5,
//             (index) => const Icon(
//           Icons.star,
//           size: 16,
//           color: Colors.amber,
//         ),
//       ),
//     );
//   }
// }
//
//
// // class _TestimonialCard extends StatelessWidget {
// //   const _TestimonialCard();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 8))],
// //       ),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // const CircleAvatar(
// //           //   radius: 20,
// //           //   backgroundImage: NetworkImage(
// //           //     'https://img.freepik.com/free-psd/3d-rendering-hair-style-avatar-design_23-2151869153.jpg?semt=ais_hybrid&w=740&q=80',
// //           //   ),
// //           // ),
// //           // const SizedBox(width: 12),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: const [
// //                 _StarRow(),
// //                 Text('Sarah Johnson', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
// //                 SizedBox(height: 4),
// //                 // _StarRow(),
// //                 SizedBox(height: 6),
// //                 Text(
// //                   'Saved me \$2,000 in tax deductions!\nThis app is a game-changer.',
// //                   style: TextStyle(fontSize: 14, height: 1.35, color: Colors.black87),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// working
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: Get.height * 0.10),

              const SizedBox(height: 18),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'ReceiptSync was designed\nfor people like you',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, height: 1.2),
                ),
              ),
              const SizedBox(height: 7),

              /// Subtitle
              const Text(
                'Give us a rating!',
                style: TextStyle(fontSize: 17, color: Colors.black54, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 5),

              /// Rating card
              const _RatingCard(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('😁 😎 😍', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 7),
                  Text('+10,000 people', style: TextStyle(fontSize: 13, color: Colors.black54)),
                ],
              ),

              //
              const SizedBox(height: 24),

              // Testimonials
              Column(
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: _TestimonialCard(
                      review:
                          'Finally something personal! I really appreciated how easy it was to track my receipts. '
                          'I didn\'t want complicated accounting software, just wanted to monitor my expenses. '
                          'The Google Sheets sync is perfect and I was able to stay organized. '
                          'When I was preparing for tax season I had everything ready!\n'
                          'Thank you guys so much',
                    ),
                  ),
                  SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: _TestimonialCard(
                      name: 'Highly recommend',
                      review:
                          'This app helped me organize my business expenses for good. '
                          'The features are easy to use, and the receipt scanning is fantastic. '
                          'It\'s been a game changer for my finances.',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Next',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                  SizedBox(width: 8), // space between text and icon
                  Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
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

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Image.asset(AppAssets.ratingsLeafLeftIc, height: 70), _StarRow(), Image.asset(AppAssets.ratingsLeafRightIc, height: 70)],
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow();
  @override
  Widget build(BuildContext context) {
    return Row(children: List.generate(5, (_) => const Icon(Icons.star, size: 35, color: Color(0xFFFFC107))));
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
  final String? name; // optional
  final String review;

  const _TestimonialCard({super.key, this.name, required this.review});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.all(screenHeight * 0.02),
      constraints: BoxConstraints(minHeight: screenHeight * 0.15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.20), blurRadius: 18, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StarRow(),
          SizedBox(height: screenHeight * 0.01),
          if (name != null && name!.isNotEmpty)
            Text(
              name!,
              style: TextStyle(fontSize: screenHeight * 0.02, fontWeight: FontWeight.w600),
            ),
          if (name != null && name!.isNotEmpty) SizedBox(height: screenHeight * 0.01),
          Text(
            review,
            style: TextStyle(fontSize: screenHeight * 0.017, height: 1.35, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class StarRow extends StatelessWidget {
  const StarRow({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Row(
      children: List.generate(
        5,
        (index) => Icon(
          Icons.star,
          size: screenHeight * 0.025, // responsive size
          color: Colors.amber,
        ),
      ),
    );
  }
}
