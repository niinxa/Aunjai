import 'package:flutter/material.dart';
import 'package:flutter_application_1/Game_Page.dart';
import 'package:flutter_application_1/models/activity.dart';
import 'package:flutter_application_1/service/activity_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class Dashboardpage2 extends StatelessWidget {
  const Dashboardpage2({super.key});

  // ================== CALL CARD ==================
  Widget callCard() {
  return Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 231, 245, 255), // ฟ้าอ่อนชัด
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 0, 140, 255).withOpacity(0.5),
          blurRadius: 18,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: Column(
      children: [
        // ---------- ICON ลูกสาว ----------
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: Colors.pink.shade400,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.5),
                blurRadius: 12,
              ),
            ],
          ),
          child: const Icon(
            Icons.favorite, // แทนลูกสาว (สำคัญ/คนที่รัก)
            color: Colors.white,
            size: 48,
          ),
        ),

        const SizedBox(height: 14),

        const Text(
          "ลูกสาว",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          "ผู้ติดต่อสำคัญ",
          style: TextStyle(
            fontSize: 18,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 26),

        // ---------- BUTTONS ----------
        Column(
          children: [
            _seniorCallButton(
              icon: Icons.call,
              label: "โทรหาลูกสาว",
              color: Colors.pink,
              onTap: () {
                // TODO: โทรออก
              },
            ),
            const SizedBox(height: 14),
            _seniorCallButton(
              icon: Icons.videocam,
              label: "วิดีโอคอล",
              color: Colors.blue,
              onTap: () {
                // TODO: วิดีโอคอล
              },
            ),
          ],
        ),
      ],
    ),
  );
}


Widget _seniorCallButton({
  required IconData icon,
  required String label,
  required Color color,
  required VoidCallback onTap,
}) {
  return SizedBox(
    width: double.infinity,
    height: 64, // สูงพิเศษ
    child: ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 32),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 6,
      ),
    ),
  );
}


  // ------------------ Activity Banner ------------------
  Widget activityBanner() {
    final today = DateTime.now();
    final todayString =
        "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('activities')
          .where('date', isEqualTo: todayString)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(color: Colors.green),
          );
        }

        final count = snapshot.data?.docs.length ?? 0;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF27AE60),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.notifications_active,
                  color: Colors.white, size: 26),
              const SizedBox(width: 8),
              Text(
                "$count กิจกรรมวันนี้",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================== BUILD ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4F4FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------- HEADER ----------
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "แดชบอร์ด",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    activityBanner(),
                  ],
                ),
                const SizedBox(height: 8),

                const Text(
                  "วันนี้มาพยายามด้วยกันนะคะ",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),

                const SizedBox(height: 20),

                // 🔹 CALL CARD (เพิ่มตรงนี้)
                callCard(),

                const SizedBox(height: 20),

                // ---------- MAIN BUTTON ----------
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildButton(
                        context,
                        "เกมฝึกความจำ",
                        const GamePage(),
                        200,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ---------- ACTIVITIES ----------
                _buildActivitySection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================== ACTIVITIES ==================
  Widget _buildActivitySection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "กิจกรรมที่ต้องทำ",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          StreamBuilder<List<Activity>>(
            stream: ActivityService().getActivitiesStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              final activities = snapshot.data ?? [];

              if (activities.isEmpty) {
                return const Text(
                  "ยังไม่มีกิจกรรม",
                  style: TextStyle(color: Colors.grey),
                );
              }

              return Column(
                children: activities.map((activity) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5FAFF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          activity.completed
                              ? Icons.check_circle
                              : Icons.event,
                          color: activity.completed
                              ? Colors.green
                              : Colors.blue,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(activity.title),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
  // ================== HELPERS ==================
  Widget _buildButton(
    BuildContext context,
    String title,
    Widget page,
    double width,
  ) {
    return SizedBox(
      height: 50,
      width: width,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 24, color: Colors.black),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
        ),
      ],
    );
  }
}
