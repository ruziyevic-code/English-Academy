import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class WeeklyActivity extends StatefulWidget {
 const WeeklyActivity({super.key});
 @override State<WeeklyActivity> createState()=>_WeeklyActivityState();
}
class _WeeklyActivityState extends State<WeeklyActivity>{
 List<int> minutes=List.filled(7,0);
 bool loading=true;
 @override void initState(){super.initState();load();}
 Future<void> load() async {
 final p=await SharedPreferences.getInstance();
 final now=DateTime.now();
 final values=List.generate(7,(i){final d=DateTime(now.year,now.month,now.day-6+i);return ((p.getStringList('study_${d.year}_${d.month}_${d.day}')??[]).toSet().length*20).clamp(0,120).toInt();});
 if(mounted)setState((){minutes=values;loading=false;});
 }
 @override Widget build(BuildContext context){
 final theme=Theme.of(context);
 final now=DateTime.now();
 const days=['Du','Se','Cho','Pa','Ju','Sha','Ya'];
 return Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text('Oxirgi 7 kun',style:theme.textTheme.titleLarge),
 Text('${minutes.fold<int>(0,(a,b)=>a+b)} daqiqa · reja asosida'),
 const SizedBox(height:20),
 if(loading)const LinearProgressIndicator() else Row(crossAxisAlignment:CrossAxisAlignment.end,children:List.generate(7,(i)=>Expanded(child:Column(children:[
 Text('${minutes[i]}',style:theme.textTheme.labelSmall),
 const SizedBox(height:6),
 SizedBox(height:100,child:Align(alignment:Alignment.bottomCenter,child:AnimatedContainer(duration:const Duration(milliseconds:350),width:18,height:minutes[i]/120*100+2,decoration:BoxDecoration(color:theme.colorScheme.primary,borderRadius:BorderRadius.circular(8))))),
 const SizedBox(height:6),
 Text(days[DateTime(now.year,now.month,now.day-6+i).weekday-1],style:theme.textTheme.labelSmall)
 ])))),
 const SizedBox(height:12),
 Text('Kunlik maqsad: 120 daqiqa',style:theme.textTheme.bodySmall)
 ])));
 }
}
