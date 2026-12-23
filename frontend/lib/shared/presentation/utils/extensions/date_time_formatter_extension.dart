// import 'package:intl/intl.dart';

// extension DateTimeDateFormatter on DateTime? {
//   /// Formats the given [DateTime] in the 'dd-MM-yyyy' format.
//   ///
//   /// If [DateTime] is `null`, returns a dash ('-').
//   String get toDDMMYYYY =>
//       this == null ? '-' : DateFormat('dd-MM-yyyy').format(this!);

//   /// Formats the given [DateTime] in the 'dd-MMM-yyyy' format.
//   ///
//   /// If [DateTime] is `null`, returns a dash ('-').
//   String get toDDMMMYYYY =>
//       this == null ? '-' : DateFormat('dd-MMM-yyyy').format(this!);
 
//   /// Formats the given [DateTime] in the 'dd-MMM-yyyy' format with Space.
//   ///
//   /// If [DateTime] is `null`, returns a dash ('-').
//   String get toDDMMMYYYYWithSpace =>
//       this == null ? '-- --- ----' : DateFormat('dd MMM yyyy').format(this!);

//   /// Formats the given [DateTime] in the 'EEEE, dd-MMM-yyyy' format.
//   ///
//   /// If [DateTime] is `null`, returns a dash ('-').
//   String get toDayDDMMMYYYY =>
//       this == null ? '-' : DateFormat('EEEE, dd-MMM-yyyy').format(this!);

//   String get toDDMMMYYYYDay =>
//       this == null ? '-' : DateFormat('dd-MMM-yyyy, EEEE').format(this!);

//   String get toMMM => this == null ? '-' : DateFormat('MMM').format(this!);

//   String get toMMMMYYYY =>
//       this == null ? '-' : DateFormat('MMMM yyyy').format(this!);

//   String get toHrMin24Hr => this == null
//       ? '-'
//       : "${this!.hour.toString().padLeft(2, '0')}: ${this!.minute.toString().padLeft(2, '0')}";

//   String get toHrMin12Hr => this == null
//       ? '-'
//       : "${(this!.hour % 12 == 0 ? 12 : this!.hour % 12).toString().padLeft(2, '0')}:${this!.minute.toString().padLeft(2, '0')}";

//   String get toHrMin12HrWithPeriod => this == null
//       ? '-'
//       : "${(this!.hour % 12 == 0 ? 12 : this!.hour % 12).toString().padLeft(2, '0')}:${this!.minute.toString().padLeft(2, '0')} ${this!.hour < 12 ? 'AM' : 'PM'}";

//   String get toSecPeriod => this == null
//       ? '-'
//       : "${this!.second.toString().padLeft(2, '0')} ${this!.hour < 12 ? 'AM' : 'PM'}";

//   String get toHHMMSS => this == null
//       ? '-'
//       : "${this!.hour.toString().padLeft(2, '0')}:${this!.minute.toString().padLeft(2, '0')}:${this!.second.toString().padLeft(2, '0')}";

//   /// Formats the given [DateTime] in the 'yyyy-MM-dd' format.
//   ///
//   /// If [DateTime] is `null`, returns a dash ('-').
//   String get toYYYYMMDD =>
//       this == null ? '-' : DateFormat('yyyy-MM-dd').format(this!);

//   String get toGreeting {
//     if (this == null) return '';

//     final int hour = this!.hour;

//     return hour < 12
//         ? 'Good Morning'
//         : hour < 17
//             ? 'Good Afternoon'
//             : hour < 20
//                 ? 'Good Evening'
//                 : 'Good Night';
//   }

//   DateTime? get toTommorrow {
//     if (this == null) return null;

//     if (this!.month == 12 && this!.day == 31) {
//       return DateTime(this!.year + 1, 1, 1);
//     }

//     return this!.add(const Duration(days: 1));
//   }

//   DateTime? get toYesterday {
//     if (this == null) return null;

//     if (this!.month == 1 && this!.day == 1) {
//       return DateTime(this!.year - 1, 12, 31);
//     }

//     return this!.subtract(const Duration(days: 1));
//   }

//   bool get isToday {
//     if (this == null) return false;
//     final DateTime today = DateTime.now();

//     return this!.year == today.year &&
//         this!.month == today.month &&
//         this!.day == today.day;
//   }

//   bool get isFutureDate {
//     if (this == null) return false;
//     final DateTime today = DateTime.now();

//     return this!.isAfter(today);
//   }

//   bool get isNextMonthIsFuture {
//     if (this == null) return false;
//     final DateTime today = DateTime.now();

//     final DateTime nextMonth = this!.month == 12
//         ? DateTime(this!.year + 1, 1, this!.day)
//         : DateTime(this!.year, this!.month + 1, this!.day);

//     return nextMonth.isAfter(today);
//   }

//   bool get isThisWeek {
//     if (this == null) return false;

//     final DateTime today = DateTime.now();

//     final firstDay = today.subtract(Duration(days: today.weekday - 1));
//     final lastDay =
//         firstDay.add(const Duration(days: DateTime.daysPerWeek - 1));

//     return this!.isAfter(firstDay) && this!.isBefore(lastDay);
//   }

//   String get toDaysAgo {
//     if (this == null) return '';
//     final differenceInDays = DateTime.now().difference(this!).inDays;

//     if (differenceInDays < 1) {
//       return 'Today';
//     } else if (differenceInDays < 30) {
//       return '$differenceInDays days ago';
//     } else {
//       final years = differenceInDays ~/ 365;
//       final remainingDays = differenceInDays % 365;
//       final months = remainingDays ~/ 30;

//       if (years > 0) {
//         if (months == 0) {
//           return '$years year ago';
//         } else {
//           return '$years years $months months ago';
//         }
//       } else {
//         return '$months months ago';
//       }
//     }
//   }
// }
