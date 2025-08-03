import 'package:flutter/material.dart';

class TextLoginPage extends StatelessWidget {
  const TextLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Login",
        style: TextStyle(
          color: Colors.white,
          fontSize: 40,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class TextForgetPasswd extends StatelessWidget {
  const TextForgetPasswd({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Forgot Password?",
      style: TextStyle(color: Color.fromRGBO(143, 148, 251, 1)),
    );
  }
}
