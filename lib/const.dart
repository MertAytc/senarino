import 'package:flutter/material.dart';

class BosButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const BosButton({
    super.key,
    required this.text,
    required this.onPressed,
    required Text child,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: EdgeInsets.all(12),
          width: 350,
          height: 120,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bosbutton.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(color: Color(0xFFEFE1D1), fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
