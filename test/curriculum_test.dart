import 'package:flutter_test/flutter_test.dart';
import '../lib/learning/curriculum.dart';
void main(){test('365 sequential curriculum days and 120 minute allocation',(){expect(curriculum.length,365);for(var i=0;i<365;i++){expect(curriculum[i].day,i+1);}expect(StudyDay.minutes.values.reduce((a,b)=>a+b),120);});}
