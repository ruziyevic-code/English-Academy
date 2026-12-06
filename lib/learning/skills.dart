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
 static const passage='Hello! My name is Ali. I am a student. I live in Uzbekistan.';
 @override void dispose(){controller.dispose();tts.stop();super.dispose();}
 Future<void> play() async {await tts.setLanguage('en-US');await tts.setSpeechRate(0.4);await tts.speak(passage);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(['Listening','Speaking','Reading','Writing'][widget.skill-2])),body:ListView(padding:const EdgeInsets.all(24),children:[
 if(widget.skill==2||widget.skill==3) FilledButton.icon(onPressed:play,icon:const Icon(Icons.volume_up),label:const Text('Tinglash')),
 if(widget.skill!=2||reveal) Text(passage,style:Theme.of(context).textTheme.headlineSmall),
 if(widget.skill==2) TextButton(onPressed:()=>setState(()=>reveal=!reveal),child:const Text('Matnni ko‘rsatish')),
 if(widget.skill==3) const Text('Gaplarni ovoz chiqarib takrorlang. Avtomatik talaffuz baholash hali mavjud emas.'),
 if(widget.skill!=3)...[const SizedBox(height:20),Text(widget.skill==5?'O‘zingizni inglizcha tanishtiring.':'Ali qayerda yashaydi?'),TextField(controller:controller,maxLines:3,decoration:const InputDecoration(border:OutlineInputBorder(),hintText:'Javobingiz')),FilledButton(onPressed:()=>setState(()=>feedback=widget.skill==5?(controller.text.trim().isEmpty?'Javob yozing.':'Namuna: My name is Ali. I am a student. Javobingizni namuna bilan solishtiring.'):(controller.text.toLowerCase().contains('uzbekistan')?'To‘g‘ri!':'Javob: Uzbekistan.')),child:const Text('Tekshirish')),Text(feedback)]
 ]));
}
