// ignore: file_names, depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Dashboard_Page2.dart';

class LoginPage2 extends StatelessWidget {
  const LoginPage2({super.key});

  static final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 205, 228, 235),
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 30,
              bottom: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color.fromARGB(255, 255, 0, 144),
                    child: Icon(Icons.favorite, size: 50, color: Colors.white),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'สำหรับผู้สูงอายุ',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'กรุณากรอกข้อมูลเพื่อเริ่มใช้งาน',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

                  const SizedBox(height: 25),

                  /// ===== ชื่อ / นามสกุล =====
                  Row(
                    children: [
                      Expanded(
                        child: _requiredField(
                          label: "ชื่อจริง",
                          hint: "กรอกชื่อจริง",
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _requiredField(
                          label: "นามสกุล",
                          hint: "กรอกนามสกุล",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// ===== อายุ / กรุ๊ปเลือด =====
                  Row(
                    children: [
                      Expanded(
                        child: _requiredField(
                          label: "อายุ",
                          hint: "กรอกอายุ",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("กรุ๊ปเลือด *"),
                            const SizedBox(height: 5),
                            DropdownButtonFormField<String>(
                              decoration: _decoration("เลือกกรุ๊ปเลือด"),
                              items: ['A', 'B', 'AB', 'O']
                                  .map(
                                    (value) => DropdownMenuItem(
                                      value: value,
                                      child: Text(value),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (_) {},
                              validator: (value) =>
                                  value == null ? "กรุณาเลือกกรุ๊ปเลือด" : null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// ===== น้ำหนัก / ส่วนสูง =====
                  Row(
                    children: [
                      Expanded(
                        child: _requiredField(
                          label: "น้ำหนัก (กก.)",
                          hint: "กรอกน้ำหนัก",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _requiredField(
                          label: "ส่วนสูง (ซม.)",
                          hint: "กรอกส่วนสูง",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// ===== ช่องไม่บังคับ =====
                  _optionalField(
                    label: "อาหารที่แพ้",
                    hint: "เช่น กุ้ง, นม, ถั่วลิสง",
                  ),
                  _optionalField(
                    label: "ยาที่ต้องทานประจำ",
                    hint: "เช่น ยาลดความดัน",
                  ),
                  _optionalField(
                    label: "โรคประจำตัว",
                    hint: "เช่น เบาหวาน",
                  ),

                  const SizedBox(height: 25),

                  /// ===== ปุ่ม =====
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const Dashboardpage2(),
                            ),
                          );
                          // TODO: ไปหน้าถัดไป
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        "เข้าสู่ระบบ",
                        style:
                            TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ===== ช่องบังคับ =====
  Widget _requiredField({
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label *"),
        const SizedBox(height: 5),
        TextFormField(
          keyboardType: keyboardType,
          decoration: _decoration(hint),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "กรุณากรอก$label";
            }
            return null;
          },
        ),
      ],
    );
  }

  /// ===== ช่องไม่บังคับ =====
  Widget _optionalField({
    required String label,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label),
            const SizedBox(width: 5),
            const Text("(ถ้ามี)", style: TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 5),
        TextFormField(
          decoration: _decoration(hint),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  /// ===== Style =====
  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade200,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
