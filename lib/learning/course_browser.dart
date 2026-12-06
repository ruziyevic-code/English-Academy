import 'package:flutter/material.dart';
import 'curriculum.dart';
import 'lesson.dart';
class CourseBrowser extends StatefulWidget {
 final Set<int> completed;
 final void Function(Lesson) onLesson;
 const CourseBrowser({super.key,required this.completed,required this.onLesson});
 @override State<CourseBrowser> createState()=>_CourseBrowserState();
}
class _CourseBrowserState extends State<CourseBrowser>{
 String level='Barchasi', query='';
 final lessonsByDay={for(final l in introductoryLessons) l.day:l};
 late final searchIndex={for(final p in curriculum) p.day:'${lessonsByDay[p.day]?.title??p.topic} ${p.day}'.toLowerCase()};
 @override Widget build(BuildContext context){
 final items=curriculum.where((p){
 final l=lessonsByDay[p.day];
 return (level=='Barchasi'||(l?.level??p.level)==level)&&(searchIndex[p.day]!.contains(query));
 }).toList();
 return Column(children:[
 Padding(padding:const EdgeInsets.fromLTRB(16,12,16,8),child:TextField(onChanged:(v){final normalized=v.trim().toLowerCase();if(normalized!=query)setState(()=>query=normalized);},decoration:InputDecoration(hintText:'Mavzu yoki kunni qidirish',prefixIcon:const Icon(Icons.search),border:OutlineInputBorder(borderRadius:BorderRadius.circular(18))))),
 SizedBox(height:48,child:ListView(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:16),children:['Barchasi','A0','A1','A2','B1','B2','C1'].map((v)=>Padding(padding:const EdgeInsets.only(right:8),child:ChoiceChip(label:Text(v),selected:level==v,onSelected:(_)=>setState(()=>level=v)))).toList())),
 Expanded(child:items.isEmpty?const Center(child:Text('Mavzu topilmadi')):ListView.builder(itemCount:items.length,itemBuilder:(context,i){
 final p=items[i];final l=lessonsByDay[p.day];
 final done=widget.completed.contains(p.day);final colors=Theme.of(context).colorScheme;return Padding(padding:EdgeInsets.only(left:i.isEven?20:56,right:i.isEven?56:20,top:8,bottom:8),child:Card(elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(22),side:BorderSide(color:done?colors.primary:colors.outlineVariant)),child:ListTile(leading:CircleAvatar(backgroundColor:done?colors.primary:colors.secondaryContainer,foregroundColor:done?colors.onPrimary:colors.onSecondaryContainer,child:Icon(done?Icons.check:l!=null?Icons.play_arrow_rounded:Icons.lock_outline)),title:Text(l?.title??p.topic),subtitle:Text('${p.day}-kun · ${l?.level??p.level} · ${done?"Yakunlangan":l!=null?"Mashq mavjud":"Rejada"}'),trailing:const Icon(Icons.chevron_right),onTap:(){if(l!=null){widget.onLesson(l);}else{showDialog(context:context,builder:(c)=>AlertDialog(title:Text(p.topic),content:const Text('Dars mazmuni hali tayyor emas.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Yopish'))]));}})));
 }))
 ]);
 }
}
