import 'package:flutter_test/flutter_test.dart';
import 'package:english_academy/learning/lesson.dart';
void main(){
 test('Every lesson has unique day and valid answers',(){
 final days=<int>{};
 for(final lesson in introductoryLessons){
 expect(days.add(lesson.day),isTrue);
 expect(lesson.exercises,isNotEmpty);
 for(final exercise in lesson.exercises){
 expect(exercise.correctIndex,inInclusiveRange(0,exercise.options.length-1));
 expect(exercise.check(exercise.correctIndex),isTrue);
 }
 }
 });
}
