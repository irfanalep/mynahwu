import 'package:flutter/material.dart';

class MateriDetailPage extends StatelessWidget {
  final String title;
  final String content;

  const MateriDetailPage({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(content, style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
