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
];
