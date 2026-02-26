import 'package:flutter/material.dart';

class UsuarioCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String text;
  final Widget image;

  const UsuarioCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.text,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Container(
          width: 45,
          height: 45,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: ClipOval(child: image),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle),
            const SizedBox(height: 4),
            Text(
              text,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        trailing: const Icon(
          Icons.radio_button_checked,
          size: 20,
          color: Colors.black45,
        ),
      ),
    );
  }
}