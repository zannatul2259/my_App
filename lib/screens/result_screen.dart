import 'package:flutter/material.dart';
import 'dart:math';

class ResultScreen extends StatelessWidget {
  final int score;
  final String riskLevel;

  final int age;
  final double height;
  final double weight;
  final String gender;
  final String stressLevel;
  final String exerciseLevel;
  final bool smoking;

  const ResultScreen({
    super.key,
    required this.score,
    required this.riskLevel,
    required this.age,
    required this.height,
    required this.weight,
    required this.gender,
    required this.stressLevel,
    required this.exerciseLevel,
    required this.smoking,
  });

  // ===== Risk Color =====
  Color getRiskColor() {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.orange;
    if (score >= 40) return Colors.deepOrange;
    return Colors.red;
  }

  // ===== Grade =====
  String getGrade() {
    if (score >= 80) return "A";
    if (score >= 60) return "B";
    if (score >= 40) return "C";
    return "D";
  }

  // ================= REALISTIC VITALS =================

  int getHeartRate() {
    int base = 72;
    if (age > 40) base += 4;
    if (stressLevel == "High") base += 10;
    if (stressLevel == "Medium") base += 5;
    if (exerciseLevel == "High") base -= 8;
    if (exerciseLevel == "Medium") base -= 4;
    if (smoking) base += 5;
    return base;
  }

  String getBloodPressure() {
    int systolic = 110 + (age ~/ 6);
    int diastolic = 70 + (age ~/ 12);

    if (stressLevel == "High") {
      systolic += 15;
      diastolic += 8;
    }

    if (smoking) systolic += 10;

    return "$systolic/$diastolic";
  }

  int getSteps() {
    if (exerciseLevel == "High") return 10000;
    if (exerciseLevel == "Medium") return 7000;
    return 4000;
  }

  int getCalories() {
    double bmr;
    if (gender == "Male") {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
    return bmr.toInt();
  }

  int getPreviousScore() {
    return max(0, score + Random().nextInt(10) - 5);
  }

  // ===== AI Summary =====
  String getSummary() {
    if (score >= 80) {
      return "Excellent health condition. Maintain your balanced lifestyle and continue regular physical activity.";
    } else if (score >= 60) {
      return "Moderate health risk detected. Improve stress management and daily exercise routine.";
    } else {
      return "High health risk detected. Immediate lifestyle improvements are strongly recommended.";
    }
  }

  // ===== Recommendation =====
  List<String> getRecommendations() {
    if (score >= 80) {
      return [
        "• Maintain regular exercise",
        "• Continue healthy diet",
        "• Monitor stress levels",
      ];
    } else if (score >= 60) {
      return [
        "• Increase daily walking",
        "• Reduce screen time",
        "• Improve sleep duration",
      ];
    } else {
      return [
        "• Start light exercise immediately",
        "• Avoid smoking & junk food",
        "• Practice stress management daily",
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getRiskColor();
    final previousScore = getPreviousScore();
    final difference = score - previousScore;
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("Health Dashboard"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withValues(alpha: 0.15), // fixed deprecated warning
              Colors.white
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Today's Vitals",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  buildVitalCard(Icons.favorite, "Heart Rate", "${getHeartRate()} bpm"),
                  buildVitalCard(Icons.monitor_heart, "Blood Pressure", getBloodPressure()),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  buildVitalCard(Icons.directions_walk, "Steps", "${getSteps()}"),
                  buildVitalCard(Icons.local_fire_department, "Calories", "${getCalories()} kcal"),
                ],
              ),

              const SizedBox(height: 40),

              // ===== Animated Circle =====
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: score / 100),
                duration: const Duration(seconds: 1),
                builder: (context, value, _) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 170,
                        height: 170,
                        child: CircularProgressIndicator(
                          value: value,
                          strokeWidth: 14,
                          color: color,
                          backgroundColor: Colors.grey.shade200,
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            score.toString(),
                            style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.bold,
                                color: color),
                          ),
                          const Text("Health Score"),
                        ],
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 20),

              Text(
                difference >= 0
                    ? "⬆ Improved by $difference points"
                    : "⬇ Decreased by ${difference.abs()} points",
                style: TextStyle(
                  color: difference >= 0 ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(getSummary(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14)),

              const SizedBox(height: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: getRecommendations()
                    .map((e) => Text(e))
                    .toList(),
              ),

              const SizedBox(height: 20),

              Text(
                "Last Updated: ${now.day}-${now.month}-${now.year} "
                "${now.hour.toString().padLeft(2, '0')}:"
                "${now.minute.toString().padLeft(2, '0')}",
                style: const TextStyle(fontSize: 12),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Back to Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildVitalCard(
      IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.redAccent),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}