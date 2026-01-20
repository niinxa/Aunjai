import 'package:flutter/material.dart';
import 'package:flutter_application_1/Game_data.dart';
import 'package:flutter_application_1/Map_Page.dart';
import 'package:flutter_application_1/Schedule_Page.dart';

class Dashboardpage extends StatefulWidget {
  const Dashboardpage({super.key});

  @override
  State<Dashboardpage> createState() => _DashboardpageState();
}

class _DashboardpageState extends State<Dashboardpage> {
  final gamedata = Gamedata.instance;

  @override
  void initState() {
    super.initState();
    gamedata.addListener(_onGamedataChanged);
  }

  @override
  void dispose() {
    gamedata.removeListener(_onGamedataChanged);
    super.dispose();
  }

  void _onGamedataChanged() {
    setState(() {});
  }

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
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Icon(Icons.phone, size: 40, color: Colors.blue),
                    const SizedBox(width: 20),
                    const Icon(Icons.videocam, size: 40, color: Colors.blue),
                  ],
                ),
                const Text(
                  "ดูแลสุขภาพและความปลอดภัยของคนที่คุณรัก",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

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
                      _buildButton(context, "ตำแหน่ง", const MapPage(), 120),
                      _buildButton(context, "ตารางกิจกรรม", const SchedulePage(), 160),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _buildCurrentLocation(),

                const SizedBox(height: 20),

                // ---------- MEMORY GAME ----------
                _buildMemoryGameStats(),

                const SizedBox(height: 20),

                // ---------- COLOR GAME (NEW) ----------
                _buildColorGameDailyStats(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================== SECTIONS ==================

  Widget _buildCurrentLocation() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Colors.blue),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ตำแหน่งปัจจุบัน",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text("ตลาดสดใกล้บ้าน ถนนพระราม 4",
                    style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("ปลอดภัย", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryGameStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "สถิติการเล่นเกมจับคู่ภาพ",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildStatRow("ง่าย", gamedata.stats[GameLevel.easy]!),
          _buildStatRow("ปานกลาง", gamedata.stats[GameLevel.medium]!),
          _buildStatRow("ยาก", gamedata.stats[GameLevel.hard]!),
        ],
      ),
    );
  }

  /// ✅ เกมจำสีแบบใหม่ (รายวัน)
  Widget _buildColorGameDailyStats() {
    final history = gamedata.colorGameHistory;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "สถิติเกมจำลำดับสี (รายวัน)",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          if (history.isEmpty)
            const Text("ยังไม่มีข้อมูลการเล่น",
                style: TextStyle(color: Colors.grey)),

          ...history.reversed.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5FAFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.palette, color: Colors.deepPurple),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(e.date,
                        style: const TextStyle(fontSize: 16)),
                  ),
                  Text(
                    "ด่านสูงสุด ${e.maxStage}/5",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================== HELPERS ==================

  Widget _buildButton(BuildContext context, String title, Widget page, double width) {
    return SizedBox(
      height: 40,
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
        child: Text(title,
            style: const TextStyle(fontSize: 16, color: Colors.black)),
      ),
    );
  }

  Widget _buildStatRow(String title, Stat stat) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5FAFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.extension, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(child: Text(title)),
          Text("ถูก ${stat.correct} | ผิด ${stat.wrong}"),
        ],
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
