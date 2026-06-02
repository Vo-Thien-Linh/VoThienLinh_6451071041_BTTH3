import 'package:flutter/material.dart';
class ProfileCard extends StatelessWidget {
  final String title;
  final String iconUrl;
  final Widget child;

  const ProfileCard({
    super.key,
    required this.title,
    required this.iconUrl,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(iconUrl, width: 24),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              const Icon(Icons.edit, color: Colors.orange),
            ],
          ),

          const Divider(height: 35),

          child,
        ],
      ),
    );
  }
}