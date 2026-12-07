import '../features/vocabulary/data/dictionary_service.dart';
import '../features/vocabulary/domain/sm2.dart';
import '../features/vocabulary/domain/review_state.dart';
import '../features/vocabulary/data/review_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
class VocabularyScreen extends StatefulWidget {
 const VocabularyScreen({super.key});
 @override State<VocabularyScreen> createState()=>_VocabularyScreenState();
}
class _VocabularyScreenState extends State<VocabularyScreen>{
 final tts=FlutterTts();
 final words=<List<String>>[['Hello','Salom'],['Good morning','Xayrli tong'],['Thank you','Rahmat'],['Please','Iltimos'],['Water','Suv'],['Book','Kitob'],['School','Maktab'],['Friend','Do‘st'],['Family','Oila'],['Today','Bugun'],["Mother","Ona"],["Father","Ota"],["Brother","Aka yoki uka"],["Sister","Opa yoki singil"],["House","Uy"],["Room","Xona"],["Door","Eshik"],["Window","Deraza"],["Chair","Stul"],["Table","Stol"],["Bread","Non"],["Milk","Sut"],["Apple","Olma"],["Rice","Guruch"],["Tea","Choy"],["Breakfast","Nonushta"],["Lunch","Tushlik"],["Dinner","Kechki ovqat"],["Morning","Tong"],["Evening","Kechqurun"],["Tomorrow","Ertaga"],["Yesterday","Kecha"],["Monday","Dushanba"],["Tuesday","Seshanba"],["Wednesday","Chorshanba"],["Thursday","Payshanba"],["Friday","Juma"],["Saturday","Shanba"],["Sunday","Yakshanba"],["Read","O‘qimoq"],["Write","Yozmoq"],["Listen","Tinglamoq"],["Speak","Gapirmoq"],["Learn","O‘rganmoq"],["Understand","Tushunmoq"],["Remember","Eslamoq"],["Question","Savol"],["Answer","Javob"],["Work","Ishlamoq"],["Travel","Sayohat qilmoq"],["Station","Bekat"],["Ticket","Chipta"],["Shop","Do‘kon"],["Price","Narx"],["Weather","Ob-havo"],["Rain","Yomg‘ir"],["Sunny","Quyoshli"],["Happy","Xursand"],["Tired","Charchagan"],["Important","Muhim"],["Improve","Yaxshilamoq"],["Evidence","Dalil"],["However","Biroq"],["Therefore","Shuning uchun"],["Although","Garchi"],["Opportunity","Imkoniyat"],["Knowledge","Bilim"],["Experience","Tajriba"],["Decision","Qaror"],["Success","Muvaffaqiyat"],["Appointment","Belgilangan uchrashuv"],["Advice","Maslahat"],["Journey","Safar"],["Borrow","Qarzga olmoq"],["Lend","Qarzga bermoq"],["Choose","Tanlamoq"],["Explain","Tushuntirmoq"],["Describe","Tasvirlamoq"],["Compare","Taqqoslamoq"],["Agree","Rozi bo‘lmoq"],["Suggest","Taklif qilmoq"],["Prepare","Tayyorlamoq"],["Available","Mavjud"],["Convenient","Qulay"],["Affordable","Hamyonbop"],["Reliable","Ishonchli"],["Deadline","Oxirgi muddat"],["Request","So‘rov"],["Reply","Javob bermoq"],["Receive","Qabul qilmoq"],["Deliver","Yetkazmoq"],["Achieve","Erishmoq"],["Avoid","Chetlanmoq"],["Consider","Ko‘rib chiqmoq"],["Develop","Rivojlantirmoq"],["Support","Qo‘llab-quvvatlamoq"],["Challenge","Qiyinchilik"],["Solution","Yechim"],["Benefit","Foyda"],["Purpose","Maqsad"],["Reason","Sabab"],["Result","Natija"],["Research","Tadqiqot"],["Approach","Yondashuv"],["Effective","Samarali"],["Accurate","Aniq"],["Relevant","Aloqador"],["Require","Talab qilmoq"],["Increase","Oshirmoq"],["Reduce","Kamaytirmoq"],["Assess","Baholamoq"],["Assume","Faraz qilmoq"],["Claim","Da’vo qilmoq"],["Conclude","Xulosa qilmoq"],["Confirm","Tasdiqlamoq"],["Contrast","Qarama-qarshi qo‘ymoq"],["Define","Ta’riflamoq"],["Demonstrate","Ko‘rsatib bermoq"],["Distinguish","Farqlamoq"],["Estimate","Taxminiy hisoblamoq"],["Evaluate","Baholamoq"],["Identify","Aniqlamoq"],["Indicate","Ko‘rsatmoq"],["Interpret","Talqin qilmoq"],["Justify","Asoslamoq"],["Maintain","Saqlab turmoq"],["Obtain","Qo‘lga kiritmoq"],["Predict","Bashorat qilmoq"],["Recognise","Tanimoq"],["Reflect","Mulohaza yuritmoq"],["Respond","Javob bermoq"],["Summarise","Qisqacha bayon qilmoq"],["Significant","Ahamiyatli"],["Consistent","Izchil"],["Flexible","Moslashuvchan"],["Complex","Murakkab"],["Essential","Zarur"],["Independent","Mustaqil"],["Alternative","Muqobil"],["Outcome","Yakuniy natija"],["Open","Ochmoq"],["Close","Yopmoq"],["Start","Boshlamoq"],["Finish","Tugatmoq"],["Wait","Kutmoq"],["Need","Kerak bo‘lmoq"],["Want","Xohlamoq"],["Help","Yordam bermoq"],["Find","Topmoq"],["Bring","Olib kelmoq"],["Buy","Sotib olmoq"],["Sell","Sotmoq"],["Pay","To‘lamoq"],["Cheap","Arzon"],["Expensive","Qimmat"],["Early","Erta"],["Late","Kech"],["Near","Yaqin"],["Far","Uzoq"],["Usually","Odatda"],["Schedule","Jadval"],["Receipt","To‘lov cheki"],["Refund","Pulni qaytarish"],["Luggage","Yuk"],["Accommodation","Turar joy"],["Departure","Jo‘nash"],["Arrival","Yetib kelish"],["Delay","Kechikish"],["Reservation","Band qilish"],["Direction","Yo‘nalish"],["Neighbourhood","Mahalla"],["Equipment","Jihoz"],["Requirement","Talab"],["Application","Ariza"],["Interview","Suhbat"],["Responsibility","Mas’uliyat"],["Achievement","Yutuq"],["Progress","Taraqqiyot"],["Confidence","Ishonch"],["Effort","Sa’y-harakat"],["Analyse","Tahlil qilmoq"],["Implication","Kelib chiqadigan oqibat"],["Constraint","Cheklov"],["Hypothesis","Ilmiy faraz"],["Variable","O‘zgaruvchi"],["Correlation","O‘zaro bog‘liqlik"],["Causation","Sababiy bog‘lanish"],["Ambiguous","Noaniq"],["Substantial","Salmoqli"],["Coherent","Mantiqan izchil"],["Feasible","Amalga oshirish mumkin bo‘lgan"],["Perspective","Nuqtai nazar"],["Nevertheless","Shunga qaramay"],["Furthermore","Bundan tashqari"],["Consequently","Natijada"],["Underlying","Asosida yotgan"],["Contradict","Zid kelmoq"],["Sustainable","Barqaror"],["Allocate","Ajratmoq"],["Synthesis","Birlashtirib umumlashtirish"]];
 int index=0; bool revealed=false, loading=true, saving=false;
 final store=ReviewStore();
 Map<String,ReviewState> states={};
 String get wordId=>words[index][0].toLowerCase();
 @override void initState(){super.initState();loadReviews();}
 Future<void> loadReviews() async {
 try{final data=await store.load();if(mounted)setState((){states=data;loading=false;});}
 catch(e){if(mounted){setState(()=>loading=false);ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Takrorlash ma’lumotlarini o‘qib bo‘lmadi.')));}}
 }
 int get dueCount=>words.where((w)=>!(states[w[0].toLowerCase()]?.dueAt.isAfter(DateTime.now())??false)).length;
 void nextDue(){for(int offset=1;offset<=words.length;offset++){final candidate=(index+offset)%words.length;if(!(states[words[candidate][0].toLowerCase()]?.dueAt.isAfter(DateTime.now())??false)){index=candidate;break;}}revealed=false;}
 Future<void> rate(ReviewRating rating) async {
 if(saving||loading||!revealed)return;
 setState(()=>saving=true);
 final now=DateTime.now();final id=wordId;
 final updated={...states,id:const Sm2().schedule(states[id]??ReviewState(wordId:id,dueAt:now),rating,now)};
 try{await store.save(updated);if(mounted)setState((){states=updated;nextDue();});}
 catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Natijani saqlab bo‘lmadi. Qayta urinib ko‘ring.')));}
 finally{if(mounted)setState(()=>saving=false);}
 }

 void shuffleWords(){tts.stop();setState((){words.shuffle();index=0;revealed=false;});}
 Future<void> speak() async {await tts.setLanguage('en-US');await tts.setSpeechRate(0.4);await tts.speak(words[index][0]);}
 Future<void> showDefinition() async {
 final word=words[index][0];
 final future=DictionaryService().lookup(word);
 await showModalBottomSheet<void>(context:context,showDragHandle:true,builder:(context)=>SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.all(24),child:FutureBuilder<DictionaryEntry?>(future:future,builder:(context,snapshot){
 if(snapshot.connectionState!=ConnectionState.done)return const Center(child:CircularProgressIndicator());
 final entry=snapshot.data;
 return Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[Text(word,style:Theme.of(context).textTheme.headlineSmall),const SizedBox(height:12),if(snapshot.hasError)const Text('Lug‘atga ulanib bo‘lmadi. Internetni tekshiring.') else if(entry==null)const Text('Bu so‘z uchun ta’rif topilmadi.') else ...[if(entry.phonetic.isNotEmpty)Text(entry.phonetic),const SizedBox(height:8),Text(entry.definition),if(entry.example.isNotEmpty)...[const SizedBox(height:12),Text(entry.example,style:const TextStyle(fontStyle:FontStyle.italic))]],const SizedBox(height:12),const Text('Manba: Free Dictionary API')]);
 }))));
 }
 @override void dispose(){tts.stop();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Lug‘at'),actions:[IconButton(tooltip:'Aralashtirish',onPressed:saving||loading?null:shuffleWords,icon:const Icon(Icons.shuffle))]),body:SafeArea(child:Padding(padding:const EdgeInsets.all(24),child:Column(children:[
 LinearProgressIndicator(value:(index+1)/words.length),const SizedBox(height:12),Text('${index+1} / ${words.length}'),Text('Takrorlashga tayyor: $dueCount'),
 Expanded(child:Center(child:Card(child:InkWell(onTap:()=>setState(()=>revealed=!revealed),child:Container(width:double.infinity,padding:const EdgeInsets.all(32),child:Column(mainAxisSize:MainAxisSize.min,children:[Text(words[index][0],style:Theme.of(context).textTheme.headlineMedium),IconButton(onPressed:speak,icon:const Icon(Icons.volume_up_outlined)),TextButton.icon(onPressed:showDefinition,icon:const Icon(Icons.menu_book_outlined),label:const Text('IPA va ta’rif')),Text(revealed?words[index][1]:'Tarjimani ko‘rish uchun bosing')])))))),
 if(revealed) Wrap(spacing:8,runSpacing:4,children:[for(final rating in ReviewRating.values) OutlinedButton(onPressed:saving||loading?null:()=>rate(rating),child:Text(rating.name))]),
 Row(children:[Expanded(child:OutlinedButton(onPressed:index==0||saving?null:()=>setState((){index--;revealed=false;}),child:const Text('Oldingi'))),const SizedBox(width:12),Expanded(child:FilledButton(onPressed:saving?null:()=>setState((){index=(index+1)%words.length;revealed=false;}),child:const Text('Keyingi')))])
 ]))));
}
