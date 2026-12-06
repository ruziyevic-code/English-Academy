import 'package:shared_preferences/shared_preferences.dart';
class LearningProgress {
 Future<Set<int>> completed() async {
 final prefs=await SharedPreferences.getInstance();
 return (prefs.getStringList('completed_lessons')??[]).map(int.tryParse).whereType<int>().toSet();
 }
 Future<void> complete(int day) async {
 final prefs=await SharedPreferences.getInstance();
 final days=await completed(); days.add(day);
 await prefs.setStringList('completed_lessons',days.map((d)=>d.toString()).toList());
 }
 Future<void> saveScore(int day,int score) async {
 final prefs=await SharedPreferences.getInstance();
 await prefs.setInt('lesson_score_$day',score);
 }
}
