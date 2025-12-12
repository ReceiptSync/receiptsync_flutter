import 'package:flutter/material.dart' hide CarouselController;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/screens/onboarding_screens/what_will_do_page.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';
import 'package:receipt_sync/utils/shared_prefs.dart';

import '../../utils/assets.dart';
import '../../utils/constants.dart';
import '../bottomNavBar/bottom_nav_screen.dart';

class QuesAnsPage extends StatefulWidget {
  const QuesAnsPage({Key? key}) : super(key: key);

  @override
  State<QuesAnsPage> createState() => _QuesAnsPageState();
}

// -----------------------
// Data model
// -----------------------
class Question {
  final String id;
  final String title;
  final QuestionType type;
  final List<String> options;
  final int? max;

  Question({required this.id, required this.title, required this.type, required this.options, this.max});
}

enum QuestionType { single, multi }

final List<Question> questionnaire = [
  Question(
    id: 'q1',
    title: 'What brings you here today?',
    type: QuestionType.multi,
    options: [
      '📊 Personal expense tracking',
      '💼 Freelance/self-employed taxes',
      '🏢 Small business bookkeeping',
      '💰 Reimbursement tracking',
      '🚀 Side hustle expenses',
      '👀 Just curious/exploring',
    ],
  ),
  Question(
    id: 'q2',
    title: 'How do you currently track receipts?',
    type: QuestionType.single,
    options: [
      '📚 I don’t (they pile up)',
      '⌨️ Manually type into spreadsheets',
      '📸 Take photos and organize later',
      '📱 Use another app (not satisfied)',
      '📄 Paper filing system',
    ],
  ),
  Question(
    id: 'q3',
    title: 'On average, how much time do you spend on receipt management per month?',
    type: QuestionType.single,
    options: ['⏱️ Less than 1 hour', '🧾 1–3 hours', '⏳ 3–5 hours', '⌛ 5–10 hours', '🆘 10+ hours (help me!)'],
  ),
  Question(
    id: 'q4',
    title: 'How many receipts do you deal with monthly?',
    type: QuestionType.single,
    options: ['📊 1-10 receipts', '📊 10-25 receipts', '📊 25-50 receipts', '📊📊 50-100 receipts', '📊📊📊 100+ receipts'],
  ),
  Question(
    id: 'q5',
    title: 'What matters most to you?\n(Pick up to 3)',
    type: QuestionType.multi,
    max: 3,
    options: [
      '⚡ Speed (3 seconds per receipt)',
      '🤖 Accuracy (AI extraction)',
      '📝 Google Sheets integration',
      '🏷️ Automatic categorization',
      '💼 Tax-ready organization',
      '📱 Mobile accessibility',
      '🔍 Receipt search/archive',
    ],
  ),
];

class _QuesAnsPageState extends State<QuesAnsPage> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentIndex = 0;
  int page = 0;
  final Map<String, dynamic> answers = {}; // single: String, multi: List<String>

  Question get current => questionnaire[_currentIndex];

  void toggleOption(String option) {
    setState(() {
      if (current.type == QuestionType.single) {
        answers[current.id] = [option] as List<String>;
      } else {
        final list = (answers[current.id] as List<String>?) ?? [];
        if (list.contains(option)) {
          list.remove(option);
          answers[current.id] = List<String>.from(list);
        } else {
          if (current.max != null && list.length >= current.max!) {
            // max reached - ignore additional selections
            // Optionally show a brief toast/snackbar
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('You can pick up to ${current.max} options.'), duration: Duration(milliseconds: 900)));
            return;
          }
          answers[current.id] = List<String>.from([...list, option]);
        }
      }
    });
  }

  bool isSelected(String option) {
    // if (current.type == QuestionType.single) {
    //   return answers[current.id] == [option];
    // } else {
    final list = (answers[current.id] as List<String>?) ?? [];
    return list.contains(option);
    // }
  }

  void _handleSkip() {
    final box = GetStorage();
    box.write(AppConstants.onBoarding, true);

    // MySharedPref.saveBooleanValue(AppConstants.onBoarding, true);
    Get.offAll(() => WhatWillDoPage());
  }

  void _handleContinue() {
    final list = (answers[current.id] as List<String>?) ?? [];
    if (list.isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: 'Please select at least one option to continue.');
      return;
    }
    if (_currentIndex < questionnaire.length - 1) {
      _carouselController.nextPage();
    } else {
      _handleSkip();
    }
  }

  void next() {
    if (page < questionnaire.length - 1) {
      setState(() => page += 1);
    } else {
      // finish
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Final Answers'),
          content: SingleChildScrollView(child: Text(answers.entries.map((e) => '${e.key}: ${e.value}').join('\n\n'))),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
        ),
      );
    }
  }

  void back() {
    if (page > 0) setState(() => page -= 1);
  }


 List< Map<String, dynamic>> buildAnsPayload(int userId, Map<String, dynamic> answers) {
    List<Map<String, dynamic>> dataList = [];

    for (var q in questionnaire) {
      final ans = answers[q.id];

      if (ans == null) continue; // skip unanswered
      List<String> formattedAnswers = List<String>.from(ans);
      dataList.add({
        "question": q.title,
        "answers": formattedAnswers,
      });
    }

    return dataList;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark),
    );
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   children: [
            //     TextButton(
            //       onPressed: _handleSkip,
            //       child: const Text(
            //         'Skip',
            //         style: TextStyle(fontSize: 16, color: Color(0xFF6C3DF4), fontWeight: FontWeight.w500),
            //       ),
            //     ),
            //   ],
            // ),

            const SizedBox(height: 28),
            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                questionnaire.length,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _Dot(active: index <= _currentIndex),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text('${_currentIndex + 1} of ${questionnaire.length}', style: TextStyle(color: Colors.grey)),
            // Carousel
            Expanded(
              child: CarouselSlider.builder(
                options: CarouselOptions(
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                  pageSnapping: false,
                  scrollPhysics: NeverScrollableScrollPhysics(),
                  enlargeCenterPage: false,
                  height: Get.height * 0.7,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
                carouselController: _carouselController,
                itemCount: questionnaire.length,
                itemBuilder: (context, index, realIndex) {
                  final current = questionnaire[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 12),                        Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(current.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ),
                      SizedBox(height: 12),
                      if(index != questionnaire.length-1)
                      Expanded(
                        child: ListView.separated(
                          itemCount: current.options.length,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          separatorBuilder: (_, __) => SizedBox(height: 10),
                          itemBuilder: (context, idx) {
                            final opt = current.options[idx];
                            final selected = isSelected(opt);

                            return GestureDetector(
                              onTap: () => toggleOption(opt),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: selected ? Colors.deepPurple.shade50 : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: selected ? Colors.deepPurple : Colors.grey.shade300,
                                    width: selected ? 1 : 1.0,
                                  ),
                                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                                child: Row(
                                  children: [
                                    Icon(
                                      current.type == QuestionType.single
                                          ? (selected ? Icons.check_circle : Icons.radio_button_off)
                                          : (selected ? Icons.check_box : Icons.check_box_outline_blank),
                                      color: selected ? Colors.deepPurple : Colors.grey,
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(child: Text(opt,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )else

                      Expanded(child: GridView.builder(
                          itemCount: current.options.length,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 16/9,mainAxisSpacing: 10,crossAxisSpacing: 10), itemBuilder: (context, index){
                        final opt = current.options[index];
                        final selected = isSelected(opt);

                        return GestureDetector(
                          onTap: () => toggleOption(opt),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selected ? Colors.deepPurple.shade50 : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selected ? Colors.deepPurple : Colors.grey.shade300,
                                width: selected ? 1 : 1.0,
                              ),
                              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Expanded(child: Text(opt,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),)),
                                SizedBox(width: 12),
                                Icon(
                                  // current.type == QuestionType.single
                                  //     ?
                                  (selected ? Icons.check_circle : Icons.radio_button_off),
                                      // : (selected ? Icons.check_box : Icons.check_box_outline_blank),
                                  color: selected ? Colors.deepPurple : Colors.grey,
                                ),

                              ],
                            ),
                          ),
                        );
                      }))
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Continue button
            Container(
              width: double.infinity,
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: ElevatedButton(
                onPressed: () => _handleContinue(),
                child: Text(
                  _currentIndex == questionnaire.length - 1 ? 'Continue' : 'Next',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

//
// class _OnboardingSlide extends StatelessWidget {
//   final Question current;
//
//   const _OnboardingSlide({Key? key, required this.current}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 6,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               current.title,
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 12),
//             Expanded(
//               child: ListView.separated(
//                 itemCount: current.options.length,
//                 separatorBuilder: (_, __) => SizedBox(height: 10),
//                 itemBuilder: (context, idx) {
//                   final opt = current.options[idx];
//                   final selected = isSelected(opt);
//
//
//                   return GestureDetector(
//                     onTap: () => toggleOption(opt),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: selected ? Colors.deepPurple.shade50 : Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: selected ? Colors.deepPurple : Colors.grey.shade300,
//                           width: selected ? 1.6 : 1.0,
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 4,
//                             offset: Offset(0, 2),
//                           )
//                         ],
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
//                       child: Row(
//                         children: [
//                           Icon(
//                             current.type == QuestionType.single
//                                 ? (selected ? Icons.radio_button_checked : Icons.radio_button_off)
//                                 : (selected ? Icons.check_box : Icons.check_box_outline_blank),
//                             color: selected ? Colors.deepPurple : Colors.grey,
//                           ),
//                           SizedBox(width: 12),
//                           Expanded(child: Text(opt)),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _Dot extends StatelessWidget {
  final bool active;

  const _Dot({Key? key, required this.active}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        // shape: BoxShape.circle,
        borderRadius: BorderRadius.circular(20),
        color: active ? const Color(0xFF6C3DF4) : const Color(0xFFD0D0D0),
      ),
    );
  }
}
