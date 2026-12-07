import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class DictionaryEntry {
 final String phonetic,definition,example;
 const DictionaryEntry(this.phonetic,this.definition,this.example);
 factory DictionaryEntry.fromJson(Map<String,dynamic> json)=>DictionaryEntry(json['phonetic'] as String? ?? '',json['definition'] as String? ?? '',json['example'] as String? ?? '');
 Map<String,String> toJson()=>{'phonetic':phonetic,'definition':definition,'example':example};
}
class DictionaryService {
 Future<DictionaryEntry?> lookup(String word) async {
 final normalized=word.trim().toLowerCase();
 final prefs=await SharedPreferences.getInstance();
 final key='dictionary_v1_$normalized';
 final cached=prefs.getString(key);
 if(cached!=null){try{return DictionaryEntry.fromJson(Map<String,dynamic>.from(jsonDecode(cached) as Map));}catch(_){}}
 final response=await http.get(Uri.https('api.dictionaryapi.dev','/api/v2/entries/en/$normalized')).timeout(const Duration(seconds:10));
 if(response.statusCode==404)return null;
 if(response.statusCode!=200)throw StateError('Dictionary unavailable');
 final entries=jsonDecode(response.body) as List;
 if(entries.isEmpty)return null;
 final entry=entries.first as Map;
 var phonetic=entry['phonetic']?.toString()??'';
 if(phonetic.isEmpty){for(final p in (entry['phonetics'] as List? ?? [])){if(p is Map && (p['text']?.toString()??'').isNotEmpty){phonetic=p['text'].toString();break;}}}
 for(final meaning in (entry['meanings'] as List? ?? [])){
 for(final d in (meaning['definitions'] as List? ?? [])){
 final definition=d['definition']?.toString()??'';
 if(definition.isEmpty)continue;
 final result=DictionaryEntry(phonetic,definition,d['example']?.toString()??'');
 await prefs.setString(key,jsonEncode(result.toJson()));
 return result;
 }}
 return null;
 }
}
