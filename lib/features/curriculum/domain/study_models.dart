enum CefrLevel { a0, a1, a2, b1, b2, c1 }
enum Skill { vocabulary, grammar, listening, speaking, reading, writing }
class StudyAssignment {
 final String id, instruction;
 final Skill skill;
 const StudyAssignment({required this.id,required this.instruction,required this.skill});
}
class StudyUnit {
 final String id,title;
 final int day;
 final CefrLevel level;
 final List<StudyAssignment> assignments;
 const StudyUnit({required this.id,required this.title,required this.day,required this.level,required this.assignments});
}
