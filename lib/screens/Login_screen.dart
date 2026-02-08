import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  bool obs = true;

  @override
  Widget build(BuildContext context) {
    double ht = MediaQuery.of(context).size.height;
    double wt = MediaQuery.of(context).size.width;
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      body: Stack(
        children: [

          Container(
            height: ht,
            width: double.maxFinite,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xff0B132B),
                  Color(0xff1C2541),
                  Color(0xff3A506B),
                ],
              ),
            ),
          ),

          // 🔹 LOGO (SAME)
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 45),
              child: Image.asset(
                'assets/logo.png',
                width: wt * 0.3,
              ),
            ),
          ),

          // 🔹 LOGIN CONTAINER (MODERN DARK GLASS)
          Align(
            alignment: orientation == Orientation.portrait
                ? Alignment.bottomRight
                : Alignment.bottomCenter,
            child: Container(
              height: ht * 0.60,
              width: wt * 0.88,
              decoration: BoxDecoration(
                color: const Color(0xff111827).withOpacity(0.85), // NEW dark container
                borderRadius: orientation == Orientation.portrait
                    ? const BorderRadius.only(topLeft: Radius.circular(40))
                    : const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                border: Border.all(color: Colors.white12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        'WELCOME FOR LOGIN',
                        style: TextStyle(
                          fontFamily: 'Poppins', // FONT ADDED
                          color: Colors.white,
                          fontSize: 22,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // 🔹 EMAIL
                    _label('Email'),
                    _inputField(
                      controller: emailController,
                      hint: 'Enter Your Email',
                      icon: Icons.email_outlined,
                    ),

                    const SizedBox(height: 16),

                    // 🔹 PASSWORD
                    _label('Password'),
                    _inputField(
                      controller: passController,
                      hint: 'Enter Your Password',
                      icon: Icons.lock_outline,
                      obscure: obs,
                      suffix: IconButton(
                        onPressed: () {
                          setState(() => obs = !obs);
                        },
                        icon: Icon(
                          obs ? Icons.visibility_off : Icons.visibility,
                          color: const Color(0xff38BDF8), // ACCENT
                        ),
                      ),
                    ),

                    const SizedBox(height: 34),

                    // 🔹 LOGIN BUTTON (MODERN COLOR)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            print('Email: ${emailController.text}');
                            print('Password: ${passController.text}');
                          },
                          child: Container(
                            height: 46,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(40),
                                bottomRight: Radius.circular(60),
                              ),
                              color: const Color(0xff38BDF8), // MODERN CYAN
                            ),
                            child: const Center(
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  fontFamily: 'Poppins', // FONT
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Forgot Password!',
                            style: TextStyle(
                              fontFamily: 'Poppins', // FONT
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Center(
                      child: Text(
                        'Version: 1.0.01v',
                        style: TextStyle(
                          fontFamily: 'Poppins', // FONT
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 LABEL STYLE (FONT + COLOR)
  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Poppins', // FONT
        color: Colors.white70,
        fontSize: 15,
      ),
    );
  }

  // 🔹 INPUT FIELD (MODERN DARK STYLE)
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(
        fontFamily: 'Poppins', // FONT
        color: Colors.white,
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Color(0xff38BDF8)),
        suffixIcon: suffix,
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'Poppins', // FONT
          color: Colors.white38,
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white24),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xff38BDF8)),
        ),
      ),
    );
  }
}

