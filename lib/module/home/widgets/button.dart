import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final Color? color;
  final String? label;
  final IconData? icon;
  final VoidCallback? onPressed;
  const PrimaryButton({
    Key? key,
    this.label,
    this.icon,
    this.onPressed,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: color,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label!,
            style: TextStyle(fontSize: 14, color: Colors.white),
          ),
          SizedBox(
            width: 20,
          ),
          Icon(
            icon!,
            color: Colors.white,
          )
        ],
      ),
    );
  }
}
