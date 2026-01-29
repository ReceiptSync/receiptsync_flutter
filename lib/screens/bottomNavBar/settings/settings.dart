import 'dart:convert';

import 'package:currency_picker/currency_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:receipt_sync/controllers/home_controller.dart';
import 'package:receipt_sync/screens/auth/connect_google_account_page.dart';
import 'package:receipt_sync/screens/auth/login_screen.dart';
import 'package:receipt_sync/screens/bottomNavBar/settings/help_center.dart';
import 'package:receipt_sync/screens/bottomNavBar/settings/subscriptions.dart';
import 'package:receipt_sync/utils/global.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/repsonse/login_responseModel.dart';
import '../../../network/api_constant.dart';
import '../../../utils/constants.dart';
import '../../../utils/screen_tracker.dart';
import '../../../utils/shared_prefs.dart';
import '../../onboarding_screens/subsciption_page.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  HomeController _homeController = Get.put(HomeController());
  bool notificationsOn = true;
  RxBool isLogin = true.obs;

  String selectedCurrency = "USD";
  var user = Rxn<UserModel>();
  CurrencyService _currencyService = CurrencyService();

  @override
  void initState() {
    ScreenTracker.start(Get.currentRoute);
    // TODO: implement initState
    getUserData();
    loadFromPrefs();
    super.initState();
  }

  Future<void> loadFromPrefs() async {
    final t = await MySharedPref.readStringValue(AppConstants.accessToken);
    final u = await MySharedPref.readStringValue(AppConstants.userData);
    isLogin.value = t != null;
    if (u != null) {
      final jsonData = jsonDecode(u);
      user.value = UserModel.fromJson(jsonData);
      notificationsOn = user.value?.isNotification ?? true;
      var c = await MySharedPref.readStringValue(AppConstants.currencyCode);
      selectedCurrency = c ?? "USD";
    }
  }

  getUserData() async {
    await _homeController.getProfileData();
    user.value = _homeController.userData.value;
    selectedCurrency = user.value?.currency ?? "USD";
    notificationsOn = user.value?.isNotification ?? true;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    ScreenTracker.stop(Get.currentRoute);
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF6F4FA);
    final purple = Colors.black87;
    final cardRadius = 14.0;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Settings',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                  ],
                ),
                if (!isLogin.value)
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 100),
                      // width: double.infinity,
                      child: Column(
                        children: [
                          Text("Please log in to access your account and enjoy features of the app.", textAlign: TextAlign.center, style: TextStyle()),
                          SizedBox(height: 15),
                          ElevatedButton(
                            onPressed: () {
                              Get.to(() => LoginScreen());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primary,
                              elevation: 2,
                              shadowColor: Colors.grey.shade100,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              side: const BorderSide(color: Color(0x00FF0000), width: 0),
                            ),
                            child: const Text(
                              'Login',
                              style: TextStyle(fontSize: 16, fontFamily: myFontFamily, fontWeight: FontWeight.w500, color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                    child: Row(
                      children: [
                        Text(
                          'Account',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  // Account card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(cardRadius),
                      boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 6))],
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.primary,
                            child: const Icon(Icons.person, color: Colors.white),
                          ),
                          title: Text(user.value?.fullName ?? "", style: TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                            (user.value != null && user.value!.email != null)
                                ? user.value!.email.toString().contains("privaterelay.appleid.com")
                                      ? "Apple User"
                                      : user.value!.email.toString()
                                : "",
                          ),
                        ),
                        const Divider(height: 0.5, thickness: 0.5),
                        ListTile(
                          onTap: () {
                            if (!user.value!.isGoogleConnected!) {
                              Get.to(() => ConnectGoogleAccountScreen(from: "reconnect"));
                            }
                          },
                          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                          title: const Text('Google Sheets'),
                          trailing: user.value == null
                              ? SizedBox()
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(user.value!.isGoogleConnected! ? 'Connected' : 'Not Connected', style: TextStyle(color: Colors.black87)),
                                    SizedBox(width: 5),
                                    Icon(
                                      user.value!.isGoogleConnected! ? Icons.check_circle : Icons.cancel,
                                      color: user.value!.isGoogleConnected! ? Colors.green : Colors.red,
                                      size: 22,
                                    ),
                                    SizedBox(width: 5),
                                    Icon(Icons.chevron_right, color: Colors.black38),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                    child: Row(
                      children: [
                        Text(
                          'Preferences',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  // Preferences card
                  _sectionCard(
                    children: [
                      _settingsTile(
                        label: 'Subscriptions',
                        onTap: () {
                          Get.to(() => SubsciptionPage(canPop: true));
                        },
                      ),
                      // _divider(),
                      // _settingsTile(
                      //   label: 'Default Category',
                      //   trailingText: 'Groceries',
                      //   onTap: () {
                      //     // choose default category
                      //   },
                      // ),
                      _divider(),
                      _settingsTile(
                        label: 'Currency',
                        trailingText: selectedCurrency,
                        onTap: () {
                          showCurrencyPicker(
                            context: context,
                            showFlag: true,
                            showCurrencyName: true,
                            showCurrencyCode: true,
                            onSelect: (Currency c) {
                              selectedCurrency = c.code;
                              currency = c.symbol;
                              MySharedPref.saveStringValue(AppConstants.currencySymbol, c.symbol);
                              MySharedPref.saveStringValue(AppConstants.currencyCode, c.code);
                              _homeController.saveCurrency(c.code);
                              setState(() {});

                              //if(kDebugMode)  print('Select currency: ${currency.name}');
                            },
                          );
                        },
                      ),
                      _divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        child: Row(
                          children: [
                            const Expanded(child: Text('Notifications', style: TextStyle(fontSize: 16))),
                            Switch(
                              value: notificationsOn,
                              activeTrackColor: AppColors.primary,
                              inactiveTrackColor: Colors.grey.shade300,
                              onChanged: (v) {
                                setState(() => notificationsOn = v);
                                _homeController.saveNotificationStatus(v);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // const SizedBox(height: 10),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5),
                  //   child: Row(
                  //     children: [
                  //       Text(
                  //         'Data',
                  //         style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // Data card
                  // _sectionCard(children: [
                  //   _settingsTile(label: 'Export All Data', onTap: () {}),
                  //   _divider(),
                  //   _settingsTile(label: 'Clear Cache', onTap: () {}),
                  // ]),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                    child: Row(
                      children: [
                        Text(
                          'Support',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  // Support card
                  _sectionCard(
                    children: [
                      _settingsTile(label: 'Help Center', onTap: () {
                        Get.to(()=> HelpCenterScreen());
                      }),
                      // _divider(),
                      // _settingsTile(label: 'Support', onTap: () {
                      //   launchUrl(Uri.parse("mailto:support@receiptsyncs.com"));
                      // }),
                      _divider(),
                      _settingsTile(
                        label: 'Privacy Policy',
                        onTap: () {
                          launchUrl(Uri.parse(urlPrivacy));
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Sign out button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _onSignOut,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        elevation: 2,
                        shadowColor: Colors.grey.shade100,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: const BorderSide(color: Color(0x00FF0000), width: 0),
                      ),
                      child: const Text(
                        'Sign Out',
                        style: TextStyle(fontSize: 16, fontFamily: myFontFamily, fontWeight: FontWeight.w600, color: AppColors.primary),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Sign out button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: _onDeleteAccount,
                        borderRadius: BorderRadius.circular(30),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 3),
                          child: const Text(
                            'Delete Account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: myFontFamily,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.red,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSignOut() {
    // show confirmation or perform sign out
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              MySharedPref.clearPreference();
              Navigator.pop(ctx);

              Get.offAll(() => LoginScreen());
            },
            child: const Text('Sign Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onDeleteAccount() {
    // show confirmation or perform sign out
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account permanently? This action cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              bool result = await _homeController.deleteAccount();
              if (result) {
                MySharedPref.clearPreference();
                Navigator.pop(ctx);
                Get.offAll(() => LoginScreen());
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  static Widget _divider() => const Divider(height: 0.5, thickness: 0.5, color: Color(0xFFDDDDDD));

  static Widget _settingsTile({required String label, String? trailingText, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(label, style: const TextStyle(fontSize: 16, color: Colors.black)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null) Text(trailingText, style: const TextStyle(fontSize: 16, color: Colors.black54)),
          const SizedBox(width: 5),
          const Icon(Icons.chevron_right, color: Colors.black38),
        ],
      ),
    );
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 6))],
      ),
      child: Column(children: children),
    );
  }
}
