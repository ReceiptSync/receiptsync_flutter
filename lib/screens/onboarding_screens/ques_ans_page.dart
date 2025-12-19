import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:receipt_sync/utils/my_snackbars.dart';

import '../../models/quetions_model.dart';
import '../../utils/assets.dart';
import '../../utils/constants.dart';
import 'setup_loading_screen.dart';

class QuesAnsPage extends StatefulWidget {
  const QuesAnsPage({Key? key}) : super(key: key);

  @override
  State<QuesAnsPage> createState() => _QuesAnsPageState();
}

// -----------------------
// Data model
// -----------------------
// class Question {
//   final String id;
//   final String title;
//   final QuestionType type;
//   final List<String> options;
//   final int? max;
//
//   Question({required this.id, required this.title, required this.type, required this.options, this.max});
// }
//
// enum QuestionType { single, multi }

final List<QuestionsModel> questionnaire = [
  QuestionsModel(
    id: 'q1',
    image: AppAssets.receiptQue1Img,
    alignCenter: true,
    title: "What's your gender?",
    type: QuestionType.single,
    textBig: true,
    options: ["🧑 Male", "👩 Female", " Non-binary"],
    optionsImages: [
      null,
      null,
      Image.asset(AppAssets.genderIc, height: Get.height * 0.037),
    ],
  ),
  QuestionsModel(
    id: 'q2',
    image: AppAssets.receiptQue2Img,
    alignCenter: true,
    textBig: true,
    title: "What's your age?",
    type: QuestionType.single,
    options: ["18-24", "25-34", "35-44", "45-54", "55+"],
  ),
  QuestionsModel(
    id: 'q3',
    title: "How many receipts do you deal with monthly?",
    type: QuestionType.single,
    options: ['📊  1-10 receipts', '📊  10-25 receipts', '📊  25-50 receipts', '📊📊  50-100 receipts', '📊📊📊  100+ receipts'],
    optionsImages: [
      Image.asset(AppAssets.receiptStackIc, height: Get.height * 0.065),
      Image.asset(AppAssets.receiptStack2Ic, height: Get.height * 0.065),
      Image.asset(AppAssets.receiptStack2Ic, height: Get.height * 0.065),
      Image.asset(AppAssets.receiptStack3Ic, height: Get.height * 0.065),
      Image.asset(AppAssets.receiptStack4Ic, height: Get.height * 0.065),
    ],
  ),
  QuestionsModel(
    id: 'q4',
    image: AppAssets.receiptQue4Img,
    title: "Where did you hear about us?",
    type: QuestionType.single,
    options: ['Friend or family', 'Tiktok', 'Instagram', 'Google/App Store', 'Reddit/Online Community', 'Youtube/Podcast', 'X/Twitter', 'Other'],
    optionsImages: [
      Icon(Icons.people, color: AppColors.primary, size: Get.height * 0.034),
      Image.asset(AppAssets.tikTokIc, color: AppColors.primary, height: Get.height * 0.032),
      Image.asset(AppAssets.instaIc, color: AppColors.primary, height: Get.height * 0.032),
      Image.asset(AppAssets.googleIc, color: AppColors.primary, height: Get.height * 0.032),
      Image.asset(AppAssets.redditIc, color: AppColors.primary, height: Get.height * 0.032),
      Image.asset(AppAssets.ytIc, color: AppColors.primary, height: Get.height * 0.027),
      Image.asset(AppAssets.xIc, color: AppColors.primary, height: Get.height * 0.027),
      Image.asset(AppAssets.otherIc, color: AppColors.primary, height: Get.height * 0.027),
    ],
  ),
  QuestionsModel(
    id: 'q5',
    image: AppAssets.receiptQue5Img,
    title: "What have you tried before?",
    type: QuestionType.multi,
    options: [
      'Taking Photos(Never organized them)',
      'Keeping physical files (too messy)',
      'Manual spreadsheets (too time-consuming)',
      "Other apps (didn't stick with them)",
      'Nothing (too overwhelmed to start)',
      'Hired someone (too expensive)',
    ],
  ),
  QuestionsModel(
    id: 'q6',
    image: AppAssets.receiptQue6Img,
    title: "What's your dream outcome?",
    type: QuestionType.multi,
    options: ['Save money on taxes', 'Organize my finances', 'Automate expense tracking', 'Simplify business reporting', 'Never lose a receipt', 'Achieve financial clarity'],
  ),
  QuestionsModel(
    id: 'q7',
    image: AppAssets.receiptQue7Img,
    title: "What's your biggest struggle with receipts right now?",
    type: QuestionType.multi,
    options: [
      "I lose them constantly",
      "They pile up and overwhelm me",
      "I waste hours organizing them",
      "I miss tax deductions every year",
      "I can't find them when I need them",
      "I procrastinate on tracking expenses",
    ],
  ),
  QuestionsModel(
    id: 'q8',
    image: AppAssets.receiptQue8Img,
    title: "How does this make you feel?",
    type: QuestionType.multi,
    options: ["😟 Stressed and anxious", "😩 Guilty and behind", "👎 Frustrated and overwhelmed", "💰 Worried about money", "😳 Embarrassed by my disorganization", "🧁 Afraid of missing deductions"],
  ),
  QuestionsModel(
    id: 'q9',
    image: AppAssets.receiptQue9Img,
    title: "What have you lost because of this?",
    type: QuestionType.multi,
    options: [
      "💸 Money (missed deductions/reimbursements)",
      "⏰ Time (hours of manual work)",
      "🙏 Peace of mind (constant stress)",
      "📈 Business opportunities (poor tracking)",
      "😴 Sleep (tax season panic)",
      "✍ Confidence (feeling disorganized)",
    ],
  ),
  QuestionsModel(
    id: 'q10',
    image: AppAssets.receiptQue10Img,
    title: "What would make receipt tracking actually work for you?",
    type: QuestionType.multi,
    max: 3,
    options: [
      "Takes 3 seconds per receipt",
      "Automatically organizes everything",
      "Syncs to my existing tools",
      "Works on my phone",
      "Tax-ready reports instantly",
      "Never lose a receipt again",
      "No manual data entry",
    ],
  ),
  QuestionsModel(id: 'q11', image: AppAssets.thankYouImg, title: "Thank you for trusting us", type: QuestionType.single, max: 1, options: []),
  // Question(
  //   id: 'q1',
  //   title: 'What brings you here today?',
  //   type: QuestionType.multi,
  //   options: ['📊 Personal expense tracking', '💼 Freelance/self-employed taxes', '🏢 Small business bookkeeping', '💰 Reimbursement tracking', '🚀 Side hustle expenses', '👀 Just curious/exploring'],
  // ),
  // Question(
  //   id: 'q2',
  //   title: 'How do you currently track receipts?',
  //   type: QuestionType.single,
  //   options: ['📚 I don’t (they pile up)', '⌨️ Manually type into spreadsheets', '📸 Take photos and organize later', '📱 Use another app (not satisfied)', '📄 Paper filing system'],
  // ),
  // Question(
  //   id: 'q3',
  //   title: 'On average, how much time do you spend on receipt management per month?',
  //   type: QuestionType.single,
  //   options: ['⏱️ Less than 1 hour', '🧾 1–3 hours', '⏳ 3–5 hours', '⌛ 5–10 hours', '🆘 10+ hours (help me!)'],
  // ),
  // Question(
  //   id: 'q5',
  //   title: 'What matters most to you?\n(Pick up to 3)',
  //   type: QuestionType.multi,
  //   max: 3,
  //   options: [
  //     '⚡ Speed (3 seconds per receipt)',
  //     '🤖 Accuracy (AI extraction)',
  //     '📝 Google Sheets integration',
  //     '🏷️ Automatic categorization',
  //     '💼 Tax-ready organization',
  //     '📱 Mobile accessibility',
  //     '🔍 Receipt search/archive',
  //   ],
  // ),
];

class _QuesAnsPageState extends State<QuesAnsPage> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  int _currentIndex = 0;
  int page = 0;
  final Map<String, dynamic> answers = {}; // single: String, multi: List<String>

  QuestionsModel get current => questionnaire[_currentIndex];

  void toggleOption(String option) {
    print(_currentIndex);
    setState(() {
      if (current.type == QuestionType.single) {
        answers[current.id] = [option] as List<String>;
      } else {
        final list = (answers[current.id] as List<String>?) ?? [];
        if (list.contains(option)) {
          list.remove(option);
          answers[current.id] = List<String>.from(list);
        } else {
          // answers[current.id] = List<String>.from(list);
          if (current.max != null && list.length >= current.max!) {
            // max reached - ignore additional selections
            // Optionally show a brief toast/snackbar
            MySnackBar.warningSnackBar(title: "", message: 'You can pick up to ${current.max} options.');
            // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('You can pick up to ${current.max} options.'), duration: Duration(milliseconds: 900)));
            return;
          }
          list.add(option);
          // answers[current.id] = List<String>.from([...list, option]);
          answers[current.id] = List<String>.from(list);
        }
      }
    });
    print(answers[current.id]);
  }

  bool isSelected(String option) {
    // if (current.type == QuestionType.single) {
    //   return answers[current.id] == [option];
    // } else {
    final list = (answers[current.id] as List<String>?) ?? [];
    return list.contains(option);
    // }
  }

  Future<void> _handleSkip() async {
    List<Map<String, dynamic>> dataList = answers.entries.map((entry) {
      final questionId = entry.key;
      final selectedOptions = entry.value;

      // We need to look up the question Title using the ID stored in answers
      // (Assuming 'questionnaire' is your list of QuestionsModel)
      final questionModel = questionnaire.firstWhere(
        (q) => q.id == questionId,
        // Fallback in case ID isn't found (safety check)
        orElse: () => QuestionsModel(id: '0', title: 'Unknown', type: QuestionType.single, options: []),
      );

      return {
        "question": questionModel.title, // Using title as per your JSON example
        "answers": selectedOptions,
      };
    }).toList();

    final box = GetStorage();
    await box.write(AppConstants.quesAns, dataList);
    box.write(AppConstants.onBoarding, true);

    print("Saved ${dataList.length} answers to storage.");

    // MySharedPref.saveBooleanValue(AppConstants.onBoarding, true);
    Get.offAll(() => SetupLoadingScreen());
  }

  void _handleContinue() async {
    if (_currentIndex == questionnaire.length - 1) {
      await _handleSkip();
      return;
    }
    final list = (answers[current.id] as List<String>?) ?? [];
    if (list.isEmpty) {
      MySnackBar.warningSnackBar(title: "", message: current.type == QuestionType.single ? 'Please select an option to continue.' : 'Please select at least one option to continue.');
      return;
    }
    if (_currentIndex < questionnaire.length - 1) {
      _carouselController.nextPage();
    } else {
      await _handleSkip();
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

  List<Map<String, dynamic>> buildAnsPayload(int userId, Map<String, dynamic> answers) {
    List<Map<String, dynamic>> dataList = [];

    for (var q in questionnaire) {
      final ans = answers[q.id];

      if (ans == null) continue; // skip unanswered
      List<String> formattedAnswers = List<String>.from(ans);
      dataList.add({"question": q.title, "answers": formattedAnswers});
    }

    return dataList;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 28),
            // Dots indicator
            SizedBox(
              width: Get.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  questionnaire.length,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _Dot(passed: index < _currentIndex, active: index == _currentIndex),
                  ),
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
                  height: Get.height * 0.8,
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

                  if (index == questionnaire.length - 1) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 6),
                        if (current.image != null) Image.asset(current.image.toString(), width: Get.width * 0.4, fit: BoxFit.contain),
                        SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            current.title.toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: (index != questionnaire.length - 1) ? Get.height * 0.027 : Get.height * 0.024, fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (current.max != null) SizedBox(height: 8),
                        if (current.max != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Now let's personalize ReceiptSync for you...",
                              style: TextStyle(fontSize: Get.height * 0.016, color: Colors.grey, fontWeight: FontWeight.w500),
                            ),
                          ),
                      ],
                    );
                  }

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 6),
                      if (current.image != null) Image.asset(current.image.toString(), width: Get.width * 0.36, fit: BoxFit.contain),
                      SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          current.title.toString(),
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: (index != questionnaire.length - 2) ? Get.height * 0.036 : Get.height * 0.024, fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (current.max != null) SizedBox(height: 8),
                      if (current.max != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "Pick your top ${current.max}",
                            style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
                          ),
                        ),
                      SizedBox(height: Get.height * 0.039),
                      if (index == 3 || index == 7)
                        Expanded(
                          child: GridView.builder(
                            itemCount: current.options.length,
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: (index == 7) ? 21 / 9 : 24 / 9, mainAxisSpacing: 10, crossAxisSpacing: 10),
                            itemBuilder: (context, idx) {
                              final opt = current.options[idx];
                              final optImg = current.optionsImages?[idx];
                              final selected = isSelected(opt);

                              return GestureDetector(
                                onTap: () => toggleOption(opt),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: selected ? Colors.deepPurple.shade50 : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: selected ? Colors.deepPurple : Colors.grey.shade300, width: selected ? 1 : 1.0),
                                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 6),
                                  child: Row(
                                    mainAxisAlignment: current.alignCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
                                    children: [
                                      if (current.showCheck ?? (current.type != QuestionType.single))
                                        Icon(
                                          current.type == QuestionType.single ? (selected ? Icons.check_circle : Icons.radio_button_off) : (selected ? Icons.check_box : Icons.check_box_outline_blank),
                                          color: selected ? Colors.deepPurple : Colors.grey,
                                        ),
                                      if (optImg != null) Padding(padding: const EdgeInsets.only(left: 6.0), child: optImg),
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 12.0),
                                          child: Text(
                                            opt,
                                            textAlign: current.alignCenter ? TextAlign.center : TextAlign.start,
                                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: current.textBig ? Get.height * 0.021 : Get.height * 0.018),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      else
                        Expanded(
                          child: ListView.separated(
                            itemCount: current.options.length,
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            separatorBuilder: (_, __) => SizedBox(height: 12),
                            itemBuilder: (context, idx) {
                              final opt = current.options[idx];
                              final optImg = current.optionsImages?[idx];
                              final selected = isSelected(opt);

                              var _start;
                              var _end;

                              if (index == 2) {
                                final regExp = RegExp(r'(\d+\s*-\s*\d+|\d+\+)');
                                final match = regExp.firstMatch(opt);

                                if (match == null) {
                                  return Text(opt);
                                }

                                _start = match.start;
                                _end = match.end;
                              }

                              return GestureDetector(
                                onTap: () => toggleOption(opt),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: selected ? Colors.deepPurple.shade50 : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: selected ? Colors.deepPurple : Colors.grey.shade300, width: selected ? 1 : 1.0),
                                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: index < 2
                                        ? 14
                                        : (current.type == QuestionType.multi)
                                        ? 10
                                        : 6,
                                    horizontal: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: current.alignCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
                                    children: [
                                      if (current.showCheck ?? (current.type != QuestionType.single))
                                        Icon(
                                          current.type == QuestionType.single ? (selected ? Icons.check_circle : Icons.radio_button_off) : (selected ? Icons.check_box : Icons.check_box_outline_blank),
                                          color: selected ? Colors.deepPurple : Colors.grey,
                                        ),
                                      SizedBox(width: 12),
                                      if (optImg != null) optImg,
                                      if (optImg != null) SizedBox(width: 12),
                                      index == 2
                                          ? RichText(
                                              text: TextSpan(
                                                style: TextStyle(color: Colors.black, fontSize: Get.height * 0.019),
                                                children: [
                                                  TextSpan(text: opt.substring(0, _start)),
                                                  TextSpan(
                                                    text: opt.substring(_start, _end),
                                                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple.shade700),
                                                  ),
                                                  TextSpan(text: opt.substring(_end)),
                                                ],
                                              ),
                                            )
                                          : Flexible(
                                              child: Text(
                                                opt,
                                                textAlign: current.alignCenter ? TextAlign.center : TextAlign.start,
                                                style: TextStyle(fontWeight: FontWeight.w500, fontSize: current.textBig ? Get.height * 0.022 : Get.height * 0.019),
                                              ),
                                            ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      SizedBox(height: 24),
                    ],
                  );
                },
              ),
            ),

            // const SizedBox(height: 24),

            // Continue button
            if (_currentIndex == questionnaire.length - 1)
              Container(
                margin: EdgeInsets.only(left: 15, right: 15, bottom: 8),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.lock, color: AppColors.primary),
                    Expanded(
                      child: Text("Your privacy and security matter to us. We promise to always keep your personal information private and secure.", style: TextStyle(fontSize: Get.height * 0.0125)),
                    ),
                  ],
                ),
              ),
            Container(
              width: double.infinity,
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: ElevatedButton(
                onPressed: _handleContinue,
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
  final bool passed;

  const _Dot({Key? key, required this.active, required this.passed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: passed
          ? 20
          : active
          ? 50
          : 18,
      height: 5,
      decoration: BoxDecoration(
        // shape: BoxShape.circle,
        borderRadius: BorderRadius.circular(20),
        color: (active || passed) ? const Color(0xFF6C3DF4) : const Color(0xFFD0D0D0),
      ),
    );
  }
}
