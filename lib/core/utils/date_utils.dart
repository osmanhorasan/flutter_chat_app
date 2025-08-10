import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateUtils {
  // Format date to string
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(date);
  }

  // Format time to string
  static String formatTime(DateTime time, {String format = 'HH:mm'}) {
    return DateFormat(format).format(time);
  }

  // Format date and time to string
  static String formatDateTime(DateTime dateTime, {String format = 'dd/MM/yyyy HH:mm'}) {
    return DateFormat(format).format(dateTime);
  }

  // Get relative time string (e.g., "2 hours ago", "yesterday")
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) {
        return 'dün';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} gün önce';
      } else if (difference.inDays < 30) {
        final weeks = (difference.inDays / 7).floor();
        return '$weeks hafta önce';
      } else if (difference.inDays < 365) {
        final months = (difference.inDays / 30).floor();
        return '$months ay önce';
      } else {
        final years = (difference.inDays / 365).floor();
        return '$years yıl önce';
      }
    } else if (difference.inHours > 0) {
      return '${difference.inHours} saat önce';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} dakika önce';
    } else {
      return 'az önce';
    }
  }

  // Get chat time format (e.g., "14:30", "dün 14:30", "15 Mart 14:30")
  static String getChatTimeFormat(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      return formatTime(dateTime);
    } else if (messageDate == yesterday) {
      return 'dün ${formatTime(dateTime)}';
    } else if (now.difference(dateTime).inDays < 7) {
      return '${_getDayName(dateTime.weekday)} ${formatTime(dateTime)}';
    } else {
      return formatDateTime(dateTime, format: 'dd MMM HH:mm');
    }
  }

  // Get day name in Turkish
  static String _getDayName(int weekday) {
    switch (weekday) {
      case 1:
        return 'Pazartesi';
      case 2:
        return 'Salı';
      case 3:
        return 'Çarşamba';
      case 4:
        return 'Perşembe';
      case 5:
        return 'Cuma';
      case 6:
        return 'Cumartesi';
      case 7:
        return 'Pazar';
      default:
        return '';
    }
  }

  // Get month name in Turkish
  static String getMonthName(int month) {
    switch (month) {
      case 1:
        return 'Ocak';
      case 2:
        return 'Şubat';
      case 3:
        return 'Mart';
      case 4:
        return 'Nisan';
      case 5:
        return 'Mayıs';
      case 6:
        return 'Haziran';
      case 7:
        return 'Temmuz';
      case 8:
        return 'Ağustos';
      case 9:
        return 'Eylül';
      case 10:
        return 'Ekim';
      case 11:
        return 'Kasım';
      case 12:
        return 'Aralık';
      default:
        return '';
    }
  }

  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && 
           date.month == now.month && 
           date.day == now.day;
  }

  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    return date.year == yesterday.year && 
           date.month == yesterday.month && 
           date.day == yesterday.day;
  }

  // Check if date is this week
  static bool isThisWeek(DateTime date) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    
    return date.isAfter(startOfWeek.subtract(const Duration(days: 1))) && 
           date.isBefore(endOfWeek.add(const Duration(days: 1)));
  }

  // Check if date is this year
  static bool isThisYear(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year;
  }

  // Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  // Get start of week
  static DateTime startOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  // Get end of week
  static DateTime endOfWeek(DateTime date) {
    return startOfWeek(date).add(const Duration(days: 6));
  }

  // Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  // Get end of month
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }

  // Get age from birth date
  static int getAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    
    return age;
  }

  // Parse date from string
  static DateTime? parseDate(String dateString, {String format = 'dd/MM/yyyy'}) {
    try {
      return DateFormat(format).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  // Parse time from string
  static DateTime? parseTime(String timeString, {String format = 'HH:mm'}) {
    try {
      return DateFormat(format).parse(timeString);
    } catch (e) {
      return null;
    }
  }

  // Parse date and time from string
  static DateTime? parseDateTime(String dateTimeString, {String format = 'dd/MM/yyyy HH:mm'}) {
    try {
      return DateFormat(format).parse(dateTimeString);
    } catch (e) {
      return null;
    }
  }

  // Get time ago string for specific duration
  static String getTimeAgo(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays} gün önce';
    } else if (duration.inHours > 0) {
      return '${duration.inHours} saat önce';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes} dakika önce';
    } else {
      return 'az önce';
    }
  }

  // Format duration to string
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;
      return '${hours}s ${minutes}dk';
    } else {
      final minutes = duration.inMinutes;
      final seconds = duration.inSeconds % 60;
      return '${minutes}dk ${seconds}sn';
    }
  }

  // Get current timestamp
  static int getCurrentTimestamp() {
    return DateTime.now().millisecondsSinceEpoch;
  }

  // Convert timestamp to DateTime
  static DateTime fromTimestamp(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  // Convert DateTime to timestamp
  static int toTimestamp(DateTime dateTime) {
    return dateTime.millisecondsSinceEpoch;
  }

  // Get time zone offset string
  static String getTimeZoneOffset() {
    final now = DateTime.now();
    final offset = now.timeZoneOffset;
    final hours = offset.inHours.abs();
    final minutes = offset.inMinutes.abs() % 60;
    
    final sign = offset.isNegative ? '-' : '+';
    return 'GMT$sign${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  // Check if time is between two times
  static bool isTimeBetween(DateTime time, DateTime start, DateTime end) {
    final timeOfDay = TimeOfDay.fromDateTime(time);
    final startOfDay = TimeOfDay.fromDateTime(start);
    final endOfDay = TimeOfDay.fromDateTime(end);
    
    final timeMinutes = timeOfDay.hour * 60 + timeOfDay.minute;
    final startMinutes = startOfDay.hour * 60 + startOfDay.minute;
    final endMinutes = endOfDay.hour * 60 + endOfDay.minute;
    
    return timeMinutes >= startMinutes && timeMinutes <= endMinutes;
  }

  // Get next occurrence of a specific time
  static DateTime getNextOccurrence(TimeOfDay time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetTime = DateTime(today.year, today.month, today.day, time.hour, time.minute);
    
    if (targetTime.isAfter(now)) {
      return targetTime;
    } else {
      return targetTime.add(const Duration(days: 1));
    }
  }

  // Get previous occurrence of a specific time
  static DateTime getPreviousOccurrence(TimeOfDay time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetTime = DateTime(today.year, today.month, today.day, time.hour, time.minute);
    
    if (targetTime.isBefore(now)) {
      return targetTime;
    } else {
      return targetTime.subtract(const Duration(days: 1));
    }
  }
}
