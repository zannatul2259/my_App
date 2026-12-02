import '../models/user_data.dart';

class HealthScoreService {

  static int calculateHealthScore(UserData user) {
    int risk = 0;

    // ===== BMI =====
    if (user.bmi >= 30) {
      risk += 15; // Obese
    } else if (user.bmi >= 27) {
      risk += 10;
    } else if (user.bmi >= 25) {
      risk += 6;
    } else if (user.bmi < 18.5) {
      risk += 5;
    }

    // ===== Sleep =====
    if (user.sleepHours < 5) {
      risk += 10;
    } else if (user.sleepHours < 6) {
      risk += 5;
    }

    // ===== Screen Time =====
    if (user.screenTime > 8) {
      risk += 8;
    } else if (user.screenTime > 6) {
      risk += 4;
    }

    // ===== Exercise =====
    if (user.exerciseLevel == "Low") {
      risk += 8;
    } else if (user.exerciseLevel == "Medium") {
      risk += 3;
    }

    // ===== Stress =====
    if (user.stressLevel == "High") {
      risk += 12;
    } else if (user.stressLevel == "Medium") {
      risk += 5;
    }

    // ===== Profession =====
    if (user.profession == "Sedentary") {
      risk += 4;
    }

    // ===== Smoking =====
    if (user.isSmoker) {
      risk += 20; // Smoking remains high weight
    }

    // ===== Alcohol =====
    if (user.drinksAlcohol) {
      risk += 6;
    }

    int score = 100 - risk;

    if (score < 0) score = 0;
    if (score > 100) score = 100;

    return score;
  }

  static String getRiskLevel(int score) {
    if (score >= 80) return "Low Risk";
    if (score >= 60) return "Moderate Risk";
    if (score >= 40) return "Elevated Risk";
    return "High Risk";
  }
}