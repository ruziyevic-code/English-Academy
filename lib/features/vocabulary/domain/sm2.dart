import 'review_state.dart';
class Sm2 {
 const Sm2();
 ReviewState schedule(ReviewState previous,ReviewRating rating,DateTime now){
 final quality=switch(rating){ReviewRating.again=>1,ReviewRating.hard=>3,ReviewRating.good=>4,ReviewRating.easy=>5};
 final delta=5-quality;
 final ease=(previous.ease+0.1-delta*(0.08+delta*0.02)).clamp(1.3,5.0).toDouble();
 final repetitions=quality<3?0:previous.repetitions+1;
 final interval=quality<3?1:repetitions==1?1:repetitions==2?6:(previous.intervalDays*previous.ease).round().clamp(1,36500).toInt();
 return ReviewState(wordId:previous.wordId,dueAt:now.add(Duration(days:interval)),repetitions:repetitions,intervalDays:interval,ease:ease);
 }
}
