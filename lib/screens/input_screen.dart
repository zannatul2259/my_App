import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../services/health_score_service.dart';
import 'result_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen>
    with SingleTickerProviderStateMixin {

  final _formKey = GlobalKey<FormState>();

  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final sleepController = TextEditingController();
  final screenController = TextEditingController();

  String gender = "Female";
  String exercise = "Low";
  String stress = "Low";
  String profession = "Sedentary";

  bool smoking = false;
  bool alcohol = false;

  double bmi = 0;
  int liveScore = 100;

  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulse = Tween(begin: 0.95, end: 1.05)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void updateLiveData() {
    if (heightController.text.isNotEmpty &&
        weightController.text.isNotEmpty) {
      final h = double.parse(heightController.text) / 100;
      final w = double.parse(weightController.text);
      bmi = w / (h * h);
    }

    final user = UserData(
      age: int.tryParse(ageController.text) ?? 0,
      gender: gender,
      height: heightController.text.isNotEmpty
          ? double.parse(heightController.text) / 100
          : 0,
      weight: weightController.text.isNotEmpty
          ? double.parse(weightController.text)
          : 0,
      sleepHours: int.tryParse(sleepController.text) ?? 0,
      screenTime: int.tryParse(screenController.text) ?? 0,
      exerciseLevel: exercise,
      stressLevel: stress,
      profession: profession,
      isSmoker: smoking,
      drinksAlcohol: alcohol,
    );

    liveScore = HealthScoreService.calculateHealthScore(user);
    setState(() {});
  }

  Color getRiskColor() {
    if (liveScore >= 80) return Colors.green;
    if (liveScore >= 60) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [

                // HEADER
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      ScaleTransition(
                        scale: _pulse,
                        child: const Icon(
                          Icons.health_and_safety,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Complete Your Health Profile",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // LIVE BMI CARD
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text("Live BMI",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        bmi == 0 ? "--" : bmi.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: bmi < 18.5
                              ? Colors.orange
                              : bmi < 25
                                  ? Colors.green
                                  : Colors.red,
                        ),
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: liveScore / 100,
                        minHeight: 8,
                        color: getRiskColor(),
                        backgroundColor: Colors.grey.shade200,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                buildTextField("Age", ageController),
                buildTextField("Height (cm)", heightController),
                buildTextField("Weight (kg)", weightController),
                buildTextField("Sleep Hours", sleepController),
                buildTextField("Screen Time (hrs)", screenController),

                buildDropdown("Gender", gender, ["Male", "Female"], (val) {
                  setState(() {
                    gender = val!;
                    updateLiveData();
                  });
                }),

                buildDropdown("Exercise Level", exercise,
                    ["Low", "Medium", "High"], (val) {
                  setState(() {
                    exercise = val!;
                    updateLiveData();
                  });
                }),

                buildDropdown("Stress Level", stress,
                    ["Low", "Medium", "High"], (val) {
                  setState(() {
                    stress = val!;
                    updateLiveData();
                  });
                }),

                buildDropdown("Profession", profession,
                    ["Sedentary", "Active"], (val) {
                  setState(() {
                    profession = val!;
                    updateLiveData();
                  });
                }),

                SwitchListTile(
                  title: const Text("Smoking"),
                  value: smoking,
                  onChanged: (val) {
                    setState(() {
                      smoking = val;
                      updateLiveData();
                    });
                  },
                ),

                SwitchListTile(
                  title: const Text("Alcohol"),
                  value: alcohol,
                  onChanged: (val) {
                    setState(() {
                      alcohol = val;
                      updateLiveData();
                    });
                  },
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: getRiskColor(),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            score: liveScore,
                            riskLevel:
                                HealthScoreService.getRiskLevel(liveScore),
                            age: int.tryParse(ageController.text) ?? 0,
                            height: heightController.text.isNotEmpty
                                ? double.parse(heightController.text)
                                : 0,
                            weight: weightController.text.isNotEmpty
                                ? double.parse(weightController.text)
                                : 0,
                            gender: gender,
                            stressLevel: stress,
                            exerciseLevel: exercise,
                            smoking: smoking,
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text("Analyze My Health"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        onChanged: (_) => updateLiveData(),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? "Required" : null,
      ),
    );
  }

  Widget buildDropdown(String label, String value,
      List<String> items, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        items: items
            .map((item) =>
                DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}