import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  bool showOtpScreen = false;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void sendOtp() {
    if (phoneController.text.length == 10) {
      setState(() {
        showOtpScreen = true;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 10-digit phone number'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Blinkit Logo
              SizedBox(
                height: 80,
                child: UiHelper.customImage(img: "image 10.png"),
              ),
              const SizedBox(height: 15),
              UiHelper.customText(
                  text: "India's last minute app",
                  color: const Color(0XFF9C9C9C),
                  fontWeight: FontWeight.w500,
                  fontSize: 16),
              const SizedBox(height: 40),
              showOtpScreen
                  ? const OtpVerificationWidget()
                  : PhoneLoginWidget(
                      phoneController: phoneController,
                      onSendOtp: sendOtp,
                    ),
              const Spacer(),
            ],
          ),
        )));
  }
}

class PhoneLoginWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final VoidCallback onSendOtp;

  const PhoneLoginWidget({
    super.key,
    required this.phoneController,
    required this.onSendOtp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UiHelper.customText(
              text: "Enter Mobile Number",
              color: const Color(0XFF000000),
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: "bold"),
          const SizedBox(height: 8),
          UiHelper.customText(
              text: "We'll send you an OTP for verification",
              color: const Color(0XFF9C9C9C),
              fontWeight: FontWeight.normal,
              fontSize: 13),
          const SizedBox(height: 24),
          Container(
            height: 56,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0XFFC5C5C5), width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const SizedBox(width: 15),
                UiHelper.customText(
                    text: "+91",
                    color: const Color(0XFF000000),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "bold"),
                const SizedBox(width: 10),
                Container(
                  width: 1.5,
                  height: 30,
                  color: const Color(0XFFC5C5C5),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    decoration: const InputDecoration(
                      hintText: "Enter phone number",
                      hintStyle: TextStyle(color: Color(0xFFB0B0B0)),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
                onPressed: onSendOtp,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0XFFE23744),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: UiHelper.customText(
                    text: "Continue",
                    color: const Color(0XFFFFFFFF),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "bold")),
          ),
        ],
      ),
    );
  }
}

class OtpVerificationWidget extends StatefulWidget {
  const OtpVerificationWidget({super.key});

  @override
  State<OtpVerificationWidget> createState() => _OtpVerificationWidgetState();
}

class _OtpVerificationWidgetState extends State<OtpVerificationWidget> {
  final List<TextEditingController> otpControllers =
      List.generate(4, (index) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void verifyOtp() {
    String otp = otpControllers.map((controller) => controller.text).join();

    // Fake OTP verification - accepts any 4-digit OTP
    if (otp.length == 4) {
      Navigator.pushReplacementNamed(context, '/bottomnav');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter complete OTP'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UiHelper.customText(
              text: "Verify with OTP",
              color: const Color(0XFF000000),
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: "bold"),
          const SizedBox(height: 6),
          UiHelper.customText(
              text: "Sent to your phone number",
              color: const Color(0XFF9C9C9C),
              fontWeight: FontWeight.normal,
              fontSize: 13),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (index) {
              return SizedBox(
                width: 56,
                height: 56,
                child: TextField(
                  controller: otpControllers[index],
                  focusNode: focusNodes[index],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                    counterText: "",
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                          color: Color(0XFFC5C5C5), width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          const BorderSide(color: Color(0XFFE23744), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                          color: Color(0XFFC5C5C5), width: 1.5),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty && index < 3) {
                      focusNodes[index + 1].requestFocus();
                    } else if (value.isEmpty && index > 0) {
                      focusNodes[index - 1].requestFocus();
                    }
                  },
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('OTP resent successfully!'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              child: UiHelper.customText(
                  text: "Resend OTP",
                  color: const Color(0XFFE23744),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  fontFamily: "bold"),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
                onPressed: verifyOtp,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0XFFE23744),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: UiHelper.customText(
                    text: "Verify & Continue",
                    color: const Color(0XFFFFFFFF),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "bold")),
          ),
        ],
      ),
    );
  }
}
