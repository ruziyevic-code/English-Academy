import 'core/widgets/depth_button.dart';
import 'learning/course_browser.dart';
import 'learning/weekly_activity.dart';
import 'learning/daily_study.dart';
import 'learning/curriculum.dart';
import 'learning/tutor.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'learning/skills.dart';
import 'learning/vocabulary.dart';
import 'learning/lesson.dart';
import 'learning/lesson_screen.dart';
import 'learning/progress.dart';
import 'package:flutter/material.dart';
Future<void> main() async {WidgetsFlutterBinding.ensureInitialized();try{await loadBundledLessons();}catch(e){debugPrint('Curriculum fallback: $e');}final prefs=await SharedPreferences.getInstance();final saved=prefs.getString('theme_mode');themeMode.value=saved=='system'?ThemeMode.system:saved=='dark'?ThemeMode.dark:saved=='light'?ThemeMode.light:(prefs.getBool('dark_mode')==true?ThemeMode.dark:ThemeMode.light);runApp(const Academy());}
final themeMode=ValueNotifier<ThemeMode>(ThemeMode.system);
Route<T> smoothRoute<T>(Widget page)=>PageRouteBuilder<T>(pageBuilder:(_,a,b)=>page,transitionDuration:const Duration(milliseconds:280),reverseTransitionDuration:const Duration(milliseconds:220),transitionsBuilder:(_,a,b,child){final curve=CurvedAnimation(parent:a,curve:Curves.easeOutCubic,reverseCurve:Curves.easeInCubic);return FadeTransition(opacity:curve,child:SlideTransition(position:Tween<Offset>(begin:const Offset(0.035,0),end:Offset.zero).animate(curve),child:child));});
ThemeData academyTheme(Brightness brightness){
 final scheme=ColorScheme.fromSeed(seedColor:const Color(0xff176b58),brightness:brightness).copyWith(surface:brightness==Brightness.dark?const Color(0xff111113):const Color(0xfff7f8f5));
 return ThemeData(useMaterial3:true,colorScheme:scheme,
 scaffoldBackgroundColor:brightness==Brightness.light?const Color(0xfff7f8f5):scheme.surface,
 cardTheme:CardThemeData(color:brightness==Brightness.dark?const Color(0xff202024):Colors.white,elevation:0,margin:const EdgeInsets.symmetric(vertical:4),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20))),
 appBarTheme:AppBarTheme(centerTitle:false,elevation:0,backgroundColor:brightness==Brightness.light?const Color(0xfff7f8f5):scheme.surface),
 filledButtonTheme:FilledButtonThemeData(style:FilledButton.styleFrom(minimumSize:const Size(0,48),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)))),
 outlinedButtonTheme:OutlinedButtonThemeData(style:OutlinedButton.styleFrom(minimumSize:const Size(0,48),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)))),
 inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:scheme.surfaceContainerLow,border:OutlineInputBorder(borderRadius:BorderRadius.circular(16))),
 navigationBarTheme:NavigationBarThemeData(elevation:0,height:72,indicatorColor:scheme.secondaryContainer));
}
class Academy extends StatelessWidget {
 const Academy({super.key});
 @override Widget build(BuildContext context)=>ValueListenableBuilder<ThemeMode>(valueListenable:themeMode,builder:(context,mode,_)=>MaterialApp(themeMode:mode,darkTheme:academyTheme(Brightness.dark),debugShowCheckedModeBanner:false,title:'English Academy',theme:academyTheme(Brightness.light),home:const Home()));
}
class Home extends StatefulWidget {const Home({super.key}); @override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{
 int tab=0;
 Lesson? get nextLesson {for(final l in introductoryLessons){if(!completed.contains(l.day))return l;}return null;}
 Set<int> completed={};
 Set<int> due={};
 Map<int,int> mistakes={};
 final progress=LearningProgress();
 @override void initState(){super.initState();load();}
 Future<void> load() async {final days=await progress.completed();final prefs=await SharedPreferences.getInstance();final now=DateTime.now().millisecondsSinceEpoch;final validDays=introductoryLessons.map((l)=>l.day).toSet();final pending=days.where((d)=>validDays.contains(d)&&(prefs.getInt('review_due_$d')??0)<=now).toSet();final errors=<int,int>{};for(final l in introductoryLessons){final n=(prefs.getStringList('mistakes_${l.day}')??[]).map(int.tryParse).whereType<int>().where((i)=>i>=0&&i<l.exercises.length).toSet().length;if(n>0)errors[l.day]=n;}if(mounted)setState((){completed=days.intersection(validDays);due=pending;mistakes=errors;});}
 Future<void> start(Lesson lesson) async {if(!completed.contains(lesson.day)&&nextLesson?.day!=lesson.day){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Avval oldingi darsni yakunlang.')));return;}final score=await Navigator.push<int>(context,smoothRoute<int>(LessonScreen(lesson:lesson)));if(score!=null){await progress.saveScore(lesson.day,score);if(score*100>=lesson.exercises.length*80){await progress.complete(lesson.day);final prefs=await SharedPreferences.getInstance();if((prefs.getInt('review_due_${lesson.day}')??0)<=DateTime.now().millisecondsSinceEpoch){final intervals=[1,3,7,14,30];final stage=prefs.getInt('review_stage_${lesson.day}')??0;final index=stage.clamp(0,4).toInt();await prefs.setInt('review_due_${lesson.day}',DateTime.now().add(Duration(days:intervals[index])).millisecondsSinceEpoch);await prefs.setInt('review_stage_${lesson.day}',(index+1).clamp(0,4).toInt());}}else{if(completed.contains(lesson.day)){final prefs=await SharedPreferences.getInstance();await prefs.setInt('review_stage_${lesson.day}',0);await prefs.setInt('review_due_${lesson.day}',DateTime.now().add(const Duration(days:1)).millisecondsSinceEpoch);}if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Natijangiz saqlandi. Darsni yana takrorlashingiz mumkin.')));}await load();}}

 Future<void> openReviews() async {
 final prefs=await SharedPreferences.getInstance();
 if(!mounted)return;
 final lessons=introductoryLessons.where((l)=>due.contains(l.day)).toList()..sort((a,b)=>(prefs.getInt('review_due_${a.day}')??0).compareTo(prefs.getInt('review_due_${b.day}')??0));
 final selected=await Navigator.push<Lesson>(context,smoothRoute<Lesson>(Scaffold(appBar:AppBar(title:const Text('Takrorlash rejasi')),body:ListView(padding:const EdgeInsets.all(20),children:[
 const Text('Takrorlash oralig‘i: 1, 3, 7, 14 va 30 kun. Eng oldin muddati kelgan darslar yuqorida.'),
 if(lessons.isEmpty)const ListTile(title:Text('Hozir takrorlash kerak bo‘lgan dars yo‘q')),
 for(final l in lessons) Card(child:ListTile(leading:const Icon(Icons.refresh_rounded),title:Text(l.title),subtitle:Text('${l.level} · ${l.day}-kun'),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.pop(context,l)))
 ]))));
 if(mounted&&selected!=null)await start(selected);
 }
 Future<void> reviewMistakes(Lesson l) async {final p=await SharedPreferences.getInstance();final ids=(p.getStringList('mistakes_${l.day}')??[]).map(int.tryParse).whereType<int>().where((i)=>i>=0&&i<l.exercises.length).toList()..sort();if(!mounted||ids.isEmpty)return;await Navigator.push<void>(context,smoothRoute<void>(LessonScreen(lesson:l,reviewQuestions:ids)));await load();}
 Future<void> openMistakes() async {final selected=await Navigator.push<Lesson>(context,smoothRoute<Lesson>(Scaffold(appBar:AppBar(title:const Text('Xatolarim')),body:ListView(padding:const EdgeInsets.all(20),children:[const Text('Xato ishlangan mavzularni qayta mashq qiling.'),if(mistakes.isEmpty)const ListTile(title:Text('Hozircha saqlangan xatolar yo‘q')), ...introductoryLessons.where((l)=>mistakes.containsKey(l.day)).map((l)=>Card(child:ListTile(leading:const Icon(Icons.refresh),title:Text(l.title),subtitle:Text('${mistakes[l.day]} ta savol'),onTap:()=>Navigator.pop(context,l)))) ]))));if(mounted&&selected!=null)await reviewMistakes(selected);}
 final names=['Lug‘at','Grammatika','Listening','Speaking','Reading','Writing'];
 final skillColors=const [Color(0xff4479b8),Color(0xff8461b5),Color(0xffb16b32),Color(0xff168775),Color(0xff4c8050),Color(0xffb25c83)];
 final icons=[Icons.style_outlined,Icons.auto_stories_outlined,Icons.headphones,Icons.mic_none,Icons.menu_book_outlined,Icons.edit_outlined];
 void open(int i){if(i==0){Navigator.push(context,smoothRoute<void>(const VocabularyScreen()));return;}if(i==1){Navigator.push(context,smoothRoute<void>(Scaffold(appBar:AppBar(title:const Text('Grammatika')),body:const TutorScreen())));return;}Navigator.push(context,smoothRoute<void>(SkillsScreen(skill:i)));}
 Widget navItem(int index,IconData icon,String label)=>Expanded(child:Semantics(selected:tab==index,button:true,child:InkWell(onTap:()=>setState(()=>tab=index),child:Column(mainAxisSize:MainAxisSize.min,mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:tab==index?Theme.of(context).colorScheme.primary:null),Text(label,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:11))]))));
 Widget dashboard(BuildContext context){
 final theme=Theme.of(context);
 return ListView(padding:const EdgeInsets.fromLTRB(16,8,16,24),children:[
 Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Row(children:[const Expanded(child:Text('Umumiy o‘zlashtirish')),Text('${completed.length*10} XP',style:TextStyle(color:theme.colorScheme.primary,fontWeight:FontWeight.w600))]),const SizedBox(height:6),Text('${(completed.length/365*100).toStringAsFixed(1)}%',style:theme.textTheme.headlineLarge?.copyWith(fontWeight:FontWeight.w800)),
 Row(children:[Text('Kurs bosqichi · ${nextLesson?.level??"—"}'),const Spacer(),Text('${completed.length} / 365')]),const SizedBox(height:12),LinearProgressIndicator(value:completed.length/365,borderRadius:BorderRadius.circular(8))
 ]))),
 Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Navbatdagi dars'),const SizedBox(height:6),Text(nextLesson?.title??'Mavjud darslar yakunlandi',style:theme.textTheme.titleLarge),const SizedBox(height:12),DepthButton(onPressed:nextLesson==null?null:()=>start(nextLesson!),label:'Darsni boshlash')]))),
 const SizedBox(height:12),
 Card(child:Column(children:[
 ListTile(leading:const Icon(Icons.today_outlined),title:const Text('Kunlik mashg‘ulot'),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.push(context,smoothRoute<void>(const DailyStudy()))),
 ListTile(leading:const Icon(Icons.refresh_rounded),title:const Text('Takrorlash'),trailing:Text('${due.length}'),onTap:openReviews),
 ListTile(leading:const Icon(Icons.fact_check_outlined),title:const Text('Xatolarim'),trailing:Text('${mistakes.values.fold<int>(0,(a,b)=>a+b)}'),onTap:openMistakes),
 ListTile(leading:const Icon(Icons.public),title:const Text('Manbalar'),subtitle:const Text('Video, audio va amaliy vazifalar'),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.push(context,smoothRoute<void>(Scaffold(appBar:AppBar(title:const Text('Manbalar')),body:ListView(padding:const EdgeInsets.all(16),children:[ResourceTasks(day:nextLesson?.day??1,level:nextLesson?.level??'A0',topic:nextLesson?.title??'Takrorlash')])))))
 ])),
 const SizedBox(height:16),Text('Mashg‘ulotlar',style:theme.textTheme.titleMedium),const SizedBox(height:6),
 Card(child:Column(children:[for(int i=0;i<names.length;i++)ListTile(leading:Container(padding:const EdgeInsets.all(8),decoration:BoxDecoration(color:skillColors[i].withOpacity(.13),borderRadius:BorderRadius.circular(10)),child:Icon(icons[i],color:skillColors[i],size:20)),title:Text(names[i]),trailing:const Icon(Icons.chevron_right,size:18),onTap:()=>open(i))]))
 ]);
 }
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('English Academy',style:TextStyle(fontWeight:FontWeight.w800)),actions:[IconButton(onPressed:()=>showModalBottomSheet(context:context,showDragHandle:true,backgroundColor:Theme.of(context).colorScheme.surface,shape:const RoundedRectangleBorder(borderRadius:BorderRadius.vertical(top:Radius.circular(28))),builder:(_)=>ValueListenableBuilder<ThemeMode>(valueListenable:themeMode,builder:(context,mode,_)=>SafeArea(child:Column(mainAxisSize:MainAxisSize.min,children:[const ListTile(leading:Icon(Icons.settings_outlined),title:Text('Sozlamalar')),SwitchListTile(secondary:Icon(mode==ThemeMode.dark?Icons.dark_mode_rounded:Icons.light_mode_rounded),title:const Text('Qorong‘i rejim'),value:mode==ThemeMode.dark,onChanged:(v) async {final m=v?ThemeMode.dark:ThemeMode.light;themeMode.value=m;final p=await SharedPreferences.getInstance();await p.setString('theme_mode',m.name);}),const ListTile(leading:Icon(Icons.timer_outlined),title:Text('Kunlik maqsad'),trailing:Text('120 daqiqa'))])))),icon:const Icon(Icons.settings_outlined))]),body:SafeArea(child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:900),child:AnimatedSwitcher(duration:const Duration(milliseconds:260),switchInCurve:Curves.easeOutCubic,switchOutCurve:Curves.easeInCubic,child:KeyedSubtree(key:ValueKey(tab),child:tab==0?dashboard(context):tab==1?CourseBrowser(completed:completed,onLesson:start):tab==2?const TutorScreen():ListView(padding:const EdgeInsets.all(20),children:[Text('Natijalarim',style:Theme.of(context).textTheme.headlineMedium),const SizedBox(height:16),Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('${completed.length} / 365',style:Theme.of(context).textTheme.headlineMedium),const Text('Yakunlangan darslar'),const SizedBox(height:12),LinearProgressIndicator(value:completed.length/365)]))),const SizedBox(height:16),const WeeklyActivity(),const SizedBox(height:16),const Text('Darslar tarixi'),...introductoryLessons.where((l)=>completed.contains(l.day)).map((l)=>ListTile(leading:const Icon(Icons.check_circle_outline),title:Text(l.title),subtitle:Text('${l.day}-kun')))] )))))),floatingActionButtonLocation:FloatingActionButtonLocation.centerDocked,floatingActionButton:FloatingActionButton(tooltip:'Navbatdagi dars',onPressed:nextLesson==null?null:()=>start(nextLesson!),child:const Icon(Icons.play_arrow_rounded)),bottomNavigationBar:BottomAppBar(shape:const CircularNotchedRectangle(),notchMargin:8,child:Row(children:[navItem(0,Icons.home_outlined,'Asosiy'),navItem(1,Icons.school_outlined,'Darslar'),const SizedBox(width:64),navItem(2,Icons.chat_bubble_outline,'Ustoz'),navItem(3,Icons.bar_chart,'Hisobot')])));
}
