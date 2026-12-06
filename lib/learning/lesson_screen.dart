import 'package:flutter/material.dart';
import 'lesson.dart';
import 'package:shared_preferences/shared_preferences.dart';
class LessonScreen extends StatefulWidget {
 final Lesson lesson;
 const LessonScreen({super.key,required this.lesson});
 @override State<LessonScreen> createState()=>_LessonScreenState();
}
class _LessonScreenState extends State<LessonScreen>{
 late List<List<int>> orders;
 @override void initState(){super.initState();shuffleOptions();restore();}
 void shuffleOptions(){orders=widget.lesson.exercises.map((e)=>List<int>.generate(e.options.length,(i)=>i)..shuffle()).toList();}
 String get draftKey=>'lesson_draft_${widget.lesson.day}';
 Future<void> restore() async {final p=await SharedPreferences.getInstance();final v=p.getStringList(draftKey);if(!mounted||v==null||v.length!=4||index!=0||selected!=null)return;final n=int.tryParse(v[0])??0;final s=int.tryParse(v[1])??0;final a=int.tryParse(v[2])??-1;if(n<0||n>=widget.lesson.exercises.length||s<0||s>widget.lesson.exercises.length||a>=widget.lesson.exercises[n].options.length)return;setState((){index=n;score=s;selected=a<0?null:a;finished=v[3]=='true';});}
 Future<void> saveDraft() async {final values=['$index','$score','${selected??-1}','$finished'];final p=await SharedPreferences.getInstance();await p.setStringList(draftKey,values);}
 Future<void> finish() async {final p=await SharedPreferences.getInstance();await p.remove(draftKey);if(mounted)Navigator.pop(context,score);}
 Future<void> recordError(int question,bool correct) async {final p=await SharedPreferences.getInstance();final key='mistakes_${widget.lesson.day}';final items=(p.getStringList(key)??[]).toSet();if(correct){items.remove('$question');}else{items.add('$question');}await p.setStringList(key,items.toList());}
 int index=0; int? selected; int score=0; bool finished=false;
 @override Widget build(BuildContext context){
 final lesson=widget.lesson;
 final exercise=lesson.exercises[index];
 return Scaffold(appBar:AppBar(title:Text(lesson.title)),body:SafeArea(child:ListView(padding:const EdgeInsets.all(24),children:[
 LinearProgressIndicator(value:finished?1:index/lesson.exercises.length),
 const SizedBox(height:12),
 Text(finished?'Mashq yakunlandi':'${index+1} / ${lesson.exercises.length} · ${lesson.level}',style:Theme.of(context).textTheme.labelLarge),
 const SizedBox(height:12),
 if(finished)...[const Icon(Icons.check_circle_outline,size:72),Text('Natija: $score / ${lesson.exercises.length}',style:Theme.of(context).textTheme.headlineMedium),FilledButton(onPressed:finish,child:const Text('Yakunlash')),OutlinedButton.icon(onPressed:()=>setState((){index=0;selected=null;score=0;finished=false;shuffleOptions();saveDraft();}),icon:const Icon(Icons.refresh),label:const Text('Qayta mashq qilish'))]else...[
 ExpansionTile(title:const Text('Mavzu bo‘yicha yordam'),children:[Padding(padding:const EdgeInsets.all(12),child:Text(lesson.explanation,style:Theme.of(context).textTheme.bodyLarge))]),
 const SizedBox(height:24),Text(exercise.question,style:Theme.of(context).textTheme.headlineSmall),
 const SizedBox(height:16),
 ...orders[index].map((i)=>Padding(padding:const EdgeInsets.only(bottom:12),child:OutlinedButton(onPressed:selected!=null?null:()=>setState((){selected=i;if(exercise.check(i))score++;recordError(index,exercise.check(i));saveDraft();}),child:Padding(padding:const EdgeInsets.all(12),child:Text(exercise.options[i]))))),
 if(selected!=null)...[Text(exercise.check(selected!)?'To‘g‘ri!':'Yana takrorlang.'),if(!exercise.check(selected!))Text('To‘g‘ri javob: ${exercise.options[exercise.correctIndex]}'),Text(exercise.explanation),const SizedBox(height:16),FilledButton(onPressed:()=>setState((){if(index+1==lesson.exercises.length){finished=true;}else{index++;selected=null;}saveDraft();}),child:const Text('Davom etish'))]
 ]])));}
}
