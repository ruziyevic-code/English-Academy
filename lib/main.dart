import 'learning/tutor.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'learning/skills.dart';
import 'learning/vocabulary.dart';
import 'learning/lesson.dart';
import 'learning/lesson_screen.dart';
import 'learning/progress.dart';
import 'package:flutter/material.dart';
Future<void> main() async {WidgetsFlutterBinding.ensureInitialized();final prefs=await SharedPreferences.getInstance();darkMode.value=prefs.getBool('dark_mode')??false;runApp(const Academy());}
final darkMode=ValueNotifier<bool>(false);
class Academy extends StatelessWidget {
 const Academy({super.key});
 @override Widget build(BuildContext context)=>ValueListenableBuilder<bool>(valueListenable:darkMode,builder:(context,dark,_)=>MaterialApp(themeMode:dark?ThemeMode.dark:ThemeMode.light,darkTheme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff176b58),brightness:Brightness.dark)),debugShowCheckedModeBanner:false,title:'English Academy',theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff176b58)),scaffoldBackgroundColor:const Color(0xfff7f8f5)),home:const Home()));
}
class Home extends StatefulWidget {const Home({super.key}); @override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{
 int tab=0;
 Set<int> completed={};
 final progress=LearningProgress();
 @override void initState(){super.initState();load();}
 Future<void> load() async {final days=await progress.completed();if(mounted)setState(()=>completed=days);}
 Future<void> start(Lesson lesson) async {final score=await Navigator.push<int>(context,MaterialPageRoute(builder:(_)=>LessonScreen(lesson:lesson)));if(score!=null){await progress.saveScore(lesson.day,score);await progress.complete(lesson.day);await load();}}

 final names=['Lug‘at','Grammatika','Listening','Speaking','Reading','Writing'];
 final icons=[Icons.style_outlined,Icons.auto_stories_outlined,Icons.headphones,Icons.mic_none,Icons.menu_book_outlined,Icons.edit_outlined];
 void open(int i){if(i==0){Navigator.push(context,MaterialPageRoute(builder:(_)=>const VocabularyScreen()));return;}if(i==1){start(introductoryLessons[2]);return;}Navigator.push(context,MaterialPageRoute(builder:(_)=>SkillsScreen(skill:i)));}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('English Academy',style:TextStyle(fontWeight:FontWeight.w800)),actions:[IconButton(onPressed:()=>showModalBottomSheet(context:context,builder:(_)=>ValueListenableBuilder<bool>(valueListenable:darkMode,builder:(context,dark,_)=>SafeArea(child:Column(mainAxisSize:MainAxisSize.min,children:[const ListTile(title:Text('Sozlamalar')),SwitchListTile(title:const Text('Qorong‘i rejim'),value:dark,onChanged:(v){darkMode.value=v;SharedPreferences.getInstance().then((p)=>p.setBool('dark_mode',v));}),const ListTile(title:Text('Kunlik maqsad'),trailing:Text('120 daqiqa'))])))),icon:const Icon(Icons.settings_outlined))]),body:SafeArea(child:tab==0?ListView(padding:const EdgeInsets.all(20),children:[const Text('Sizning darajangiz',style:TextStyle(color:Colors.grey)),const Text('Beginner · A0',style:TextStyle(fontSize:28,fontWeight:FontWeight.bold)),const SizedBox(height:20),Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(color:const Color(0xff145b4b),borderRadius:BorderRadius.circular(24)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('${completed.length} / 365',style:TextStyle(color:Colors.white70)),const SizedBox(height:12),const Text('Ingliz tiliga birinchi qadam',style:TextStyle(color:Colors.white,fontSize:24,fontWeight:FontWeight.bold)),const SizedBox(height:16),LinearProgressIndicator(value:completed.length/365,backgroundColor:Colors.white24,color:Colors.white),const SizedBox(height:16),FilledButton(style:FilledButton.styleFrom(backgroundColor:Colors.white,foregroundColor:const Color(0xff145b4b)),onPressed:()=>start(introductoryLessons.firstWhere((l)=>!completed.contains(l.day),orElse:()=>introductoryLessons.first)),child:const Text('Darsni boshlash'))])),const SizedBox(height:24),const Text('Mashq qilish',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:12),GridView.count(crossAxisCount:2,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),childAspectRatio:1.55,mainAxisSpacing:12,crossAxisSpacing:12,children:List.generate(names.length,(i)=>Card(elevation:0,child:InkWell(borderRadius:BorderRadius.circular(12),onTap:()=>open(i),child:Padding(padding:const EdgeInsets.all(14),child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icons[i],color:const Color(0xff176b58)),const SizedBox(height:8),Text(names[i],style:const TextStyle(fontWeight:FontWeight.w600))]))))))]):tab==1?ListView(children:introductoryLessons.map((l)=>ListTile(title:Text(l.title),subtitle:Text('${l.day}-kun · ${l.level}'),leading:Icon(completed.contains(l.day)?Icons.check_circle:Icons.school_outlined),onTap:()=>start(l))).toList()):tab==2?const TutorScreen():Center(child:Text('Yakunlangan darslar: ${completed.length}'))),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(i)=>setState(()=>tab=i),destinations:const [NavigationDestination(icon:Icon(Icons.home_outlined),label:'Asosiy'),NavigationDestination(icon:Icon(Icons.school_outlined),label:'Darslar'),NavigationDestination(icon:Icon(Icons.chat_bubble_outline),label:'Ustoz'),NavigationDestination(icon:Icon(Icons.bar_chart),label:'Natijalar')]));
}
