import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/medicine_viewmodel.dart';
import '../models/medicine.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final nameCtrl = TextEditingController();
  final doseCtrl = TextEditingController();
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      appBar: AppBar(
        title: const Text('New Reminder'),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Header
            const Text(
              'Medicine Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            /// Medicine Name
            _InputCard(
              child: TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  hintText: 'Medicine name',
                  border: InputBorder.none,
                  icon: Icon(Icons.medication),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// Dose
            _InputCard(
              child: TextField(
                controller: doseCtrl,
                decoration: const InputDecoration(
                  hintText: 'Dosage',
                  border: InputBorder.none,
                  icon: Icon(Icons.local_hospital),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Time Picker
            const Text(
              'Reminder Time',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () async {
                selectedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time),
                    const SizedBox(width: 12),
                    Text(
                      selectedTime == null
                          ? 'Select time'
                          : selectedTime!.format(context),
                      style: TextStyle(
                        fontSize: 16,
                        color: selectedTime == null
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            /// Save Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () async {
                  try {
                    if (nameCtrl.text.trim().isEmpty ||
                        doseCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Name and dose required'),
                        ),
                      );
                      return;
                    }

                    if (selectedTime == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select time'),
                        ),
                      );
                      return;
                    }

                    final now = DateTime.now();
                    DateTime scheduledTime = DateTime(
                      now.year,
                      now.month,
                      now.day,
                      selectedTime!.hour,
                      selectedTime!.minute,
                    );

                    if (scheduledTime.isBefore(now)) {
                      scheduledTime =
                          scheduledTime.add(const Duration(days: 1));
                    }

                    final medicine = Medicine(
                      name: nameCtrl.text.trim(),
                      dose: doseCtrl.text.trim(),
                      time: scheduledTime,
                    );

                    await context
                        .read<MedicineViewModel>()
                        .addMedicine(medicine);

                    Navigator.pop(context);
                  } catch (_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Error saving medicine'),
                      ),
                    );
                  }
                },
                child: const Text(
                  'SAVE REMINDER',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Reusable card for inputs (pure UI helper)
class _InputCard extends StatelessWidget {
  final Widget child;

  const _InputCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: child,
    );
  }
}
