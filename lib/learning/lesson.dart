class Exercise {
 final String question;
 final List<String> options;
 final int correctIndex;
 final String explanation;
 const Exercise(this.question,this.options,this.correctIndex,this.explanation);
 bool check(int index)=>index==correctIndex;
}
class Lesson {
 final int day;
 final String level,title,explanation;
 final List<Exercise> exercises;
 const Lesson({required this.day,required this.level,required this.title,required this.explanation,required this.exercises});
}
const introductoryLessons=[
 Lesson(day:1,level:'A0',title:'Salomlashish',explanation:'Hello — salom. Good morning — xayrli tong. Thank you — rahmat.',exercises:[Exercise('Salom qanday aytiladi?',['Hello','Book','Water'],0,'Hello — salom.'),Exercise('Thank you nimani anglatadi?',['Xayr','Rahmat','Ha'],1,'Thank you — rahmat.')]),
 Lesson(day:2,level:'A0',title:'Kishilik olmoshlari',explanation:'I — men, you — sen yoki siz, he — u, she — u, we — biz, they — ular.',exercises:[Exercise('Biz ingliz tilida?',['They','We','I'],1,'We — biz.')]),
 Lesson(day:3,level:'A0',title:'Am, is, are',explanation:'I am; he, she, it is; you, we, they are.',exercises:[Exercise('I ___ a student.',['am','is','are'],0,'I bilan am ishlatiladi.'),Exercise('They ___ happy.',['am','is','are'],2,'They bilan are ishlatiladi.')])
 Lesson(day:4,level:'A0',title:"Sonlar",explanation:"One — bir, two — ikki, three — uch.",exercises:[Exercise("Ikki qanday aytiladi?",["Two","One","Three"],0,"One — bir, two — ikki, three — uch.")]),
 Lesson(day:5,level:'A0',title:"Ranglar",explanation:"Red — qizil, blue — ko‘k, green — yashil.",exercises:[Exercise("Yashil qanday aytiladi?",["Red","Green","Blue"],1,"Red — qizil, blue — ko‘k, green — yashil.")]),
 Lesson(day:6,level:'A0',title:"Oila",explanation:"Mother — ona, father — ota, sister — opa yoki singil.",exercises:[Exercise("Ona qanday aytiladi?",["Mother","Father","Sister"],0,"Mother — ona, father — ota, sister — opa yoki singil.")]),
 Lesson(day:7,level:'A0',title:"A va an",explanation:"A book, an apple. An unli tovushdan oldin ishlatiladi.",exercises:[Exercise("___ apple",["A","An","Are"],1,"A book, an apple. An unli tovushdan oldin ishlatiladi.")]),
 Lesson(day:8,level:'A0',title:"Ko‘plik",explanation:"Book — books, pen — pens.",exercises:[Exercise("Kitoblar qanday aytiladi?",["Books","Book","Bookes"],0,"Book — books, pen — pens.")]),
 Lesson(day:9,level:'A0',title:"This va that",explanation:"This — bu, that — ana u.",exercises:[Exercise("Bu kitob",["That book","This book","These books"],1,"This — bu, that — ana u.")]),
 Lesson(day:10,level:'A0',title:"Have va has",explanation:"I have a pen. She has a pen.",exercises:[Exercise("She ___ a pen.",["Has","Have","Are"],0,"I have a pen. She has a pen.")]),
 Lesson(day:11,level:'A0',title:"Present Simple",explanation:"I work. He works.",exercises:[Exercise("He ___ every day.",["Work","Works","Working"],1,"I work. He works.")]),
 Lesson(day:12,level:'A0',title:"Inkor gap",explanation:"I do not work. She does not work.",exercises:[Exercise("She ___ not work.",["Does","Do","Is"],0,"I do not work. She does not work.")]),
 Lesson(day:13,level:'A0',title:"Savol gap",explanation:"Do you work? Does he work?",exercises:[Exercise("___ you study?",["Does","Do","Is"],1,"Do you work? Does he work?")]),
 Lesson(day:14,level:'A0',title:"Vaqt",explanation:"Morning — tong, evening — kechqurun.",exercises:[Exercise("Tong qanday aytiladi?",["Morning","Evening","Night"],0,"Morning — tong, evening — kechqurun.")]),
 Lesson(day:15,level:'A0',title:"Hafta kunlari",explanation:"Monday — dushanba, Tuesday — seshanba.",exercises:[Exercise("Dushanba qanday aytiladi?",["Tuesday","Monday","Friday"],1,"Monday — dushanba, Tuesday — seshanba.")]),
];
