import 'package:chat_app/pages/LoginPage.dart';
import 'package:chat_app/pages/RegisterPage.dart';
import 'package:flutter/material.dart';

class Loginorregister extends StatefulWidget {
  const Loginorregister({super.key});

  @override
  State<Loginorregister> createState() => _LoginorregisterState();
}

class _LoginorregisterState extends State<Loginorregister> {
  //initally show the login page

  bool showloginpage = true;
  void togglePages() {
    setState(() {
      showloginpage = !showloginpage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showloginpage) {
      return Loginpage(onTap: togglePages);
    } else {
      return Registerpage(onTap: togglePages);
    }
  }
}
