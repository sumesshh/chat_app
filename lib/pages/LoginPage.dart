import 'package:chat_app/components/button.dart';
import 'package:chat_app/components/text_field.dart';
import 'package:chat_app/services/auth/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatefulWidget {
  final void Function()? onTap;
  Loginpage({super.key, required this.onTap});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  // email controller and passwordcontroller
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  //sign in user

  void signin() async {
    //get the auth service
    final authService = Provider.of<AuthService>(context, listen: false);
    try {
      await authService.signInWithEmailAndPassword(
        emailcontroller.text,
        passwordcontroller.text,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.message,
                  size: 80,
                  color: const Color.fromARGB(255, 77, 76, 76),
                ),
                const SizedBox(height: 40),
                Text(
                  "welcome back you\'ve been missed!",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 10),
                //email textfield
                Mytextfield(
                  controller: emailcontroller,
                  hintText: 'Email',
                  obscureText: false,
                ),
                const SizedBox(height: 10),
                //password textfield
                Mytextfield(
                  controller: passwordcontroller,
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 15),
                // sign in button
                Mybutton(onTap: signin, text: "Sign In"),
                const SizedBox(height: 30),
                //not a member ? reg now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Not a member?"),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        'Register Now',
                        style: TextStyle(fontWeight: FontWeight.bold),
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
