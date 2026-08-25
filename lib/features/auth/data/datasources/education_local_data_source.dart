import 'dart:convert';

class EducationLocalDataSource {
  static const String _dummyDegreesJson = '''
  [
    "High School Diploma", "Diploma in Engineering", "B.Tech - Computer Science & Engineering",
    "B.Tech - Electronics & Communication", "B.Tech - Mechanical Engineering", "B.Tech - Civil Engineering",
    "B.Sc - Information Technology", "B.Sc - Computer Science", "B.Sc - Mathematics & Physics",
    "B.Com - Finance & Accounting", "BBA - Business Administration", "M.Tech - Software Engineering",
    "M.Tech - Artificial Intelligence", "M.Sc - Data Science", "MBA - Finance & Marketing",
    "MCA - Master of Computer Applications", "MBBS - Bachelor of Medicine", "PhD - Doctorate of Philosophy", "Other"
  ]
  ''';

  static const String _dummyUniversitiesJson = '''
  [
    "Indian Institute of Technology (IIT) Bombay", "Indian Institute of Technology (IIT) Delhi",
    "Indian Institute of Technology (IIT) Madras", "BITS Pilani", "University of Delhi",
    "Anna University", "University of Mumbai", "Visvesvaraya Technological University (VTU)",
    "Jawaharlal Nehru Technological University (JNTU)", "University of Calcutta", "Amity University",
    "Manipal Academy of Higher Education", "SRM Institute of Science and Technology", "Vellore Institute of Technology (VIT)", "Other"
  ]
  ''';

  static const String _dummyOccupationsJson = '''
  [
    "Software Engineer", "Data Scientist", "Product Manager", "UX/UI Designer",
    "DevOps Engineer", "Business Analyst", "Marketing Manager", "Financial Analyst",
    "Sales Manager", "Human Resources Manager", "Civil Engineer", "Mechanical Engineer",
    "Doctor / Physician", "Teacher / Professor", "Accountant", "Consultant", "Entrepreneur", "Architect"
  ]
  ''';

  List<String> getEducationDegrees() {
    final List<dynamic> list = json.decode(_dummyDegreesJson);
    return list.map((e) => e.toString()).toList();
  }

  List<String> getUniversities() {
    final List<dynamic> list = json.decode(_dummyUniversitiesJson);
    return list.map((e) => e.toString()).toList();
  }

  List<String> getPassingYears() {
    final currentYear = DateTime.now().year;
    final List<String> years = [];
    for (int y = currentYear; y >= 1970; y--) {
      years.add(y.toString());
    }
    years.add('Other');
    return years;
  }

  List<String> getExperienceYears() {
    final List<String> years = ['0'];
    for (int i = 1; i <= 19; i++) {
      years.add(i.toString());
    }
    years.add('20+');
    return years;
  }

  List<String> getOccupations() {
    final List<dynamic> list = json.decode(_dummyOccupationsJson);
    return list.map((e) => e.toString()).toList();
  }
}
