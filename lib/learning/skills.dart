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
 int index=0;
 bool reveal=false;
 double speed=0.4;
 String feedback='';
 static const tasks=[
 ['Hello! My name is Ali. I am a student. I live in Uzbekistan.','Ali qayerda yashaydi?','Uzbekistan','O‘zingizni inglizcha tanishtiring.'],
 ['Sara gets up at seven. She eats breakfast and goes to school.','Sara soat nechada turadi?','seven','Ertalabki odatlaringizni yozing.'],
 ['Tom has a small garden. He grows tomatoes and carrots.','Tom nima yetishtiradi?','tomatoes','Sevimli mashg‘ulotingizni tasvirlang.'],
 ['The library opens at nine and closes at five.','Kutubxona qachon ochiladi?','nine','Kutubxona haqida uchta gap yozing.'],
 ['We travelled by train because it was cheaper than flying.','Ular qanday transportda sayohat qildi?','train','Sayohat haqida yozing.'],
 ['Although the weather was cold, the team continued working.','Ob-havo qanday edi?','cold','Although bilan gap tuzing.'],
 ["The next bus leaves at half past eight from platform three.","Avtobus qaysi platformadan jo‘naydi?","three","Avtobus jadvalini tasvirlang."],
 ["I ordered soup, but the waiter brought a salad.","Mijoz nima buyurtma qildi?","soup","Restoranda buyurtma yozing."],
 ["Please return the books by Friday afternoon.","Kitoblarni qaysi kuni qaytarish kerak?","Friday","Muloyim eslatma yozing."],
 ["The meeting has moved from Monday to Wednesday.","Uchrashuv qaysi kunga ko‘chirildi?","Wednesday","Uchrashuv vaqtini o‘zgartirish haqida xabar yozing."],
 ["Maya missed her train because the taxi arrived late.","Qaysi transportga kechikdi?","train","Kechikish sababini tushuntiring."],
 ["The museum is free for children under twelve.","Bolalar uchun kirish necha yoshgacha bepul?","twelve","Muzey haqida e’lon yozing."],
 ["Our team finished the project two days before the deadline.","Muddatdan necha kun oldin tugatishdi?","two","Loyiha natijasini tasvirlang."],
 ["The speaker argues that public transport can reduce traffic congestion.","Qaysi transport turi tirbandlikni kamaytirishi mumkin?","public transport","Jamoat transporti haqida fikr bildiring."],
 ["The study found an association, but it did not establish causation.","Tadqiqot nimani isbotlamadi?","causation","Bog‘liqlik va sababiyat farqini tushuntiring."],
 ["Despite rising costs, the company maintained its investment in training.","Kompaniya nimaga sarmoyani saqlab qoldi?","training","Xodimlar ta’limi haqida fikr yozing."],
 ["The workshop starts at ten, but registration opens thirty minutes earlier.","Ro‘yxatdan o‘tish necha daqiqa oldin boshlanadi?","thirty","Seminar jadvalini yozing."],
 ["The package was delivered to the wrong address.","Jo‘natma qayerga yetkazildi?","wrong address","Yetkazib berish haqida shikoyat yozing."],
 ["Students can borrow up to four books at a time.","Bir vaqtda nechta kitob olish mumkin?","four","Kutubxona qoidalarini yozing."],
 ["The forecast predicts heavy rain in the afternoon.","Qachon kuchli yomg‘ir kutilmoqda?","afternoon","Ob-havo haqida xabar yozing."],
 ["The survey included residents from three different regions.","So‘rov nechta hududni qamrab oldi?","three","So‘rov natijasini tasvirlang."],
 ["The lecturer distinguished between short-term memory and long-term memory.","Qisqa muddatli xotira nimadan farqlandi?","long-term memory","Xotira haqida qisqa izoh yozing."],
 ["The proposal was rejected because the evidence was insufficient.","Nima yetarli emas edi?","evidence","Qarorni asoslang."],
 ["The researchers recommended further investigation before drawing firm conclusions.","Tadqiqotchilar nimani tavsiya qildi?","further investigation","Ehtiyotkor xulosa yozing."]
 ];
 String normalizeAnswer(String value)=>value.toLowerCase().trim().replaceAll(RegExp(r'[.!?,]+$'),'').trim().replaceAll(RegExp(r'\s+'),' ');
 String get passage=>tasks[index][0];
 void next(){tts.stop();setState((){index=(index+1)%tasks.length;reveal=false;feedback='';controller.clear();});}
 @override void dispose(){controller.dispose();tts.stop();super.dispose();}
 Future<void> play() async {await tts.setLanguage('en-US');await tts.setSpeechRate(speed);await tts.speak(passage);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(['Listening','Speaking','Reading','Writing'][widget.skill-2])),body:ListView(padding:const EdgeInsets.all(24),children:[
 Text('Mashq ${index+1} / ${tasks.length}'),const SizedBox(height:12),
 if(widget.skill==2||widget.skill==3) FilledButton.icon(onPressed:play,icon:const Icon(Icons.volume_up),label:const Text('Tinglash')),
 if(widget.skill!=2||reveal) Text(passage,style:Theme.of(context).textTheme.headlineSmall),
 if(widget.skill==2||widget.skill==3) Row(children:[const Text('Tezlik'),Expanded(child:Slider(value:speed,min:0.25,max:0.65,divisions:4,onChanged:(v)=>setState(()=>speed=v)))]),
 if(widget.skill==2) TextButton(onPressed:()=>setState(()=>reveal=!reveal),child:const Text('Matnni ko‘rsatish')),
 if(widget.skill==3) const Text('Gaplarni ovoz chiqarib takrorlang. Avtomatik talaffuz baholash hali mavjud emas.'),
 if(widget.skill!=3)...[const SizedBox(height:20),Text(widget.skill==5?tasks[index][3]:tasks[index][1]),TextField(controller:controller,maxLines:3,decoration:const InputDecoration(border:OutlineInputBorder(),hintText:'Qisqa javobingiz (inglizcha)')),FilledButton(onPressed:()=>setState(()=>feedback=widget.skill==5?(controller.text.trim().isEmpty?'Javob yozing.':'Matningiz yozildi. Imlo, grammatika va mazmunni mustaqil tekshiring. Avtomatik baholash mavjud emas.'):(normalizeAnswer(controller.text)==normalizeAnswer(tasks[index][2])?'To‘g‘ri!':'Javob: ${tasks[index][2]}.')),child:const Text('Tekshirish')),Text(feedback)],const SizedBox(height:20),OutlinedButton.icon(onPressed:next,icon:const Icon(Icons.arrow_forward),label:const Text('Keyingi mashq'))
 ]));
}
),'').trim().replaceAll(RegExp(r'\s+'),' ');
 int index=0;
 String get passage=>tasks[index][0];
 void next(){tts.stop();setState((){index=(index+1)%tasks.length;reveal=false;feedback='';controller.clear();});}
 @override void dispose(){controller.dispose();tts.stop();super.dispose();}
 Future<void> play() async {await tts.setLanguage('en-US');await tts.setSpeechRate(speed);await tts.speak(passage);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(['Listening','Speaking','Reading','Writing'][widget.skill-2])),body:ListView(padding:const EdgeInsets.all(24),children:[
 Text('Mashq ${index+1} / ${tasks.length}'),const SizedBox(height:12),
 if(widget.skill==2||widget.skill==3) FilledButton.icon(onPressed:play,icon:const Icon(Icons.volume_up),label:const Text('Tinglash')),
 if(widget.skill!=2||reveal) Text(passage,style:Theme.of(context).textTheme.headlineSmall),
 if(widget.skill==2||widget.skill==3) Row(children:[const Text('Tezlik'),Expanded(child:Slider(value:speed,min:0.25,max:0.65,divisions:4,onChanged:(v)=>setState(()=>speed=v)))]),
 if(widget.skill==2) TextButton(onPressed:()=>setState(()=>reveal=!reveal),child:const Text('Matnni ko‘rsatish')),
 if(widget.skill==3) const Text('Gaplarni ovoz chiqarib takrorlang. Avtomatik talaffuz baholash hali mavjud emas.'),
 if(widget.skill!=3)...[const SizedBox(height:20),Text(widget.skill==5?tasks[index][3]:tasks[index][1]),TextField(controller:controller,maxLines:3,decoration:const InputDecoration(border:OutlineInputBorder(),hintText:'Javobingiz')),FilledButton(onPressed:()=>setState(()=>feedback=widget.skill==5?(controller.text.trim().isEmpty?'Javob yozing.':'Matningiz yozildi. Imlo, grammatika va mazmunni mustaqil tekshiring. Avtomatik baholash mavjud emas.'):(normalizeAnswer(controller.text)==normalizeAnswer(tasks[index][2])?'To‘g‘ri!':'Javob: ${tasks[index][2]}.')),child:const Text('Tekshirish')),Text(feedback)],const SizedBox(height:20),OutlinedButton.icon(onPressed:next,icon:const Icon(Icons.arrow_forward),label:const Text('Keyingi mashq'))
 ]));
}
