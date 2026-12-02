class UserData {
  final int age;
  final String gender;
  final double height; // meters
  final double weight; // kg
  final int sleepHours;
  final int screenTime;
  final String exerciseLevel;
  final String stressLevel;
  final String profession;
  final bool isSmoker;
  final bool drinksAlcohol;

  UserData({
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.sleepHours,
    required this.screenTime,
    required this.exerciseLevel,
    required this.stressLevel,
    required this.profession,
    required this.isSmoker,
    required this.drinksAlcohol,
  });

  double get bmi => weight / (height * height);
}