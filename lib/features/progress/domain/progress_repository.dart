abstract interface class ProgressRepository {
 Future<Set<int>> completedDays();
 Future<void> completeDay(int day);
 Future<Set<String>> completedAssignments(int day);
 Future<void> setAssignment(int day,String id,bool completed);
}
