import 'package:flutter/material.dart';
import 'lesson.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
class LessonScreen extends StatefulWidget {
 final Lesson lesson;
 final List<int>? reviewQuestions;
 const LessonScreen({super.key,required this.lesson,this.reviewQuestions});
 @override State<LessonScreen> createState()=>_LessonScreenState();
}
class _LessonScreenState extends State<LessonScreen>{
 late List<List<int>> orders;
 late List<int> questions;
 bool get reviewing=>widget.reviewQuestions!=null;
 @override void initState(){super.initState();questions=widget.reviewQuestions??List<int>.generate(widget.lesson.exercises.length,(i)=>i);shuffleOptions();if(!reviewing){restore();loadPractice();}}
 void shuffleOptions(){orders=questions.map((q)=>List<int>.generate(widget.lesson.exercises[q].options.length,(i)=>i)..shuffle()).toList();}
 String get draftKey=>'lesson_draft_${widget.lesson.day}';
 Future<void> restore() async {final p=await SharedPreferences.getInstance();final v=p.getStringList(draftKey);if(!mounted||v==null||v.length!=4||index!=0||selected!=null)return;final n=int.tryParse(v[0])??0;final s=int.tryParse(v[1])??0;final a=int.tryParse(v[2])??-1;if(n<0||n>=questions.length||s<0||s>questions.length||a>=widget.lesson.exercises[n].options.length)return;setState((){index=n;score=s;selected=a<0?null:a;finished=v[3]=='true';});}
 Future<void> saveDraft() async {if(reviewing)return;final values=['$index','$score','${selected??-1}','$finished'];final p=await SharedPreferences.getInstance();await p.setStringList(draftKey,values);}
 Future<void> finish() async {if(reviewing){Navigator.pop(context);return;}final p=await SharedPreferences.getInstance();await p.remove(draftKey);if(mounted)Navigator.pop(context,score);}
 Future<void> recordError(int question,bool correct) async {final p=await SharedPreferences.getInstance();final key='mistakes_${widget.lesson.day}';final items=(p.getStringList(key)??[]).toSet();if(correct){items.remove('$question');}else{items.add('$question');}await p.setStringList(key,items.toList());}
 final practice=TextEditingController();
 String get practiceKey=>'practice_${widget.lesson.day}';
 Future<void> loadPractice() async {final p=await SharedPreferences.getInstance();if(mounted&&practice.text.isEmpty)practice.text=p.getString(practiceKey)??'';}
 Future<void> savePractice(String value) async {final p=await SharedPreferences.getInstance();await p.setString(practiceKey,value);}
 @override void dispose(){practice.dispose();super.dispose();}
 int index=0; int? selected; int score=0; bool finished=false;
 @override Widget build(BuildContext context){
 final lesson=widget.lesson;
 final exercise=lesson.exercises[questions[index]];
 return Scaffold(appBar:AppBar(title:Text(lesson.title)),body:SafeArea(child:ListView(padding:const EdgeInsets.all(24),children:[
 LinearProgressIndicator(value:finished?1:index/questions.length),
 const SizedBox(height:12),
 Text(finished?'Mashq yakunlandi':'${index+1} / ${questions.length} · ${lesson.level}',style:Theme.of(context).textTheme.labelLarge),
 const SizedBox(height:12),
 if(finished)...[const Icon(Icons.check_circle_outline,size:72),Text('Natija: $score / ${questions.length}',style:Theme.of(context).textTheme.headlineMedium),FilledButton(onPressed:finish,child:const Text('Yakunlash')),OutlinedButton.icon(onPressed:()=>setState((){index=0;selected=null;score=0;finished=false;shuffleOptions();saveDraft();}),icon:const Icon(Icons.refresh),label:const Text('Qayta mashq qilish'))]else...[
 ExpansionTile(title:const Text('Mavzu bo‘yicha yordam'),children:[Padding(padding:const EdgeInsets.all(12),child:Text(lesson.explanation,style:Theme.of(context).textTheme.bodyLarge))]),
 const SizedBox(height:16),if(!reviewing) ResourceTasks(day:lesson.day,level:lesson.level),if(!reviewing) Card(child:ExpansionTile(title:const Text('Mustaqil mashq'),leading:const Icon(Icons.edit_note),children:[Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Amaliy maqsad',style:TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:6),Text('${lesson.title}: qoidani tushuntiring va yangi misolni mustaqil tuzing.'),const Text('Bu mashq o‘z-o‘zini tekshirish uchun, avtomatik baholanmaydi.'),const SizedBox(height:12),TextField(controller:practice,onChanged:savePractice,maxLines:3,decoration:const InputDecoration(labelText:'Mustaqil inglizcha misolingiz',border:OutlineInputBorder())),const SizedBox(height:8),OutlinedButton(onPressed:()=>showDialog<void>(context:context,builder:(ctx)=>AlertDialog(title:const Text('O‘z javobingizni tekshiring'),content:Text(lesson.explanation),actions:[TextButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Yopish'))])),child:const Text('Qoida bilan solishtirish'))]))])),const SizedBox(height:24),Text(exercise.question,style:Theme.of(context).textTheme.headlineSmall),
 const SizedBox(height:16),
 ...orders[index].map((i){
 final chosen=selected==i;final correct=selected!=null&&exercise.check(i);
 final wrong=chosen&&!exercise.check(i);final color=correct?Colors.green:wrong?Colors.red:Theme.of(context).colorScheme.outlineVariant;
 return Padding(padding:const EdgeInsets.only(bottom:12),child:TweenAnimationBuilder<double>(key:ValueKey('${index}_$i'),tween:Tween(begin:0,end:wrong?1:0),duration:const Duration(milliseconds:400),builder:(context,t,child)=>Transform.translate(offset:Offset(wrong?8*(1-t)*((t*8).floor().isEven?1:-1):0,0),child:child),child:AnimatedContainer(duration:const Duration(milliseconds:220),decoration:BoxDecoration(color:correct||wrong?color.withValues(alpha:.15):Theme.of(context).colorScheme.surfaceContainerLow,borderRadius:BorderRadius.circular(20),border:Border.all(color:color,width:chosen||correct?2:1)),child:InkWell(borderRadius:BorderRadius.circular(20),onTap:selected!=null?null:(){setState((){selected=i;if(exercise.check(i))score++;});if(!exercise.check(i))HapticFeedback.heavyImpact();else HapticFeedback.selectionClick();recordError(questions[index],exercise.check(i));saveDraft();},child:Padding(padding:const EdgeInsets.all(20),child:Row(children:[Expanded(child:Text(exercise.options[i],style:TextStyle(fontSize:18,fontWeight:FontWeight.w600,color:correct||wrong?color:null))),if(correct||wrong)Icon(correct?Icons.check_circle:Icons.cancel,color:color)]))))));
 }),
 if(selected!=null)...[Text(exercise.explanation),const SizedBox(height:16),FilledButton(onPressed:()=>setState((){if(index+1==questions.length){finished=true;}else{index++;selected=null;}saveDraft();}),child:const Text('Davom etish'))]
 ]])));}
}

class ResourceTasks extends StatelessWidget {
 final int day;final String level;
 const ResourceTasks({super.key,required this.day,required this.level});
 @override Widget build(BuildContext context){
 final tasks=day==1?[
 ['Video: Meeting new people','Videoni ko‘ring, 3 ta salomlashish iborasini ovoz chiqarib takrorlang.','https://learnenglish.britishcouncil.org/free-resources/speaking/a1/meeting-new-people'],
 ['Listening: Meeting other students','Audioni tinglang, ismlarni yozing va saytdagi mashqlarni bajaring.','https://learnenglish.britishcouncil.org/free-resources/listening/a1/meeting-other-students']
 ]:day<=3?[
 ['VOA: boshlang‘ich kurs','Welcome yoki Hello, I am Anna darsini ko‘ring. Olmoshlar va am/is/are qatnashgan 5 ta gapni yozing.','https://learningenglish.voanews.com/p/5644.html']
 ]:<List<String>>[];
 if(tasks.isEmpty)return const SizedBox.shrink();
 return Card(child:ExpansionTile(leading:const Icon(Icons.ondemand_video),title:const Text('Video va uyga vazifa'),children:[for(final task in tasks) ListTile(title:Text(task[0]),subtitle:Text(task[1]),trailing:const Icon(Icons.open_in_new),onTap:() async {try{if(await launchUrl(Uri.parse(task[2]),mode:LaunchMode.externalApplication))return;}catch(_){}if(context.mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Havola ochilmadi. Internetni tekshiring.')));})]));
 }
}
