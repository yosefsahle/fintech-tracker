import 'package:flutter/material.dart';

class FintechTextButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final String text;
  const FintechTextButton({super.key, this.onPressed, required this.text});

  @override
  State<FintechTextButton> createState() => _FintechTextButtonState();
}

class _FintechTextButtonState extends State<FintechTextButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all<Color>(
            Theme.of(context).colorScheme.secondary,
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        onPressed: widget.onPressed,
        child: Text(widget.text, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
