import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_frontend/models/user_model.dart';
import 'package:flutter_frontend/screens/dashboard_screen.dart';
import 'package:flutter_frontend/utils/responsive_helper.dart';
import 'package:flutter_frontend/models/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? errorMessage;

  bool loading = false;
  static const platform = MethodChannel('app/login');

  Future<void> login() async {
    setState(() {
      loading = true;
      errorMessage = null; // clear old error before request
    });

    final result = await ApiService.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    setState(() => loading = false);

    if (!mounted) return;

    if (result != null && result["success"] == true && result["user"] != null) {
      final user = UserModel.fromJson(result["user"]);

      // notify macOS
      await platform.invokeMethod('setUserInfo', {
        'fullName': user.fullName,
        'role': user.roleName,
      });
      await platform.invokeMethod('loginSuccess');

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen(user: user)),
      );
    } else {
      print("User object is null");
      setState(() {
        errorMessage = "Invalid login credentials";
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid login credentials")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: ResponsiveHelper.loginWidth(context),
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.horizontalPadding(context),
              vertical: ResponsiveHelper.verticalPadding(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: ResponsiveHelper.titleFontSize(context),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "Login to continue",
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 25),

                /// EMAIL
                const Text(
                  "Email Address",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF212121),
                  ),
                ),

                const SizedBox(height: 5),

                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) {
                    if (errorMessage != null) {
                      setState(() => errorMessage = null);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Please enter your email",
                    hintStyle: const TextStyle(
                      color: Color(0xFFc0c0c0),
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(Icons.email_rounded),
                    prefixIconColor: const Color(0xFFD3D3D3),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFdfdfdf)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0768cf),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// PASSWORD
                const Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF212121),
                  ),
                ),

                const SizedBox(height: 5),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  onChanged: (_) {
                    if (errorMessage != null) {
                      setState(() => errorMessage = null);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Please enter your password",
                    hintStyle: const TextStyle(
                      color: Color(0xFFc0c0c0),
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(Icons.lock),
                    prefixIconColor: const Color(0xFFD3D3D3),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFdfdfdf)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0768cf),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "Forgot Password",
                    style: TextStyle(color: Color(0xFF111111)),
                  ),
                ),

                const SizedBox(height: 20),

                if (errorMessage != null)
                  Center(
                    child: Text(
                      errorMessage!,
                      style: const TextStyle(
                        color: Color(0xFFD22B2B),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: loading ? null : login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0d99ff),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "LOGIN",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
