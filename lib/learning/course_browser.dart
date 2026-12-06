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
 @override Widget build(BuildContext context){
 final items=curriculum.where((p){
 final l=p.day<=introductoryLessons.length?introductoryLessons[p.day-1]:null;
 return (level=='Barchasi'||(l?.level??p.level)==level)&&('${l?.title??p.topic} ${p.day}'.toLowerCase().contains(query.toLowerCase()));
 }).toList();
 return Column(children:[
 Padding(padding:const EdgeInsets.fromLTRB(16,12,16,8),child:TextField(onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(hintText:'Mavzu yoki kunni qidirish',prefixIcon:const Icon(Icons.search),border:OutlineInputBorder(borderRadius:BorderRadius.circular(18))))),
 SizedBox(height:48,child:ListView(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:16),children:['Barchasi','A0','A1','A2','B1','B2','C1'].map((v)=>Padding(padding:const EdgeInsets.only(right:8),child:ChoiceChip(label:Text(v),selected:level==v,onSelected:(_)=>setState(()=>level=v)))).toList())),
 Expanded(child:items.isEmpty?const Center(child:Text('Mavzu topilmadi')):ListView.builder(itemCount:items.length,itemBuilder:(context,i){
 final p=items[i];final l=p.day<=introductoryLessons.length?introductoryLessons[p.day-1]:null;
 return ListTile(leading:Icon(widget.completed.contains(p.day)?Icons.check_circle_outline:l!=null?Icons.play_circle_outline:Icons.schedule),title:Text(l?.title??p.topic),subtitle:Text('${p.day}-kun · ${l?.level??p.level} · ${l!=null?"Mashq mavjud":"Rejada"}'),trailing:const Icon(Icons.chevron_right),onTap:(){if(l!=null){widget.onLesson(l);}else{showDialog(context:context,builder:(c)=>AlertDialog(title:Text(p.topic),content:const Text('Dars mazmuni hali tayyor emas.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Yopish'))]));}});
 }))
 ]);
 }
}
