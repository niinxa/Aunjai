import 'package:flutter/material.dart';
import 'package:flutter_application_1/service/activity_service.dart';
import 'package:flutter_application_1/models/activity.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  final TextEditingController _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked =
        await showTimePicker(context: context, initialTime: _selectedTime);
    if (picked != null) setState(() => _selectedTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE4F4FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.phone, color: Colors.blue, size: 34),
          SizedBox(width: 12),
          Icon(Icons.videocam, color: Colors.blue, size: 34),
          SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "ตารางกิจกรรม",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              "สร้างตารางกิจกรรมให้คนที่คุณรักในแต่ละวัน",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            /// ================= ADD BUTTON =================
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("เพิ่มกิจกรรม"),
                onPressed: _openAddActivitySheet,
              ),
            ),

            const SizedBox(height: 16),

            /// ================= LIST =================
            Expanded(
              child: StreamBuilder<List<Activity>>(
                stream: ActivityService().getActivitiesStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final activities = snapshot.data ?? [];

                  if (activities.isEmpty) {
                    return const Center(child: Text("ยังไม่มีกิจกรรม"));
                  }

                  return ListView.builder(
                    itemCount: activities.length,
                    itemBuilder: (context, index) {
                      final activity = activities[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 6,
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.event, color: Colors.blue),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    activity.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${activity.date.day}/${activity.date.month}/${activity.date.year} "
                                    "${activity.date.hour.toString().padLeft(2, '0')}:${activity.date.minute.toString().padLeft(2, '0')}",
                                    style: const TextStyle(
                                        color: Colors.black54),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                activity.completed
                                    ? Icons.check_circle
                                    : Icons.notifications,
                                color: activity.completed
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                              onPressed: () {
                                ActivityService().updateActivityCompleted(
                                  activity.id!,
                                  !activity.completed,
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= BOTTOM SHEET =================
  void _openAddActivitySheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("เพิ่มกิจกรรม",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "เช่น ทานยา / ออกกำลังกาย",
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(
                    "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}"),
                onTap: _pickDate,
              ),
              ListTile(
                leading: const Icon(Icons.access_time),
                title: Text(_selectedTime.format(context)),
                onTap: _pickTime,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveActivity,
                  child: const Text("บันทึกกิจกรรม"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// ================= SAVE =================
  Future<void> _saveActivity() async {
    if (_titleController.text.isEmpty) return;

    final dateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final activity = Activity(
      id: '', // 🔥 สำคัญมาก
      title: _titleController.text,
      date: dateTime,
      notificationId: DateTime.now().millisecondsSinceEpoch,
      completed: false,
    );

    await ActivityService().addActivity(activity);

    _titleController.clear();
    if (mounted) Navigator.pop(context);
  }
}
