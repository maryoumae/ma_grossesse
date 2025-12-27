import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:ma_grossesse/theme/app_colors.dart';

class PregnancyCalendarPage extends StatefulWidget {
  final int currentWeek;

  const PregnancyCalendarPage({super.key, required this.currentWeek});

  @override
  State<PregnancyCalendarPage> createState() => _PregnancyCalendarPageState();
}

class _PregnancyCalendarPageState extends State<PregnancyCalendarPage> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late Map<String, dynamic> _currentWeekData;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = DateTime.now();
    _currentWeekData = _getWeekData(widget.currentWeek);
  }

  Map<String, dynamic> _getWeekData(int week) {
    // Local data for baby development
    final weekData = {
      'week': week,
      'title': 'Semaine $week',
      'babyHeight': _getHeight(week),
      'babyWeight': _getWeight(week),
    };
    return weekData;
  }

  double _getHeight(int week) {
    // Simplified height calculation
    if (week <= 3) return 0.0;
    if (week == 4) return 0.4;
    if (week == 5) return 0.5;
    if (week == 6) return 0.6;
    if (week == 7) return 1.0;
    if (week == 8) return 1.6;
    if (week == 9) return 2.3;
    if (week == 10) return 3.1;
    if (week == 11) return 4.1;
    if (week == 12) return 5.4;
    // Add more weeks as needed...
    return (week * 0.5) + 2.0; // Default growth formula
  }

  double _getWeight(int week) {
    // Simplified weight calculation
    if (week <= 5) return 0.0;
    if (week == 6) return 1;
    if (week == 7) return 2;
    if (week == 8) return 3;
    if (week == 9) return 4;
    if (week == 10) return 5;
    if (week == 11) return 7;
    if (week == 12) return 14;
    // Add more weeks as needed...
    return (week * 2) + 5.0; // Default growth formula
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calendrier de grossesse',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2024, 1, 1),
              lastDay: DateTime.utc(2026, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                  // Update week based on selected date (simple calculation)
                  final startDate = DateTime.now().subtract(
                    Duration(days: widget.currentWeek * 7),
                  );
                  final weeksPassed =
                      _selectedDay.difference(startDate).inDays ~/ 7;
                  _currentWeekData = _getWeekData(weeksPassed.clamp(1, 40));
                });
              },
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              calendarStyle: CalendarStyle(
                isTodayHighlighted: true,
                todayDecoration: BoxDecoration(
                  color: Colors.pink.shade400,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.pink.shade400,
                  shape: BoxShape.circle,
                ),
                weekendTextStyle: const TextStyle(color: Colors.black),
                todayTextStyle: const TextStyle(color: Colors.white),
                selectedTextStyle: const TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'Semaine ${_currentWeekData['week']} de grossesse',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.pink),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade100,
                    blurRadius: 8,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text(
                        'Taille du bébé',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${_currentWeekData['babyHeight']} cm',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  Container(height: 40, width: 1, color: Colors.pink.shade200),
                  Column(
                    children: [
                      const Text(
                        'Poids du bébé',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${_currentWeekData['babyWeight']} g',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
