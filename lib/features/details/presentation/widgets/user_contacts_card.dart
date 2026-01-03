import 'package:flutter/material.dart';

class UserContactsCard extends StatelessWidget {
  const UserContactsCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: const Color(0xffE5E5E5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
