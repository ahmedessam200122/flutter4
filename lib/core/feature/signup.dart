import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
   
    const Color primaryColor = Color(0xFF53B175); 
    const Color labelColor = Color(0xFF7C7C7C); 
    const Color borderColor = Color(0xEAEAEAee); 

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),
              
              
              Center(
                child:Image.asset(
                  "assets/images/Group.png",
                  width: 60,
                ),
              ),
              const SizedBox(height: 80),

              const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600, 
                  color: Colors.black,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Enter your credentials to continue',
                style: TextStyle(
                  fontSize: 12,
                  color: labelColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 35),

              
              const Text(
                'Username',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: labelColor,
                ),
              ),
              TextField(
                controller: _usernameController,
                cursorColor: primaryColor,
                style: const TextStyle(fontSize: 17, color: Colors.black, fontWeight: FontWeight.w400),
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.only(top: 10, bottom: 12),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: borderColor, width: 1.5),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 35),

              const Text(
                'Email',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: labelColor,
                ),
              ),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                cursorColor: primaryColor,
                style: const TextStyle(fontSize: 17, color: Colors.black, fontWeight: FontWeight.w400),
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.only(top: 10, bottom: 12),
                  suffixIcon: Icon(Icons.check, color: primaryColor, size: 20),
                  suffixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: borderColor, width: 1.5),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 35),

              const Text(
                'Password',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: labelColor,
                ),
              ),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                cursorColor: primaryColor,
                style: const TextStyle(fontSize: 17, color: Colors.black, fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.only(top: 10, bottom: 12),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                    child: Icon(
                      _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: Colors.black54,
                      size: 22,
                    ),
                  ),
                  suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: borderColor, width: 1.5),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              RichText(
                text: const TextSpan(
                  text: 'By continuing you agree to our ',
                  style: TextStyle(color: labelColor, fontSize: 13, height: 1.5, fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.w400),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy.',
                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 65, 
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/_Account');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              Center(
                child: RichText(
                  text: const TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
                    children: [
                      TextSpan(
                        text: 'Login',  
                        style: TextStyle(color: primaryColor, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}