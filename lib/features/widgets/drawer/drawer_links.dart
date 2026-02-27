import 'package:flutter/material.dart';

class DrawerLinkSection extends StatelessWidget {
  final String title;
  final List<String> items;
  final void Function(String)? onTap;

  const DrawerLinkSection({super.key, required this.title, required this.items, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...items.map((it) => ListTile(
                dense: true,
                visualDensity: const VisualDensity(vertical: -3),
                contentPadding: EdgeInsets.zero,
                title: Text(it, style: const TextStyle(fontSize: 14)),
                onTap: () => onTap?.call(it),
              )),
        ],
      ),
    );
  }
}
