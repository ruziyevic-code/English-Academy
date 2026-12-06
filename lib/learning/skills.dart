import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
class SkillsScreen extends StatefulWidget {
 final int skill;
 const SkillsScreen({super.key,required this.skill});
 @override State<SkillsScreen> createState()=>_SkillsScreenState();
}
class _SkillsScreenState extends State<SkillsScreen>{
 final tts=FlutterTts();
 final controller=TextEditingController();
 bool reveal=false;
 String feedback='';
 static const tasks=[
 ['Hello! My name is Ali. I am a student. I live in Uzbekistan.','Ali qayerda yashaydi?','Uzbekistan','O‘zingizni inglizcha tanishtiring.'],
 ['Sara gets up at seven. She eats breakfast and goes to school.','Sara soat nechada turadi?','seven','Ertalabki odatlaringizni yozing.'],
 ['Tom has a small garden. He grows tomatoes and carrots.','Tom nima yetishtiradi?','tomatoes','Sevimli mashg‘ulotingizni tasvirlang.'],
 ['The library opens at nine and closes at five.','Kutubxona qachon ochiladi?','nine','Kutubxona haqida uchta gap yozing.'],
 ['We travelled by train because it was cheaper than flying.','Ular qanday transportda sayohat qildi?','train','Sayohat haqida yozing.'],
 ['Although the weather was cold, the team continued working.','Ob-havo qanday edi?','cold','Although bilan gap tuzing.']
 ];
 int index=0;
 String get passage=>tasks[index][0];
 void next(){tts.stop();setState((){index=(index+1)%tasks.length;reveal=false;feedback='';controller.clear();});}
 @override void dispose(){controller.dispose();tts.stop();super.dispose();}
 Future<void> play() async {await tts.setLanguage('en-US');await tts.setSpeechRate(0.4);await tts.speak(passage);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(['Listening','Speaking','Reading','Writing'][widget.skill-2])),body:ListView(padding:const EdgeInsets.all(24),children:[
 Text('Mashq ${index+1} / ${tasks.length}'),const SizedBox(height:12),
 if(widget.skill==2||widget.skill==3) FilledButton.icon(onPressed:play,icon:const Icon(Icons.volume_up),label:const Text('Tinglash')),
 if(widget.skill!=2||reveal) Text(passage,style:Theme.of(context).textTheme.headlineSmall),
 if(widget.skill==2) TextButton(onPressed:()=>setState(()=>reveal=!reveal),child:const Text('Matnni ko‘rsatish')),
 if(widget.skill==3) const Text('Gaplarni ovoz chiqarib takrorlang. Avtomatik talaffuz baholash hali mavjud emas.'),
 if(widget.skill!=3)...[const SizedBox(height:20),Text(widget.skill==5?tasks[index][3]:tasks[index][1]),TextField(controller:controller,maxLines:3,decoration:const InputDecoration(border:OutlineInputBorder(),hintText:'Javobingiz')),FilledButton(onPressed:()=>setState(()=>feedback=widget.skill==5?(controller.text.trim().isEmpty?'Javob yozing.':'Matningiz yozildi. Imlo, grammatika va mazmunni mustaqil tekshiring. Avtomatik baholash mavjud emas.'):(controller.text.toLowerCase().contains(tasks[index][2].toLowerCase())?'To‘g‘ri!':'Javob: ${tasks[index][2]}.')),child:const Text('Tekshirish')),Text(feedback)],const SizedBox(height:20),OutlinedButton.icon(onPressed:next,icon:const Icon(Icons.arrow_forward),label:const Text('Keyingi mashq'))
 ]));
}
