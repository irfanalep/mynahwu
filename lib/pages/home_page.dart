import 'package:flutter/material.dart';
import 'materi_page.dart';
import 'kuis_page.dart';

class HomePage extends StatelessWidget {
  Widget menuCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),

      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),

          // 🔥 efek interaksi (SAMA seperti Materi)
          splashColor: Colors.white.withOpacity(0.3),
          highlightColor: Colors.white.withOpacity(0.1),
          hoverColor: Colors.white.withOpacity(0.05),

          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => page));
          },

          child: Ink(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 30),
                SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("mynahwu")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            menuCard(
              context,
              "Materi",
              Icons.menu_book,
              Colors.blue,
              MateriPage(),
            ),
            menuCard(context, "Kuis", Icons.quiz, Colors.green, KuisPage()),
          ],
        ),
      ),
    );
  }
}
