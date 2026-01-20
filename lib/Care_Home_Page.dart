// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Login_Page.dart';
import 'package:flutter_application_1/Login_Page2.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF00A6FF),
              Color(0xFF3EC5FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ข้อความด้านบนเล็ก ๆ
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    // ignore: deprecated_member_use
                    border: Border.all(color: Colors.white.withOpacity(0.8)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.favorite_border, color: Colors.white, size: 16),
                      SizedBox(width: 6),
                      Text(
                        "ดูแลคนที่คุณรักด้วยเทคโนโลยี",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w300),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // หัวเรื่องใหญ่
                const Text(
                  "แอปดูแลผู้สูงอายุ\nและผู้ป่วยอัลไซเมอร์",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 36,
                    height: 1.3,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // บรรยายยาว
                const Text(
                  "เชื่อมต่อระหว่างผู้ดูแลและผู้สูงอายุ ด้วยระบบติดตามตำแหน่ง "
                  "เกมฝึกความจำ และฟีเจอร์ครบครันที่ออกแบบมาเพื่อความปลอดภัย "
                  "และคุณภาพชีวิตที่ดีขึ้น",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),

                // ปุ่ม 2 อัน
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ปุ่มผู้ดูแล
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.person_outlined, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text("สำหรับผู้ดูแล", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // ปุ่มผู้สูงอายุ
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage2(),
                              ),
                            );
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.favorite_border, size: 20),
                          SizedBox(width: 8),
                          Text("สำหรับผู้สูงอายุ",
                              style: TextStyle(fontSize: 16)),
                        ],
                      ),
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