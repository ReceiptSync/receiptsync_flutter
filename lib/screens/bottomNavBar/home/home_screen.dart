import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/screens/bottomNavBar/home/settings.dart';
import 'package:receipt_sync/utils/assets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (Rect bounds) {
                                return LinearGradient(
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                  colors: [Colors.orange, Colors.deepPurple],
                                ).createShader(Rect.fromLTWH(0, -2, bounds.width, bounds.height));
                              },
                              child: Icon(Icons.receipt_long, color: Colors.purple.shade700, size: 30),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "ReceiptSync",
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.purple.shade700),
                            ),
                          ],
                        ),
                        InkWell(
                            onTap: (){
                              Get.to(()=>SettingsScreen());
                            },
                            child: Icon(Icons.settings_outlined, size: 26, color: Colors.purple.shade700)),
                      ],
                    ),

                    const SizedBox(height: 28),

                    Center(child: Image.asset(AppAssets.receiptIc, height: 200)),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(child: _greenButton("Gallery", CupertinoIcons.photo_fill_on_rectangle_fill)),
                        const SizedBox(width: 12),
                        Expanded(child: _greenButton("Camera", CupertinoIcons.camera_fill)),
                      ],
                    ),

                    const SizedBox(height: 28),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Receipts",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.purple.shade700),
                    ),
                    Text(
                      "See All",
                      style: TextStyle(fontSize: 14, color: Colors.purple.shade400, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: Get.height * 0.16,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ReceiptCard(store: "Starbucks", amount: "\$8.50 +", time: "Today, 9:15 AM", icon: Icons.local_cafe),
                    _ReceiptCard(store: "Whole Foods", amount: "\$124.30", time: "Yesterday, 6:45 PM", icon: Icons.storefront),
                    _ReceiptCard(store: "Starbucks", amount: "\$8.50 +", time: "Today, 9:15 AM", icon: Icons.local_cafe),
                    _ReceiptCard(store: "Whole Foods", amount: "\$124.30", time: "Yesterday, 6:45 PM", icon: Icons.storefront),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _greenButton(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.green.shade400, Colors.green.shade700]),
        borderRadius: BorderRadius.all(Radius.circular(14)),
        boxShadow: const [BoxShadow(color: Colors.black12, offset: Offset(0, 3), blurRadius: 6)],
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  final String store;
  final String amount;
  final String time;
  final IconData icon;

  const _ReceiptCard({required this.store, required this.amount, required this.time, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.5,
      margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: Colors.brown),
              const SizedBox(width: 6),
              Text(store, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            amount,
            style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
