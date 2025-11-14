import 'package:flutter/material.dart';

class PageTransition extends StatelessWidget {
  final Widget child;
  final bool isReversed;

  const PageTransition({
    super.key,
    required this.child,
    this.isReversed = false,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position:
          isReversed
              ? Tween<Offset>(
                begin: const Offset(-1, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: ModalRoute.of(context)!.animation!,
                  curve: Curves.easeInOut,
                ),
              )
              : Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: ModalRoute.of(context)!.animation!,
                  curve: Curves.easeInOut,
                ),
              ),
      child: child,
    );
  }
}
