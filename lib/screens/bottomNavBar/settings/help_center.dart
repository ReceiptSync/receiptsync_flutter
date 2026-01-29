import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:receipt_sync/utils/assets.dart';
import '../../../controllers/home_controller.dart';
import '../../../utils/global.dart';
import '../../../utils/my_snackbars.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  HomeController _homeController = Get.put(HomeController());
  final TextEditingController _messageController = TextEditingController();
  bool _loading = false;

  static const Color _primaryColor = AppColors.primary;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitHelpRequest() async {
    if(_messageController.text.trim().isEmpty) {
      MySnackBar.errorSnackBar(title: "Error", message: "Please enter your message");
      return;
    }
     bool result = await _homeController.helpCenterApi(_messageController.text.trim());
    if(result) {
      MySnackBar.successSnackBar(title: "Success", message: "Your message has been sent successfully");
      _messageController.clear();
    } else {
      MySnackBar.errorSnackBar(title: "Error", message: "Failed to send your message. Please try again later.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            children: [
              _buildHeaderImage(),
              const SizedBox(height: 20),
              _buildHelpCard(),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------- UI PARTS --------------------

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(
        onPressed: Get.back,
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
      ),
      title: const Text(
        "Help Center",
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
      ),
      backgroundColor: Colors.white,
      elevation: 0,
    );
  }

  Widget _buildHeaderImage() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          AppAssets.helpCenter,
          width: Get.width * 0.8,
        ),
      ],
    );
  }

  Widget _buildHelpCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            blurRadius: 24,
            offset: const Offset(0, 12),
            color: Colors.black.withOpacity(0.15),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(),
          const SizedBox(height: 10),
          _buildSubtitle(),
          const SizedBox(height: 5),
          _buildMessageField(),
          const SizedBox(height: 24),
          _buildSubmitButton(),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Center(
      child: Text(
        'How can we help?',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: _primaryColor,
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      "Describe your issue or feedback",
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey.shade700,
      ),
    );
  }

  Widget _buildMessageField() {
    return TextField(
      controller: _messageController,
      maxLines: 4,
      textInputAction: TextInputAction.newline,
      decoration: const InputDecoration(
        hintText: "Write your message here...",
        alignLabelWithHint: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: _primaryColor),
        ),
        filled: true,
        fillColor: Color(0xFFF9F9FB),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: _primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        onPressed: _loading ? null : _submitHelpRequest,
        child: _loading
            ? const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        )
            : const Text(
          "Submit",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

