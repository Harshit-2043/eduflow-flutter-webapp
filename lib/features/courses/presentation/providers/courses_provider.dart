import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/course_service.dart';
import '../../domain/course.dart';

final courseServiceProvider = Provider<CourseService>((ref) {
  return CourseService();
});

final coursesProvider = FutureProvider<List<Course>>((ref) {
  return ref.watch(courseServiceProvider).fetchCourses();
});
