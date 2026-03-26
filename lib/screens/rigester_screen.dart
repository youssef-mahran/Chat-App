import 'package:chat_app/helper/show_snak_bar.dart';
import 'package:chat_app/screens/chat_screen.dart';
import 'package:chat_app/services/auth_service.dart';
import 'package:chat_app/widgets/constants.dart';
import 'package:chat_app/widgets/custom_buton.dart';
import 'package:chat_app/widgets/custom_text_from_filed.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RigesterScreen extends StatefulWidget {
  const RigesterScreen({super.key});
  static const String id = 'RegisterScreen';

  @override
  State<RigesterScreen> createState() => _RigesterScreenState();
}

class _RigesterScreenState extends State<RigesterScreen> {
  final GlobalKey<FormState> formKey = GlobalKey();

  String? email;
  String? password;

  bool isLoading = false;

  final AuthService authService = AuthService();

  Future<void> registerUser() async {
    if (!formKey.currentState!.validate()) {
      showSnackBar(context, 'Please fill all fields');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await authService.register(email!, password!);

      Navigator.pushNamed(context, ChatScreen.id, arguments: {'email': email!});
    } catch (e) {
      showSnackBar(context, 'Email already exists or weak password');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                const SizedBox(height: 50),

                Center(
                  child: Image.asset('assets/images/scholar.png', height: 100),
                ),

                const Center(
                  child: Text(
                    'Scholar Chat',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'pacifico',
                    ),
                  ),
                ),

                const SizedBox(height: 100),

                const Text(
                  'Register',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontFamily: 'pacifico',
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextFromFiled(
                  hintText: 'Email',
                  onChanged: (value) => email = value,
                ),

                const SizedBox(height: 10),

                CustomTextFromFiled(
                  hintText: 'Password',
                  isPassword: true,
                  onChanged: (value) => password = value,
                ),

                const SizedBox(height: 30),

                CustomButton(text: 'Register', onTap: registerUser),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Login',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
