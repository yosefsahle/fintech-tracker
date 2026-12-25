import 'package:flutter/material.dart';

class FintechBankListCard extends StatefulWidget {
  final String bankName;
  final String accType;
  final String amount;
  final String lastdate;
  final String image;
  final Function()? callback;
  final Function()? longpress;
  const FintechBankListCard({
    super.key,
    required this.bankName,
    required this.accType,
    required this.amount,
    required this.lastdate,
    required this.image,
    this.callback,
    this.longpress,
  });

  @override
  State<FintechBankListCard> createState() => _FintechBankListCardState();
}

class _FintechBankListCardState extends State<FintechBankListCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.1,
            ), // Shadow color and opacity
            blurRadius: 10, // Softness of the shadow
            spreadRadius: 2, // How far the shadow expands
            offset: const Offset(0, 4), // Horizontal (x) and vertical (y) shift
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.callback,
          onLongPress: widget.longpress,
          borderRadius: BorderRadius.circular(
            12,
          ), // Clips the overlay to match your shape
          splashColor: Theme.of(context).colorScheme.secondary.withValues(
            alpha: 0.2,
          ), // Ripple color on click
          highlightColor: Theme.of(context).colorScheme.secondary.withValues(
            alpha: 0.1,
          ), // Held-down overlay color
          hoverColor: Theme.of(
            context,
          ).colorScheme.secondary.withValues(alpha: 0.05),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(width: 45, height: 45, widget.image),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.40,
                          child: Text(
                            widget.bankName,
                            softWrap: true,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Text(widget.accType, style: TextStyle(fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.amount,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "last Sync ${widget.lastdate}",
                      style: TextStyle(fontSize: 10),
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
