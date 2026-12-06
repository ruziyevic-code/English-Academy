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
 ["The researchers recommended further investigation before drawing firm conclusions.","Tadqiqotchilar nimani tavsiya qildi?","further investigation","Ehtiyotkor xulosa yozing."],
 ["The pharmacy closes at six on Sundays.","Dorixona yakshanba kuni nechada yopiladi?","six","Dorixona ish vaqtini yozing."],
 ["Nina chose the smaller apartment because it was closer to work.","Nina nima uchun kichikroq uyni tanladi?","closer to work","Ikki uyni taqqoslang."],
 ["The flight was delayed by two hours due to fog.","Parvoz necha soatga kechikdi?","two","Kechikish haqida xabar yozing."],
 ["The community garden provides fresh vegetables for local families.","Bog‘ oilalarga nima beradi?","fresh vegetables","Mahalliy loyiha haqida yozing."],
 ["Although demand increased, production remained stable.","Nima o‘zgarmadi?","production","Iqtisodiy o‘zgarishni tasvirlang."],
 ["The author questions whether technology alone can solve educational inequality.","Muallif qaysi muammoni tilga oladi?","educational inequality","Texnologiya va ta’lim haqida fikr yozing."],
 ["The lecture will take place in Room 14 rather than Room 40. Participants should arrive fifteen minutes early.","Ma’ruza qaysi xonada bo‘ladi?","14","Speaking Part 1: Describe your usual study routine and explain why it works for you."],
 ["The number of visitors rose from 200 to 350 between January and March, then remained unchanged in April.","Aprelda tashrifchilar soni qancha edi?","350","Academic Writing Task 1: Summarise these figures and identify the main trend. Write at least 150 words."],
 ["Some researchers argue that remote work reduces commuting time, but its effect on productivity varies across occupations.","Qaysi natija kasblarga qarab farqlanadi?","productivity","Writing Task 2: Some people prefer working from home. Discuss advantages and disadvantages and give your opinion. Write at least 250 words."],
 ["The study found an association between regular reading and vocabulary growth. However, it did not establish a causal relationship.","Tadqiqot qanday bog‘liqlikni isbotlamadi?","causal relationship","Speaking Part 3: How might schools encourage independent reading? Give reasons and examples."],
 ["The museum offers free admission on weekdays, except during special exhibitions.","Qachon bepul kirish qoidasiga istisno mavjud?","special exhibitions","Speaking Part 2: Describe a place you enjoyed visiting. Explain where it was, what you did and why you remember it."],
 ["My sister works in a hospital. She starts at eight.","U qayerda ishlaydi?","hospital","Oila a’zongizning ishini tasvirlang."],
 ["I'd like two tickets for the evening show, please.","Nechta chipta so‘raldi?","two","Chipta sotib olish dialogini yozing."],
 ["The blue jacket costs twenty pounds, but the black one costs thirty.","Ko‘k kurtka qancha turadi?","twenty","Narxlarni taqqoslang."],
 ["Please leave your bags at reception before entering the gallery.","Sumkalarni qayerda qoldirish kerak?","reception","Muzey qoidalarini yozing."],
 ["Our appointment has been moved to Thursday at half past two.","Uchrashuv qaysi kunga ko‘chirildi?","Thursday","Uchrashuv haqida xabar yozing."],
 ["Passengers travelling to Oxford should use platform six instead of platform two.","Oxford uchun qaysi platforma kerak?","six","Bekat e’lonini yozing."],
 ["The course fee includes materials but does not cover accommodation.","To‘lov nimani qoplamaydi?","accommodation","Kurs haqida so‘rov yozing."],
 ["The speaker recommends taking short notes rather than copying every sentence.","Notiq nimani tavsiya qiladi?","short notes","Konspekt olish usulini tushuntiring."],
 ["Although the initial results were promising, the sample was too small to support a general conclusion.","Tadqiqotning asosiy cheklovi nima edi?","small sample","Tadqiqot cheklovlarini muhokama qiling."],
 ["The committee postponed its decision until independent experts had reviewed the evidence.","Qaror qabul qilishdan oldin kimlar dalillarni ko‘rib chiqishi kerak?","independent experts","Qaror qabul qilish jarayonini tasvirlang."],
 ["Anna lives near her school. She walks there every morning with her brother.","Anna maktabga qanday boradi?","on foot","Kundalik yo‘lingizni tasvirlang."],
 ["The library opens at nine and closes at six. It is closed on Sundays.","Kutubxona qaysi kuni yopiq?","Sunday","Kutubxona ish jadvalini yozing."],
 ["Sam ordered a green shirt online, but received a white one. He contacted the shop to request an exchange.","Sam nima so‘radi?","an exchange","Do‘konga xat yozing."],
 ["The community garden provides vegetables for local families. Volunteers also teach children how plants grow.","Ko‘ngillilar bolalarga nimani o‘rgatadi?","how plants grow","Mahalliy bog‘ haqida yozing."],
 ["Maya missed the bus because her alarm did not ring. Rather than cancel her appointment, she took a taxi.","Maya uchrashuvga qanday transportda bordi?","taxi","Kechikish haqida hikoya yozing."],
 ["The town introduced bicycle lanes to reduce traffic. After six months, more residents were cycling, although congestion remained a problem.","Qaysi muammo saqlanib qoldi?","congestion","Transport siyosatini muhokama qiling."],
 ["A small company tested flexible working hours. Employees reported greater satisfaction, but managers noted difficulties arranging meetings.","Rahbarlar qanday qiyinchilikni qayd etdi?","arranging meetings","Moslashuvchan ish jadvalini baholang."],
 ["Urban trees provide shade and can reduce local temperatures. Their benefits depend partly on species, location and maintenance.","Daraxtlarning foydasi nimaga bog‘liq? Matndan uchta omilni yozing.","species, location and maintenance","Shahar daraxtlarining foydasini tushuntiring."],
 ["A survey found that students who used practice tests remembered more material. Because participants chose their own study methods, the findings cannot establish causation.","Nima sababiy bog‘lanishni isbotlashga to‘sqinlik qildi?","participants chose their own study methods","Tadqiqot usulini tanqidiy baholang."],
 ["The author acknowledges the convenience of digital archives but argues that preservation requires more than digitisation. File formats become obsolete, and long-term access depends on active maintenance.","Muallif fikricha uzoq muddatli foydalanish nimaga bog‘liq?","active maintenance","Matnning asosiy fikrini umumlashtiring."]
 ];
 String normalizeAnswer(String value)=>value.toLowerCase().trim().replaceAll(RegExp(r'[.!?,]+$'),'').trim().replaceAll(RegExp(r'\s+'),' ');
 String writingFeedback(String input){
 final s=input.trim();
 if(s.isEmpty)return 'Avval javob yozing.';
 final notes=<String>[];
 if(RegExp(r'^[a-z]').hasMatch(s))notes.add('Gapni bosh harf bilan boshlang.');
 if(!RegExp(r'[.!?]$').hasMatch(s))notes.add('Gap oxiriga tinish belgisi qo‘ying.');
 if(RegExp(r'\bi\b').hasMatch(s))notes.add('I olmoshini bosh harf bilan yozing.');
 if(RegExp(r' {2,}').hasMatch(s))notes.add('Ortiqcha bo‘sh joylarni olib tashlang.');
 if(RegExp(r'\b(I|you|we|they) is\b',caseSensitive:false).hasMatch(s))notes.add('I bilan am, you/we/they bilan are ishlatiladi.');
 if(RegExp(r'\b(he|she|it) are\b',caseSensitive:false).hasMatch(s))notes.add('He/she/it bilan is ishlatiladi.');
 if(RegExp(r'\b(he|she|it) (go|work|like|play|have)\b',caseSensitive:false).hasMatch(s))notes.add('Present Simple tasdiq gapida he/she/it bilan fe’l shaklini tekshiring: goes, works, likes, plays, has.');
 if(RegExp(r'\b(you|we|they) am\b',caseSensitive:false).hasMatch(s))notes.add('You/we/they bilan are ishlatiladi.');
 if(RegExp(r'\bI are\b',caseSensitive:false).hasMatch(s))notes.add('I bilan am ishlatiladi.');
 final count=RegExp(r"[A-Za-z]+(?:['-][A-Za-z]+)*").allMatches(s).length;
 final prompt=tasks[index][3];
 if(prompt.contains('at least 150 words')&&count<150)notes.add('Task 1: kamida 150 so‘z yozing.');
 if(prompt.contains('at least 250 words')&&count<250)notes.add('Task 2: kamida 250 so‘z yozing.');
 return 'So‘zlar soni: $count\n'+(notes.isEmpty?'Asosiy qoidalarda xato topilmadi.':notes.join('\n'))+'\nBu cheklangan offline tekshiruv; mazmun va barcha grammatik xatolar baholanmaydi.';
 }
 String get passage=>tasks[index][0];
 void next(){tts.stop();setState((){index=(index+1)%tasks.length;reveal=false;feedback='';controller.clear();});}
 @override void dispose(){controller.dispose();tts.stop();super.dispose();}
 Future<void> play() async {
 try {
 final available=await tts.isLanguageAvailable('en-US');
 if(available!=true)throw StateError('English voice unavailable');
 await tts.setLanguage('en-US');
 await tts.setSpeechRate(speed);
 final result=await tts.speak(passage);
 if(result!=1)throw StateError('Speech unavailable');
 }catch(_){
 if(!mounted)return;
 setState(()=>reveal=true);
 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Ovoz mavjud emas. Telefonning matnni ovozga aylantirish sozlamalarida inglizcha offline ovozni o‘rnating. Hozir matndan foydalanishingiz mumkin.')));
 }
 }
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(['Listening','Speaking','Reading','Writing'][widget.skill-2])),body:ListView(padding:const EdgeInsets.all(24),children:[
 Text('Mashq ${index+1} / ${tasks.length}'),const SizedBox(height:12),
 if(widget.skill==2||widget.skill==3) const Text('Internetsiz audio uchun telefonda inglizcha offline ovoz o‘rnatilgan bo‘lishi kerak.'),
 if(widget.skill==2||widget.skill==3) FilledButton.icon(onPressed:play,icon:const Icon(Icons.volume_up),label:const Text('Tinglash')),
 if(widget.skill!=2||reveal) Text(passage,style:Theme.of(context).textTheme.headlineSmall),
 if(widget.skill==2||widget.skill==3) Row(children:[const Text('Tezlik'),Expanded(child:Slider(value:speed,min:0.25,max:0.65,divisions:4,onChanged:(v)=>setState(()=>speed=v)))]),
 if(widget.skill==2) TextButton.icon(onPressed:()=>setState(()=>reveal=!reveal),icon:Icon(reveal?Icons.visibility_off:Icons.visibility),label:Text(reveal?'Matnni yashirish':'Matnni ko‘rsatish')),
 if(widget.skill==2) const Text('Avval matnni ko‘rmasdan tinglang, javob yozing, so‘ng matn bilan solishtiring.'),
 if(widget.skill==3) const Text('Gaplarni ovoz chiqarib takrorlang. Avtomatik talaffuz baholash hali mavjud emas.'),
 if(widget.skill==4) const Padding(padding:EdgeInsets.symmetric(vertical:12),child:Text('Avval asosiy fikrni aniqlang. Keyin savolga tegishli dalilni matndan toping. Javobni inglizcha yozing.')),
 if(widget.skill!=3)...[const SizedBox(height:20),Text(widget.skill==5?tasks[index][3]:tasks[index][1]),TextField(controller:controller,minLines:3,maxLines:widget.skill==5?12:3,decoration:const InputDecoration(border:OutlineInputBorder(),hintText:'Qisqa javobingiz (inglizcha)')),FilledButton(onPressed:()=>setState(()=>feedback=widget.skill==5?writingFeedback(controller.text):(normalizeAnswer(controller.text)==normalizeAnswer(tasks[index][2])?'To‘g‘ri!':'Javob: ${tasks[index][2]}.')),child:const Text('Tekshirish')),Text(feedback)],const SizedBox(height:20),OutlinedButton.icon(onPressed:next,icon:const Icon(Icons.arrow_forward),label:const Text('Keyingi mashq'))
 ]));
}
