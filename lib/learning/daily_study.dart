import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class DailyStudy extends StatefulWidget {
 const DailyStudy({super.key});
 @override State<DailyStudy> createState()=>_DailyStudyState();
}
class _DailyStudyState extends State<DailyStudy>{
 final names=['Lug‘at','Grammatika','Listening','Speaking','Reading','Writing'];
 final icons=[Icons.style_outlined,Icons.auto_stories_outlined,Icons.headphones,Icons.mic_none,Icons.menu_book_outlined,Icons.edit_outlined];
 Set<String> done={};
 String get key {final d=DateTime.now();return 'study_${d.year}_${d.month}_${d.day}';}
 @override void initState(){super.initState();load();}
 Future<void> load() async {final p=await SharedPreferences.getInstance();if(mounted)setState(()=>done=(p.getStringList(key)??[]).toSet());}
 Future<void> toggle(String n,bool v) async {setState((){if(v){done.add(n);}else{done.remove(n);}});final p=await SharedPreferences.getInstance();await p.setStringList(key,done.toList());}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Kunlik mashg‘ulot')),body:ListView(padding:const EdgeInsets.all(20),children:[Text('${done.length} / 6 mashg‘ulot',style:Theme.of(context).textTheme.headlineMedium),const SizedBox(height:12),LinearProgressIndicator(value:done.length/6),const SizedBox(height:12),const Text('Har bir mashg‘ulotni amalda bajargach belgilang. Shoshilmang: vaqt emas, tushunish muhim.'),const SizedBox(height:20),...List.generate(6,(i)=>Card(child:CheckboxListTile(secondary:Icon(icons[i]),title:Text(names[i]),subtitle:Text(['So‘zlarni eslab gap tuzing','Qoidani yangi misolda qo‘llang','Matnsiz tinglab mazmunini ayting','Mustaqil ovoz chiqarib gapiring','Matnni o‘qib mazmunini tushuntiring','Mavzu bo‘yicha mustaqil yozing'][i]),value:done.contains(names[i]),onChanged:(v)=>toggle(names[i],v??false))))]));
}
