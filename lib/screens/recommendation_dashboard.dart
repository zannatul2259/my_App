import 'package:flutter/material.dart';

class RecommendationDashboard extends StatelessWidget {
  final int score;
  final String riskLevel;
  final double weight;
  final String gender;
  final String stressLevel;
  final String exerciseLevel;

  const RecommendationDashboard({
    super.key,
    required this.score,
    required this.riskLevel,
    required this.weight,
    required this.gender,
    required this.stressLevel,
    required this.exerciseLevel,
  });

  Color getRiskColor() {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.orange;
    return Colors.deepOrange;
  }

  String getGrade() {
    if (score >= 80) return "A";
    if (score >= 60) return "B";
    if (score >= 40) return "C";
    return "D";
  }

  int getHeartRate() {
    int base = gender == "Male" ? 72 : 76;

    if (stressLevel == "High") base += 12;
    if (stressLevel == "Medium") base += 6;

    if (exerciseLevel == "High") base -= 8;
    if (exerciseLevel == "Medium") base -= 4;

    return base;
  }

  @override
  Widget build(BuildContext context) {
    final color = getRiskColor();

    List<String> riskCauses = [];

    if (stressLevel == "High") {
      riskCauses.add("High stress level detected");
    }

    if (exerciseLevel == "Low") {
      riskCauses.add("Low physical activity");
    }

    if (getHeartRate() > 85) {
      riskCauses.add("Elevated heart rate");
    }

    if (score < 60) {
      riskCauses.add("Overall health score below optimal");
    }

    List<String> recommendations = [];

    if (stressLevel == "High") {
      recommendations.add("Practice meditation & breathing exercises");
    }

    if (exerciseLevel == "Low") {
      recommendations.add("Walk at least 30 minutes daily");
    }

    if (score < 60) {
      recommendations.add("Consult a healthcare professional");
    }

    if (recommendations.isEmpty) {
      recommendations.add("Maintain your healthy lifestyle");
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Health Recommendations"),
        backgroundColor: color,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// ===== SCORE CARD =====
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.withOpacity(0.9),
                    color.withOpacity(0.6),
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Text(
                    "Health Score: $score",
                    style: const TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    riskLevel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    "Grade: ${getGrade()}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// ===== RISK FACTORS =====
            if (riskCauses.isNotEmpty)
              buildCard(
                "Identified Risk Factors",
                riskCauses,
                color,
                Icons.warning_amber_rounded,
              ),

            const SizedBox(height: 20),

            /// ===== RECOMMENDATIONS =====
            buildCard(
              "Personalized Recommendations",
              recommendations,
              color,
              Icons.health_and_safety,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
      String title, List<String> items, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.check_circle,
                      color: color, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(e)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}