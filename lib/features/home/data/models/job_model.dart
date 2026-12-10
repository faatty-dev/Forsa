class JobModel {
  final String id;
  final String title;
  final String description;
  final String entrepriseName;
  final List<String> tags;
  final String postDate;
  final String location;
  final String type;
  final String entrepriseLogo;
  final String responsibilities;
  final String jobLink;
  final String category;

  const JobModel({
    required this.category,
    required this.responsibilities,
    required this.id,
    required this.title,
    required this.description,
    required this.entrepriseName,
    required this.tags,
    required this.postDate,
    required this.location,
    required this.type,
    required this.entrepriseLogo,
    required this.jobLink,
  });
}
