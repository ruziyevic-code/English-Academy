import 'package:flutter/material.dart';
class TutorScreen extends StatefulWidget {
 const TutorScreen({super.key});
 @override State<TutorScreen> createState()=>_TutorScreenState();
}
class _TutorScreenState extends State<TutorScreen>{
 String query='';
 final topics=const {'Am, is, are':'I am happy. He is happy. They are happy. I bilan am, he/she/it bilan is, you/we/they bilan are ishlatiladi.','Present Simple':'Odatlar va doimiy holatlar uchun: I work. She works. Savol: Do you work? Does she work?','Articles: a, an, the':'A va an noma’lum birlikdagi ot uchun. An unli tovushdan oldin: an apple. The aniq predmet uchun.','Past Simple':'O‘tgan zamonda tugagan ish: I worked yesterday. Noto‘g‘ri fe’l: go — went.','Present Continuous':'Hozir davom etayotgan ish: I am reading. She is working.','Plural':'Ko‘plik odatda -s bilan: book — books. Ayrim istisnolar: child — children.'};
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[Text('Grammatika yordamchisi',style:Theme.of(context).textTheme.headlineSmall),const Text('Internetsiz mavzular ma’lumotnomasi. Erkin AI suhbat emas.'),const SizedBox(height:16),TextField(onChanged:(v)=>setState(()=>query=v.toLowerCase()),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Mavzuni qidiring',border:OutlineInputBorder())),...topics.entries.where((e)=>e.key.toLowerCase().contains(query)||e.value.toLowerCase().contains(query)).map((e)=>ExpansionTile(title:Text(e.key),children:[Padding(padding:const EdgeInsets.all(16),child:Text(e.value))]))]);
}
