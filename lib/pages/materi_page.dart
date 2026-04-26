import 'package:flutter/material.dart';
import 'materi_detail_page.dart';

class MateriPage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {
      'title': 'Mengenal Ilmu Nahwu',
      'content':
          'Ilmu Nahwu adalah salah satu cabang dari Ilmu Bahasa Arab yang membahas tentang bagaimana menyusun kalimat yang sesuai dengan kaidah Bahasa Arab. \n\nDalam Bahasa Arab, perubahan satu harakat saja di akhir kata dapat mengubah peran orang tersebut. Perhatikan perbedaan berikut: \nDharaba Zaidun Amran (Zaid memukul Amru) \nDharaba Zaidan Amrun (Amru memukul Zaid) \n\nHanya dengan mengubah un menjadi an, pelaku dan korban tertukar. Di sinilah Nahwu menjaga kita agar tidak salah dalam memahami Al-Quran dan Hadis. \n\nSelain Ilmu Nahwu, ilmu yang penting dipelajari pemula adalah Ilmu Sharaf. Karena dengan kedua ilmu ini kita dapat memahami dan mengetahui bagaimana cara membuat kalimat yang sesuai dengan kaidah bahasa arab resmi.',
      'icon': Icons.book,
      'color': Colors.blue,
    },
    {
      'title': 'Mengenal Kata Umum/Khusus',
      'content':
          'Terdapat lima pembagian isim, yaitu: \n- Berdasarkan Jenis \n- Berdasarkan Jumlah \n- Berdasarkan Umum/Khusus \n- Berdasarkan Tanwin/Tidak \n- Berdasarkan Berubah/Tidak \n\nIsim berdasarkan umum/khusus dibedakan menjadi dua, yaitu Isim Marifat (Kata Khusus) dan Isim Nakirah (Kata Umum). \n\nIsim Marifat adalah kata yang objek pembicaraannya telah ditentukan. Sedangkan Isim Nakirah adalah kata yang objek pembicaraannya tidak ditentukan.',
      'icon': Icons.edit,
      'color': Colors.green,
    },
    {
      'title': 'Mengenal Munsharif/Ghairu Munsharif',
      'content':
          'Isim Munshorif adalah kata benda yang dapat menerima tanwin dan kasrah (Irab lengkap), contoh: Muhammadun (مُحَمَّدٌ). \n\nSebaliknya, Isim Ghoiru Munshorif tidak menerima tanwin dan berharakat fathah saat jarr (kasrah tidak berlaku), contoh: Ahmada (أَحْمَدَ). Isim Ghoiru Munshorif ditandai oleh 9 sebab, seperti nama ajam (non-Arab), wazan fiil, shighot muntahal jumu, dan tanits. \n\nIsim Munshorif merupakan isim yang menerima Tanwin (dhommatain, fathatain, kasrotain). \nContoh: كِتَابٌ (Kitābun), بَيْتٍ (Baitin). \n\nIsim Ghoiru Munshorif merupakan Isim yang tidak menerima tanwin (hanya dhommah, fathah, atau kasrah tunggal). \nContoh: عُمَرُ (Umaru), مَسَاجِدُ (Masājidu), مَكَّةَ (Makkata).',
      'icon': Icons.text_fields,
      'color': Colors.orange,
    },
    {
      'title': 'Mengenal Murab/Mabniy',
      'content':
          'Murab adalah kata yang harakat akhirnya berubah sesuai posisi dalam kalimat (Rafa, Nashab, Jar), umumnya isim dan fiil mudhari. \n\nMabni adalah kata yang harakat akhirnya tetap, tidak berubah meskipun posisinya berbeda, contohnya huruf, fiil madhi, fiil amar, dan beberapa isim seperti dhamir. \n\n1. Murab (المُعْرَبُ - Dapat Berubah) \nDefinisi: Kata yang akhirannya berubah tergantung amil (faktor penyebab) yang masuk. \nContoh Isim: زَيْدٌ (Zaidun) berubah menjadi زَيْدًا (Zaidan) atau زَيْدٍ (Zaidin). \nContoh Fiil: Fiil mudhari yang tidak bertemu nun taukid/jamak inats (contoh: يَكْتُبُ). \n\n2. Mabni (المَبْنِيُّ - Tetap) \nDefinisi: Kata yang harakat akhirannya tetap (tidak berubah) dalam situasi apa pun. \nContoh Huruf: Semua huruf mabni, contoh: مِنْ (min), إِلَى (ila), فِي (fi). \nContoh Isim Mabni: Dhamir (Kata Ganti): هُوَ (huwa), هُمْ (hum), أَنْتَ (anta).',
      'icon': Icons.text_format,
      'color': Colors.purple,
    },
    {
      'title': 'Mengenal Jenis Kalimat',
      'content':
          'Dua jenis kalimat utama dalam bahasa Arab adalah Jumlah Ismiyyah (kalimat nominal) dan Jumlah Filiyyah (kalimat verbal). Keduanya dibedakan berdasarkan kata pertama yang memulai kalimat tersebut, apakah berupa kata benda (isim) atau kata kerja (fiil). \n\nJumlah Ismiyyah (الجملة الاسمية - Kalimat Nominal) \nDefinisi: Kalimat yang diawali dengan isim (kata benda, kata ganti, atau kata sifat). \nStruktur: Terdiri dari Mubtada (subjek/awal kalimat) dan Khabar (predikat/berita). \nContoh: الطالبُ مجتهدٌ (At-thoolibu mujtahidun - Siswa itu rajin). \n\nJumlah Filiyyah (الجملة الفعلية - Kalimat Verbal) \nDefinisi: Kalimat yang diawali dengan fiil (kata kerja). \nStruktur: Terdiri dari Fiil (kata kerja) dan Fail (pelaku), sering kali diikuti Maful bih (objek). \nContoh: كتبَ محمدٌ الدرسَ (Kataba Muhammadun ad-darsa - Muhammad telah menulis pelajaran).',
      'icon': Icons.text_snippet,
      'color': Colors.indigoAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Materi Nahwu"), elevation: 0),
      body: Column(
        children: [
          // 🔥 HEADER
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Belajar Nahwu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Pilih kategori materi yang ingin dipelajari",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          SizedBox(height: 15),

          // 🔥 LIST KATEGORI
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                var item = categories[index];

                return Container(
                  margin: EdgeInsets.only(bottom: 15),

                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),

                      // 🔥 ripple & hover effect
                      splashColor: Colors.white.withOpacity(0.3),
                      highlightColor: Colors.white.withOpacity(0.1),
                      hoverColor: Colors.white.withOpacity(0.05),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MateriDetailPage(
                              title: item['title'],
                              content: item['content'],
                            ),
                          ),
                        );
                      },

                      child: Ink(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: item['color'],
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: item['color'].withOpacity(0.3),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Icon(item['icon'], color: Colors.white, size: 30),
                            SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                item['title'],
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
              },
            ),
          ),
        ],
      ),
    );
  }
}
