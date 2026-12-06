import 'package:flutter/material.dart';
import 'lesson.dart';
class LessonScreen extends StatefulWidget {
 final Lesson lesson;
 const LessonScreen({super.key,required this.lesson});
 @override State<LessonScreen> createState()=>_LessonScreenState();
}
class _LessonScreenState extends State<LessonScreen>{
 late List<List<int>> orders;
 @override void initState(){super.initState();shuffleOptions();}
 void shuffleOptions(){orders=widget.lesson.exercises.map((e)=>List<int>.generate(e.options.length,(i)=>i)..shuffle()).toList();}
 int index=0; int? selected; int score=0; bool finished=false;
 @override Widget build(BuildContext context){
 final lesson=widget.lesson;
 final exercise=lesson.exercises[index];
 return Scaffold(appBar:AppBar(title:Text(lesson.title)),body:SafeArea(child:ListView(padding:const EdgeInsets.all(24),children:[
 LinearProgressIndicator(value:finished?1:index/lesson.exercises.length),
 const SizedBox(height:12),
 Text(finished?'Mashq yakunlandi':'${index+1} / ${lesson.exercises.length} · ${lesson.level}',style:Theme.of(context).textTheme.labelLarge),
 const SizedBox(height:12),
 if(finished)...[const Icon(Icons.check_circle_outline,size:72),Text('Natija: $score / ${lesson.exercises.length}',style:Theme.of(context).textTheme.headlineMedium),FilledButton(onPressed:()=>Navigator.pop(context,score),child:const Text('Yakunlash')),OutlinedButton.icon(onPressed:()=>setState((){index=0;selected=null;score=0;finished=false;shuffleOptions();}),icon:const Icon(Icons.refresh),label:const Text('Qayta mashq qilish'))]else...[
 ExpansionTile(title:const Text('Mavzu bo‘yicha yordam'),children:[Padding(padding:const EdgeInsets.all(12),child:Text(lesson.explanation,style:Theme.of(context).textTheme.bodyLarge))]),
 const SizedBox(height:24),Text(exercise.question,style:Theme.of(context).textTheme.headlineSmall),
 const SizedBox(height:16),
 ...orders[index].map((i)=>Padding(padding:const EdgeInsets.only(bottom:12),child:OutlinedButton(onPressed:selected!=null?null:()=>setState((){selected=i;if(exercise.check(i))score++;}),child:Padding(padding:const EdgeInsets.all(12),child:Text(exercise.options[i]))))),
 if(selected!=null)...[Text(exercise.check(selected!)?'To‘g‘ri!':'Yana takrorlang.'),if(!exercise.check(selected!))Text('To‘g‘ri javob: ${exercise.options[exercise.correctIndex]}'),Text(exercise.explanation),const SizedBox(height:16),FilledButton(onPressed:()=>setState((){if(index+1==lesson.exercises.length){finished=true;}else{index++;selected=null;}}),child:const Text('Davom etish'))]
 ]])));}
}
