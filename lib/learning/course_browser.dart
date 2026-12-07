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
 final nextDay=introductoryLessons.where((l)=>!widget.completed.contains(l.day)).firstOrNull?.day;
 final items=curriculum.where((p){
 final l=lessonsByDay[p.day];
 return (level=='Barchasi'||(l?.level??p.level)==level)&&(searchIndex[p.day]!.contains(query));
 }).toList();
 return Column(children:[
 Padding(padding:const EdgeInsets.fromLTRB(16,12,16,8),child:TextField(onChanged:(v){final normalized=v.trim().toLowerCase();if(normalized!=query)setState(()=>query=normalized);},decoration:InputDecoration(hintText:'Mavzu yoki kunni qidirish',prefixIcon:const Icon(Icons.search),border:OutlineInputBorder(borderRadius:BorderRadius.circular(18))))),
 SizedBox(height:48,child:ListView(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:16),children:['Barchasi','A0','A1','A2','B1','B2','C1'].map((v)=>Padding(padding:const EdgeInsets.only(right:8),child:ChoiceChip(label:Text(v),selected:level==v,onSelected:(_)=>setState(()=>level=v)))).toList())),
 Expanded(child:items.isEmpty?const Center(child:Text('Mavzu topilmadi')):ListView.builder(itemCount:items.length,itemBuilder:(context,i){
 final p=items[i];final l=lessonsByDay[p.day];
 final done=widget.completed.contains(p.day);final current=l!=null&&!done&&nextDay==p.day;
 final colors=Theme.of(context).colorScheme;final active=done||current;final base=active?colors.primary:colors.surfaceContainerHighest;
 return Column(children:[
 if(i==0||items[i-1].level!=p.level) Padding(padding:const EdgeInsets.all(16),child:Row(children:[Text(p.level,style:Theme.of(context).textTheme.headlineSmall),const Spacer(),Text('${curriculum.where((x)=>x.level==p.level&&widget.completed.contains(x.day)).length}/${curriculum.where((x)=>x.level==p.level).length}')])),
 Padding(padding:const EdgeInsets.symmetric(horizontal:24,vertical:10),child:Row(mainAxisAlignment:i.isEven?MainAxisAlignment.start:MainAxisAlignment.end,children:[
 if(i.isOdd)Expanded(child:Center(child:Text(done?'Yakunlandi':current?'Navbatdagi dars':l==null?'Material tayyorlanmoqda':'Qulflangan',textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall))),
 SizedBox(width:150,height:145,child:Material(color:base,borderRadius:BorderRadius.circular(28),elevation:active?6:2,clipBehavior:Clip.antiAlias,child:InkWell(onTap:active&&l!=null?()=>widget.onLesson(l):null,child:Stack(fit:StackFit.expand,children:[if(current)const _Wave(),Padding(padding:const EdgeInsets.all(12),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(done?Icons.check_circle:current?Icons.play_circle_fill:Icons.lock_outline,color:active?colors.onPrimary:colors.onSurfaceVariant,size:30),const SizedBox(height:8),Text('${p.day}-kun',style:TextStyle(fontWeight:FontWeight.bold,color:active?colors.onPrimary:colors.onSurfaceVariant)),if(done)const Text('100%',style:TextStyle(color:Colors.white,fontSize:11)),Text(l?.title??p.topic,maxLines:2,overflow:TextOverflow.ellipsis,textAlign:TextAlign.center,style:TextStyle(color:active?colors.onPrimary:colors.onSurfaceVariant))]))])))),
 if(i.isEven)Expanded(child:Center(child:Text(done?'Yakunlandi':current?'Navbatdagi dars':l==null?'Material tayyorlanmoqda':'Qulflangan',textAlign:TextAlign.center,style:Theme.of(context).textTheme.bodySmall)))
 ])),
 if(i+1<items.length&&items[i+1].level==p.level) Padding(padding:const EdgeInsets.symmetric(horizontal:24),child:SizedBox(height:48,width:double.infinity,child:CustomPaint(painter:_RoadConnector(reverse:i.isOdd,color:done?colors.primary:colors.outlineVariant))))
 ]);

 }))
 ]);
 }
}

class _Wave extends StatefulWidget {const _Wave();@override State<_Wave> createState()=>_WaveState();}
class _WaveState extends State<_Wave> with SingleTickerProviderStateMixin {
 late final AnimationController controller=AnimationController(vsync:this,duration:const Duration(seconds:3))..repeat(reverse:true);
 @override void dispose(){controller.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>AnimatedBuilder(animation:controller,builder:(context,_)=>CustomPaint(painter:_WavePainter(MediaQuery.disableAnimationsOf(context)?0:controller.value)));
}
class _WavePainter extends CustomPainter {
 final double t;_WavePainter(this.t);
 @override void paint(Canvas canvas,Size size){final y=size.height*.68;final path=Path()..moveTo(0,y)..quadraticBezierTo(size.width*.25,y-24*t,size.width*.5,y)..quadraticBezierTo(size.width*.75,y+24*t,size.width,y)..lineTo(size.width,size.height)..lineTo(0,size.height)..close();canvas.drawPath(path,Paint()..color=Colors.white.withValues(alpha:.22));}
 @override bool shouldRepaint(_WavePainter old)=>old.t!=t;
}

class _RoadConnector extends CustomPainter {
 final bool reverse;
 final Color color;
 const _RoadConnector({required this.reverse,required this.color});
 @override void paint(Canvas canvas,Size size){
 final left=75.0.clamp(0.0,size.width/2).toDouble();
 final right=size.width-left;
 final start=reverse?right:left;
 final end=reverse?left:right;
 final path=Path()..moveTo(start,0)..cubicTo(start,size.height*.85,end,size.height*.15,end,size.height);
 final paint=Paint()..color=color..strokeWidth=3..strokeCap=StrokeCap.round..style=PaintingStyle.stroke;
 for(final metric in path.computeMetrics()){
 for(double offset=0;offset<metric.length;offset+=12){
 canvas.drawPath(metric.extractPath(offset,(offset+4).clamp(0.0,metric.length).toDouble()),paint);
 }
 }
 }
 @override bool shouldRepaint(_RoadConnector oldDelegate)=>oldDelegate.reverse!=reverse||oldDelegate.color!=color;
}
