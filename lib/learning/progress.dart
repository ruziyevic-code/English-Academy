import 'package:shared_preferences/shared_preferences.dart';
class LearningProgress {
 Future<Set<int>> completed() async {
 final prefs=await SharedPreferences.getInstance();
 return (prefs.getStringList('completed_lessons')??[]).map(int.tryParse).whereType<int>().where((d)=>d>=1&&d<=365).toSet();
 }
 Future<void> complete(int day) async {
 if(day<1||day>365)throw ArgumentError.value(day,'day');
 final prefs=await SharedPreferences.getInstance();
 final days=await completed(); days.add(day);
 final sorted=days.toList()..sort();
 if(!await prefs.setStringList('completed_lessons',sorted.map((d)=>d.toString()).toList()))throw StateError('Dars natijasini saqlab bo‘lmadi');
 }
 Future<void> saveScore(int day,int score) async {
 if(day<1||day>365||score<0)throw ArgumentError('Invalid lesson score');
 final prefs=await SharedPreferences.getInstance();
 final previous=prefs.getInt('lesson_best_$day')??prefs.getInt('lesson_score_$day')??0;
 if(!await prefs.setInt('lesson_best_$day',score>previous?score:previous))throw StateError('Eng yaxshi natijani saqlab bo‘lmadi');
 if(!await prefs.setInt('lesson_score_$day',score))throw StateError('Natijani saqlab bo‘lmadi');
 if(!await prefs.setInt('lesson_updated_$day',DateTime.now().millisecondsSinceEpoch))throw StateError('Natija vaqtini saqlab bo‘lmadi');
 }
}
