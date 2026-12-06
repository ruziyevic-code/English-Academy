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
 Lesson(day:16,level:'A1',title:"Can",explanation:"Can qobiliyatni bildiradi. I can swim.",exercises:[Exercise("Men suza olaman.",["I can swim","I am swim","I has swim"],0,"Can qobiliyatni bildiradi. I can swim.")]),
 Lesson(day:17,level:'A1',title:"There is / are",explanation:"There is birlik, there are ko‘plik uchun.",exercises:[Exercise("___ two books.",["There is","There are","It is"],1,"There is birlik, there are ko‘plik uchun.")]),
 Lesson(day:18,level:'A1',title:"Joy predloglari",explanation:"In — ichida, on — ustida, under — ostida.",exercises:[Exercise("Stol ostida",["Under the table","On the table","In the table"],0,"In — ichida, on — ustida, under — ostida.")]),
 Lesson(day:19,level:'A1',title:"Some va any",explanation:"Some odatda tasdiq gapda, any inkor va savolda.",exercises:[Exercise("I don't have ___ milk.",["some","any","a"],1,"Some odatda tasdiq gapda, any inkor va savolda.")]),
 Lesson(day:20,level:'A1',title:"Present Continuous",explanation:"Am/is/are + fe’l-ing hozir davom etayotgan ishni bildiradi.",exercises:[Exercise("She ___ reading now.",["is","are","does"],0,"Am/is/are + fe’l-ing hozir davom etayotgan ishni bildiradi.")]),
 Lesson(day:21,level:'A1',title:"Past Simple",explanation:"Tugagan o‘tgan zamon harakati. Go — went.",exercises:[Exercise("I ___ home yesterday.",["go","went","going"],1,"Tugagan o‘tgan zamon harakati. Go — went.")]),
 Lesson(day:22,level:'A1',title:"Was va were",explanation:"I/he/she/it was; you/we/they were.",exercises:[Exercise("They ___ at home.",["were","was","are"],0,"I/he/she/it was; you/we/they were.")]),
 Lesson(day:23,level:'A1',title:"Kelasi zamon",explanation:"Will + fe’l kelajak haqidagi taxmin yoki qarorni bildiradi.",exercises:[Exercise("I ___ call you tomorrow.",["was","will","am"],1,"Will + fe’l kelajak haqidagi taxmin yoki qarorni bildiradi.")]),
 Lesson(day:24,level:'A1',title:"Comparatives",explanation:"Short sifatlar: tall — taller. Long sifatlar: more interesting.",exercises:[Exercise("Ali is ___ than Bob.",["taller","tallest","tall"],0,"Short sifatlar: tall — taller. Long sifatlar: more interesting.")]),
 Lesson(day:25,level:'A1',title:"Superlatives",explanation:"Tall — the tallest; good — the best.",exercises:[Exercise("She is the ___ student.",["better","best","good"],1,"Tall — the tallest; good — the best.")]),
 Lesson(day:26,level:'A1',title:"Must",explanation:"Must majburiyatni bildiradi.",exercises:[Exercise("You ___ follow the rules.",["must","are","has"],0,"Must majburiyatni bildiradi.")]),
 Lesson(day:27,level:'A1',title:"Adverbs of frequency",explanation:"Always — doim, often — tez-tez, never — hech qachon.",exercises:[Exercise("He ___ drinks tea. (doim)",["never","always","yesterday"],1,"Always — doim, often — tez-tez, never — hech qachon.")]),
 Lesson(day:28,level:'A2',title:"Present Perfect",explanation:"Have/has + past participle: I have finished.",exercises:[Exercise("She ___ finished.",["has","have","is"],0,"Have/has + past participle: I have finished.")]),
 Lesson(day:29,level:'A2',title:"Since va for",explanation:"Since boshlanish nuqtasi, for davomiylik.",exercises:[Exercise("___ two years",["since","for","at"],1,"Since boshlanish nuqtasi, for davomiylik.")]),
 Lesson(day:30,level:'A2',title:"Going to",explanation:"Oldindan rejalashtirilgan ish: I am going to study.",exercises:[Exercise("I am going ___ study.",["to","at","for"],0,"Oldindan rejalashtirilgan ish: I am going to study.")]),
 Lesson(day:31,level:'A2',title:"Should",explanation:"Should maslahat bildiradi.",exercises:[Exercise("You ___ rest.",["are","should","has"],1,"Should maslahat bildiradi.")]),
 Lesson(day:32,level:'A2',title:"Countable nouns",explanation:"Sanash mumkin bo‘lgan otlar bilan many ishlatiladi.",exercises:[Exercise("How ___ books?",["many","much","any"],0,"Sanash mumkin bo‘lgan otlar bilan many ishlatiladi.")]),
 Lesson(day:33,level:'A2',title:"Uncountable nouns",explanation:"Sanalmaydigan otlar bilan much ishlatiladi.",exercises:[Exercise("How ___ water?",["many","much","few"],1,"Sanalmaydigan otlar bilan much ishlatiladi.")]),
 Lesson(day:34,level:'A2',title:"Past Continuous",explanation:"Was/were + ing o‘tmishda davom etayotgan ish.",exercises:[Exercise("I ___ reading at noon.",["was","were","am"],0,"Was/were + ing o‘tmishda davom etayotgan ish.")]),
 Lesson(day:35,level:'A2',title:"Object pronouns",explanation:"Me, you, him, her, us, them to‘ldiruvchi olmoshlardir.",exercises:[Exercise("I know Ali. I know ___.",["he","him","his"],1,"Me, you, him, her, us, them to‘ldiruvchi olmoshlardir.")]),
 Lesson(day:36,level:'A2',title:"Possessive pronouns",explanation:"Mine — meniki, yours — sizniki.",exercises:[Exercise("This book is ___. (meniki)",["mine","my","me"],0,"Mine — meniki, yours — sizniki.")]),
 Lesson(day:37,level:'A2',title:"First conditional",explanation:"If + present simple, will + verb.",exercises:[Exercise("If it rains, I ___ stay home.",["would","will","was"],1,"If + present simple, will + verb.")]),
 Lesson(day:38,level:'A2',title:"Too va enough",explanation:"Too — haddan tashqari, enough — yetarli.",exercises:[Exercise("This bag is ___ heavy to carry.",["too","enough","many"],0,"Too — haddan tashqari, enough — yetarli.")]),
 Lesson(day:39,level:'A2',title:"Relative clauses",explanation:"Who odamga, which narsaga nisbatan ishlatiladi.",exercises:[Exercise("A person ___ teaches.",["which","who","where"],1,"Who odamga, which narsaga nisbatan ishlatiladi.")]),
];
