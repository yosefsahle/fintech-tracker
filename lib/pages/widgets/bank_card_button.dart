import 'package:flutter/material.dart';

class FintechBanksCardButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final double? width;
  final Function()? callback;
  const FintechBanksCardButton({
    super.key,
    required this.label,
    this.icon,
    required this.callback,
    this.width,
  });

  @override
  State<FintechBanksCardButton> createState() => _FintechBanksCardButtonState();
}

class _FintechBanksCardButtonState extends State<FintechBanksCardButton> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.primary,
      child: InkWell(
        onTap: widget.callback,
        borderRadius: BorderRadius.circular(
          12,
        ), // Clips the overlay to match your shape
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
          width: widget?.width != null
              ? widget.width
              : MediaQuery.of(context).size.width * 0.26,
          padding: EdgeInsets.symmetric(vertical: 10),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.5)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ?widget.icon != null ? Icon(widget?.icon, size: 15) : SizedBox(),
              widget.icon != null ? SizedBox(width: 5) : SizedBox(),
              Text(
                widget.label,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
