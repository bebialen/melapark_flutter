DateTime combineDateTime(DateTime? selectedDate, DateTime? selectedTime) {
  // Extract year, month, and day from selectedDate
  print('######${selectedDate}####${selectedTime}');
  if (selectedDate == null || selectedTime == null) return DateTime.now();
  int year = selectedDate!.year;
  int month = selectedDate.month;
  int day = selectedDate.day;

  // Extract hour and minute from selectedTime
  int hour = selectedTime!.hour;
  int minute = selectedTime.minute;

  // Create a new DateTime object with the extracted values
  return DateTime(year, month, day, hour, minute);
}

DateTime getNearestFutureMultipleOfFifteen(DateTime? timeOfDay) {
  int minute = timeOfDay!.minute;
  int roundedMinute = ((minute + 14) ~/ 15) * 15;

  // Create a new DateTime object with the rounded minute
  DateTime roundedDateTime = DateTime(timeOfDay.year, timeOfDay.month,
      timeOfDay.day, timeOfDay.hour, roundedMinute);

  // If the rounded minute is 60, adjust the DateTime object accordingly
  if (roundedMinute == 60) {
    roundedDateTime = roundedDateTime.add(Duration(hours: 1));
    roundedDateTime = DateTime(roundedDateTime.year, roundedDateTime.month,
        roundedDateTime.day, roundedDateTime.hour, 0);
  }

  return roundedDateTime;
}