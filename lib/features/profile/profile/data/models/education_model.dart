class EducationModel {
  String univerity;
  String specialty;
  int startYear;
  int endYear;

  EducationModel({
    required this.univerity,
    required this.specialty,
    required this.endYear,
    required this.startYear,
  });

  @override
  String toString() {
    return 'EducationModel(univerity: $univerity, specialty: $specialty, startYear: $startYear, endYear: $endYear)';
  }
}
