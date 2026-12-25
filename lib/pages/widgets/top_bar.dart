import 'package:flutter/material.dart';

class FintechTopBar extends StatefulWidget {
  final String title;
  final String subtitle;
  final Widget? leading;
  final String? image;
  const FintechTopBar({
    super.key,
    required this.title,
    required this.subtitle,
    this.leading,
    this.image,
  });

  @override
  State<FintechTopBar> createState() => _FintechTopBarState();
}

class _FintechTopBarState extends State<FintechTopBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: Text(
                  widget.title,
                  maxLines: 2,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                ),
              ),
              Text(
                widget.subtitle,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
              ),
            ],
          ),
          widget.image != null
              ? Container(
                  width: 50,
                  height: 50,
                  child: Image.asset(widget.image!),
                )
              : widget.leading ?? SizedBox.shrink(),
        ],
      ),
    );
  }
}
