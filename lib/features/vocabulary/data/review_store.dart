import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/review_state.dart';
class ReviewStore {
 static const key='vocabulary_srs_v1';
 Future<Map<String,ReviewState>> load() async {
 final prefs=await SharedPreferences.getInstance();
 final raw=prefs.getString(key);
 if(raw==null)return {};
 final data=jsonDecode(raw) as Map<String,dynamic>;
 return data.map((id,value)=>MapEntry(id,ReviewState.fromJson(Map<String,dynamic>.from(value as Map))));
 }
 Future<void> save(Map<String,ReviewState> states) async {
 final prefs=await SharedPreferences.getInstance();
 if(!await prefs.setString(key,jsonEncode(states.map((id,state)=>MapEntry(id,state.toJson())))))throw StateError('Vocabulary progress could not be saved');
 }
}
