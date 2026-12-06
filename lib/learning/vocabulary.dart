import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
class VocabularyScreen extends StatefulWidget {
 const VocabularyScreen({super.key});
 @override State<VocabularyScreen> createState()=>_VocabularyScreenState();
}
class _VocabularyScreenState extends State<VocabularyScreen>{
 final tts=FlutterTts();
 final words=const [['Hello','Salom'],['Good morning','Xayrli tong'],['Thank you','Rahmat'],['Please','Iltimos'],['Water','Suv'],['Book','Kitob'],['School','Maktab'],['Friend','Do‘st'],['Family','Oila'],['Today','Bugun']];
 int index=0; bool revealed=false;
 Future<void> speak() async {await tts.setLanguage('en-US');await tts.setSpeechRate(0.4);await tts.speak(words[index][0]);}
 @override void dispose(){tts.stop();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Lug‘at')),body:SafeArea(child:Padding(padding:const EdgeInsets.all(24),child:Column(children:[
 LinearProgressIndicator(value:(index+1)/words.length),const SizedBox(height:12),Text('${index+1} / ${words.length}'),
 Expanded(child:Center(child:Card(child:InkWell(onTap:()=>setState(()=>revealed=!revealed),child:Container(width:double.infinity,padding:const EdgeInsets.all(32),child:Column(mainAxisSize:MainAxisSize.min,children:[Text(words[index][0],style:Theme.of(context).textTheme.headlineMedium),IconButton(onPressed:speak,icon:const Icon(Icons.volume_up_outlined)),Text(revealed?words[index][1]:'Tarjimani ko‘rish uchun bosing')])))))),
 Row(children:[Expanded(child:OutlinedButton(onPressed:index==0?null:()=>setState((){index--;revealed=false;}),child:const Text('Oldingi'))),const SizedBox(width:12),Expanded(child:FilledButton(onPressed:()=>setState((){index=(index+1)%words.length;revealed=false;}),child:const Text('Keyingi')))])
 ]))));
}
