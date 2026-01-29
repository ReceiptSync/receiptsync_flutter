import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:receipt_sync/firebase_options.dart';
import 'package:receipt_sync/screens/onboarding_screens/slash_screen.dart';
import 'package:receipt_sync/services/subsciption_service.dart';
import 'package:receipt_sync/utils/global.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SubscriptionService.instance.initialize();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String versionNumber = "1.0.0";
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => getAppVersion());
  }

  getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    versionNumber = packageInfo.version;
    // try {
    //   initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    // } catch (e) {
    //  if(kDebugMode)  print(e);
    // }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.dark));
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          GetMaterialApp(
            title: 'Receipt Sync',
            debugShowCheckedModeBanner: false,
            navigatorObservers: [
              FirebaseAnalyticsObserver(analytics: analytics),
            ],
            builder: (context, child) => SafeArea(
              top: false,
              child: GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                },
                child: child!,
              ),
            ),
            theme: ThemeData(
              primarySwatch: Colors.deepPurple,
              primaryColor: AppColors.primary,
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.light),
              useMaterial3: true,
              fontFamily: myFontFamily,
              datePickerTheme: DatePickerThemeData(backgroundColor: Colors.white, surfaceTintColor: Colors.white),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.black,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                titleSpacing: 0,
                systemOverlayStyle: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
              ),
              cardTheme: CardThemeData(
                elevation: 2,
                surfaceTintColor: Colors.white,
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  backgroundColor: AppColors.primary,
                  textStyle: TextStyle(color: Colors.white),
                ),
              ),
              dialogTheme: DialogThemeData(backgroundColor: Colors.white, surfaceTintColor: Colors.white),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              scaffoldBackgroundColor: AppColors.primaryBg,
            ),
            home: const SplashScreen(),
            // home: const OnboardingScreen(),
          ),
          // Positioned(
          //   top: MediaQuery.of(context).size.height * 0.09,
          //   right: 0,
          //   child: Container(
          //     decoration: BoxDecoration(borderRadius: BorderRadius.horizontal(left: Radius.circular(5)), color: AppColors.success.withValues(alpha: 0.6)),
          //     padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          //     child: Text("${versionNumber} ", style: TextStyle(fontSize: 13, fontFamily: myFontFamily, color: Colors.white, fontWeight: FontWeight.w600)),
          //   ),
          // ),
        ],
      ),
    );
  }
}
