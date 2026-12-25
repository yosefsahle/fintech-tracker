import 'package:flutter/material.dart';

class FintechProfileSettingButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final String? labeldesc;
  final Function()? callback;
  final String border;
  const FintechProfileSettingButton({
    super.key,
    required this.label,
    required this.icon,
    required this.border,
    this.labeldesc,
    this.callback,
  });

  @override
  State<FintechProfileSettingButton> createState() =>
      _FintechProfileSettingButtonState();
}

class _FintechProfileSettingButtonState
    extends State<FintechProfileSettingButton> {
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(widget.border == 'top' ? 15 : 0),
        topRight: Radius.circular(widget.border == 'top' ? 15 : 0),
        bottomLeft: Radius.circular(widget.border == 'bottom' ? 15 : 0),
        bottomRight: Radius.circular(widget.border == 'bottom' ? 15 : 0),
      ),
      child: InkWell(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(widget.border == 'top' ? 15 : 0),
          topRight: Radius.circular(widget.border == 'top' ? 15 : 0),
          bottomLeft: Radius.circular(widget.border == 'bottom' ? 15 : 0),
          bottomRight: Radius.circular(widget.border == 'bottom' ? 15 : 0),
        ),
        onTap: widget.callback,
        // Clips the overlay to match your shape
        splashColor: Theme.of(
          context,
        ).colorScheme.secondary.withValues(alpha: 0.2), // Ripple color on click
        highlightColor: Theme.of(context).colorScheme.secondary.withValues(
          alpha: 0.1,
        ), // Held-down overlay color
        hoverColor: Theme.of(
          context,
        ).colorScheme.secondary.withValues(alpha: 0.05),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(widget.icon, size: 20),
                  SizedBox(width: 10),
                  Text(widget.label),
                ],
              ),
              Row(
                children: [
                  Text(
                    widget.labeldesc != null ? '${widget.labeldesc}' : '',
                    style: TextStyle(fontSize: 11),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
