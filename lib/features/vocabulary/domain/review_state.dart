enum ReviewRating { again, hard, good, easy }
class ReviewState {
 final String wordId;
 final DateTime dueAt;
 final int repetitions, intervalDays;
 final double ease;
 const ReviewState({required this.wordId,required this.dueAt,this.repetitions=0,this.intervalDays=0,this.ease=2.5});
 Map<String,dynamic> toJson()=>{'wordId':wordId,'dueAt':dueAt.toUtc().toIso8601String(),'repetitions':repetitions,'intervalDays':intervalDays,'ease':ease};
 factory ReviewState.fromJson(Map<String,dynamic> json)=>ReviewState(wordId:json['wordId'] as String,dueAt:DateTime.parse(json['dueAt'] as String),repetitions:json['repetitions'] as int,intervalDays:json['intervalDays'] as int,ease:(json['ease'] as num).toDouble());
}
