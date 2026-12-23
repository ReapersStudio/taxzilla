import 'package:intl/intl.dart';

extension StringDateFormatter on String? {
  DateTime get toDateTime => this == null
      ? DateTime.now()
      : DateTime.tryParse(this!) ?? DateTime.now();

  /// Formats the given [String] in the 'dd-MM-yyyy' format.
  ///
  /// If [String] is `null`, returns a dash ('-').
  String get toDDMMYYYY => this == null
      ? '-'
      : DateFormat('dd-MM-yyyy').format(DateTime.parse(this!));

  /// Formats the given [String] in the 'h:mm a' format.
  ///
  /// If [String] is `null`, returns a dash ('-').
  String get toHMMA => this == null || this!.isEmpty
      ? '-'
      : DateFormat('HH:mm a').format(DateTime.parse(this!));

  /// Formats the given [DateTime] in the 'yyyy-MM-dd' format.
  ///
  /// If [DateTime] is `null`, returns a dash ('-').
  String get toYYYYMMDD => this == null
      ? '-'
      : DateFormat('yyyy-MM-dd').format(DateTime.parse(this!));

  String get toMMMDD =>
      this == null ? '-' : DateFormat('MMM dd').format(DateTime.parse(this!));

  String get toMMMYYY => this == null
      ? '-'
      : DateFormat('MMM - yyyy').format(DateTime.parse(this!));

  String get toDDMMMYYYY => this == null
      ? '-'
      : DateFormat('dd-MMM-yyyy').format(DateTime.parse(this!));

  String get toDDMMyyyy => this == null
      ? '-'
      : DateFormat('dd/MM/yyyy').format(DateTime.parse(this!));

  String get toDay =>
      this == null ? '-' : DateFormat('E').format(DateTime.parse(this!));

  String get toDD =>
      this == null ? '-' : DateFormat('dd').format(DateTime.parse(this!));

  String get toEEEMMMdYYYY => this == null
      ? '-'
      : DateFormat('EEEE, MMM d, yyyy').format(DateTime.parse(this!));
}

DateTime? parseFlexibleDate(String dateString) {
  // 1. Handle ISO 8601 Format (Most Robust Check First)
  // This handles '2025-10-01T00:00:00.000Z' and 'YYYY-MM-DD' styles.
  // We use the built-in DateTime.tryParse() as it handles this standard format natively.
  final isoParse = DateTime.tryParse(dateString);
  if (isoParse != null) {
    return isoParse;
  }

  // Clean up the string for consistent parsing by replacing any separator
  String cleanedDate = dateString.replaceAll(RegExp(r'[/\\.]'), '-');

  // 2. Handle Delimited Formats (e.g., 10/01/2025 or 10-01-2025)

  // Assuming '10/01/2025' means **Month/Day/Year (MM/dd/yyyy)** for a robust solution.
  // If you meant Day/Month/Year, change the pattern below.
  final List<String> commonFormats = [
    'MM-dd-yyyy', // Month-Day-Year
    'dd-MM-yyyy', // Day-Month-Year (If needed, based on your previous examples)
    'DD-MM-YYYY',
    'dd-mm-yyyy',
    'MM/dd/yyyy',
    'dd/MM/yyyy',
    'DD/MM/YYYY',
    'dd/mm/yyyy',
    // Add other formats if necessary, like 'yyyy-MM-dd' which is sometimes missed
    // by the initial DateTime.tryParse() if the time part is missing.
  ];

  for (final format in commonFormats) {
    // tryParse() already handles the potential FormatException internally
    final date = DateFormat(format).tryParse(cleanedDate);
    if (date != null) {
      return date;
    }
  }

  // 3. Fallback (if all attempts fail)
  return null;
}
