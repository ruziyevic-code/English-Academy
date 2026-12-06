import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class WeeklyActivity extends StatefulWidget {
 const WeeklyActivity({super.key});
 @override State<WeeklyActivity> createState()=>_WeeklyActivityState();
}
class _WeeklyActivityState extends State<WeeklyActivity>{
 List<int> tasks=List.filled(30,0);
 bool monthly=false;
 bool loading=true;
 @override void initState(){super.initState();load();}
 Future<void> load() async {
 final p=await SharedPreferences.getInstance();
 final now=DateTime.now();
 final values=List.generate(30,(i){final d=DateTime(now.year,now.month,now.day-29+i);return ((p.getStringList('study_${d.year}_${d.month}_${d.day}')??[]).toSet().length).clamp(0,6).toInt();});
 if(mounted)setState((){tasks=values;loading=false;});
 }
 @override Widget build(BuildContext context){
 final theme=Theme.of(context);
 final visible=monthly?tasks:tasks.sublist(23);
 final total=visible.fold<int>(0,(a,b)=>a+b);
 final active=visible.where((n)=>n>0).length;
 final now=DateTime.now();
 const days=['Du','Se','Cho','Pa','Ju','Sha','Ya'];
 return Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text('O‘quv faolligi',style:theme.textTheme.titleLarge),
 Wrap(spacing:8,children:[ChoiceChip(label:const Text('7 kun'),selected:!monthly,onSelected:(_)=>setState(()=>monthly=false)),ChoiceChip(label:const Text('30 kun'),selected:monthly,onSelected:(_)=>setState(()=>monthly=true))]),
 Text('$total bajarilgan ko‘nikma • $active faol kun'),
 Text('Kunlik o‘rtacha: ${(total/visible.length).toStringAsFixed(1)}'),
 if(monthly) Text('Oxirgi 30 kun',style:theme.textTheme.bodySmall),
 const SizedBox(height:20),
 if(loading)const LinearProgressIndicator() else Row(crossAxisAlignment:CrossAxisAlignment.end,children:List.generate(visible.length,(i)=>Expanded(child:Column(children:[
 if(!monthly) Text('${visible[i]}',style:theme.textTheme.labelSmall),
 const SizedBox(height:6),
 SizedBox(height:100,child:Align(alignment:Alignment.bottomCenter,child:AnimatedContainer(duration:const Duration(milliseconds:350),width:monthly?5:18,height:visible[i]/6*100+2,decoration:BoxDecoration(color:theme.colorScheme.primary,borderRadius:BorderRadius.circular(8))))),
 const SizedBox(height:6),
 if(!monthly) Text(days[DateTime(now.year,now.month,now.day-6+i).weekday-1],style:theme.textTheme.labelSmall)
 ])))),
 const SizedBox(height:12),
 Text('Kunlik maqsad: 6 ko‘nikma',style:theme.textTheme.bodySmall)
 ])));
 }
}
