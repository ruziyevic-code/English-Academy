import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
class VocabularyScreen extends StatefulWidget {
 const VocabularyScreen({super.key});
 @override State<VocabularyScreen> createState()=>_VocabularyScreenState();
}
class _VocabularyScreenState extends State<VocabularyScreen>{
 final tts=FlutterTts();
 final words=<List<String>>[['Hello','Salom'],['Good morning','Xayrli tong'],['Thank you','Rahmat'],['Please','Iltimos'],['Water','Suv'],['Book','Kitob'],['School','Maktab'],['Friend','Do‘st'],['Family','Oila'],['Today','Bugun'],["Mother","Ona"],["Father","Ota"],["Brother","Aka yoki uka"],["Sister","Opa yoki singil"],["House","Uy"],["Room","Xona"],["Door","Eshik"],["Window","Deraza"],["Chair","Stul"],["Table","Stol"],["Bread","Non"],["Milk","Sut"],["Apple","Olma"],["Rice","Guruch"],["Tea","Choy"],["Breakfast","Nonushta"],["Lunch","Tushlik"],["Dinner","Kechki ovqat"],["Morning","Tong"],["Evening","Kechqurun"],["Tomorrow","Ertaga"],["Yesterday","Kecha"],["Monday","Dushanba"],["Tuesday","Seshanba"],["Wednesday","Chorshanba"],["Thursday","Payshanba"],["Friday","Juma"],["Saturday","Shanba"],["Sunday","Yakshanba"],["Read","O‘qimoq"],["Write","Yozmoq"],["Listen","Tinglamoq"],["Speak","Gapirmoq"],["Learn","O‘rganmoq"],["Understand","Tushunmoq"],["Remember","Eslamoq"],["Question","Savol"],["Answer","Javob"],["Work","Ishlamoq"],["Travel","Sayohat qilmoq"],["Station","Bekat"],["Ticket","Chipta"],["Shop","Do‘kon"],["Price","Narx"],["Weather","Ob-havo"],["Rain","Yomg‘ir"],["Sunny","Quyoshli"],["Happy","Xursand"],["Tired","Charchagan"],["Important","Muhim"],["Improve","Yaxshilamoq"],["Evidence","Dalil"],["However","Biroq"],["Therefore","Shuning uchun"],["Although","Garchi"],["Opportunity","Imkoniyat"],["Knowledge","Bilim"],["Experience","Tajriba"],["Decision","Qaror"],["Success","Muvaffaqiyat"]];
 int index=0; bool revealed=false;
 void shuffleWords(){tts.stop();setState((){words.shuffle();index=0;revealed=false;});}
 Future<void> speak() async {await tts.setLanguage('en-US');await tts.setSpeechRate(0.4);await tts.speak(words[index][0]);}
 @override void dispose(){tts.stop();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Lug‘at'),actions:[IconButton(tooltip:'Aralashtirish',onPressed:shuffleWords,icon:const Icon(Icons.shuffle))]),body:SafeArea(child:Padding(padding:const EdgeInsets.all(24),child:Column(children:[
 LinearProgressIndicator(value:(index+1)/words.length),const SizedBox(height:12),Text('${index+1} / ${words.length}'),
 Expanded(child:Center(child:Card(child:InkWell(onTap:()=>setState(()=>revealed=!revealed),child:Container(width:double.infinity,padding:const EdgeInsets.all(32),child:Column(mainAxisSize:MainAxisSize.min,children:[Text(words[index][0],style:Theme.of(context).textTheme.headlineMedium),IconButton(onPressed:speak,icon:const Icon(Icons.volume_up_outlined)),Text(revealed?words[index][1]:'Tarjimani ko‘rish uchun bosing')])))))),
 Row(children:[Expanded(child:OutlinedButton(onPressed:index==0?null:()=>setState((){index--;revealed=false;}),child:const Text('Oldingi'))),const SizedBox(width:12),Expanded(child:FilledButton(onPressed:()=>setState((){index=(index+1)%words.length;revealed=false;}),child:const Text('Keyingi')))])
 ]))));
}
