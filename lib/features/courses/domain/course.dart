class Course {
  final String id;
  final String title;
  final String shortDescription;
  final String description;
  final String instructor;
  final String imageUrl;
  final String duration;
  final List<String> lessons;
  final double progress;
  final int accentValue;

  const Course({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.description,
    required this.instructor,
    required this.imageUrl,
    required this.duration,
    required this.lessons,
    required this.progress,
    required this.accentValue,
  });
}
