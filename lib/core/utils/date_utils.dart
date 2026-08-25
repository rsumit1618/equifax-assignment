class AppDateUtils {
  AppDateUtils._();

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  /// Formats date to '15 Feb 1995'
  static String formatDisplayDate(DateTime? date) {
    if (date == null) return '';
    final day = date.day.toString().padLeft(2, '0');
    final month = _months[date.month - 1];
    return '$day $month ${date.year}';
  }

  /// Minimum allowed birth date: 1 Jan 1800
  static DateTime get minAllowedBirthDate => DateTime(1800, 1, 1);

  /// Maximum allowed birth date: current date minus 18 years (must be at least 18 years old)
  static DateTime get maxAllowedBirthDate {
    final now = DateTime.now();
    return DateTime(now.year - 18, now.month, now.day);
  }

  /// Calculates age in years from birthDate
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  /// Calculates age in years from a formatted DOB string ('15 Feb 1995')
  static int? calculateAgeFromFormattedString(String? dobString) {
    final date = parseDate(dobString);
    if (date == null) return null;
    return calculateAge(date);
  }

  static String formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  static DateTime? parseDate(String? formattedDate) {
    if (formattedDate == null || formattedDate.isEmpty) return null;
    final parts = formattedDate.split(' ');
    if (parts.length == 3) {
      try {
        final day = int.parse(parts[0]);
        final monthIndex = _months.indexOf(parts[1]);
        final year = int.parse(parts[2]);
        if (monthIndex != -1) {
          return DateTime(year, monthIndex + 1, day);
        }
      } catch (_) {}
    }
    return null;
  }
}
