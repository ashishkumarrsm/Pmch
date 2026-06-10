import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class EmployeeAttendance extends StatefulWidget {
  const EmployeeAttendance({super.key});

  @override
  State<EmployeeAttendance> createState() => _EmployeeAttendanceState();
}

class _EmployeeAttendanceState extends State<EmployeeAttendance> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      _selectedDay = day;
      _focusedDay = focusedDay;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: TableCalendar(
        focusedDay: _focusedDay,
        firstDay: DateTime(2026),
        lastDay: DateTime(2050),

        availableGestures: AvailableGestures.all,

        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

        onDaySelected: _onDaySelected,

        calendarStyle: CalendarStyle(
          selectedDecoration: BoxDecoration(
            color: const Color(0xFF6B7280),
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(6),
          ),
          todayDecoration: BoxDecoration(
            color: const Color(0xFF6B7280),
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(6),
          ),
        ),

        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(
            fontFamily: "Inter",
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: "Inter",
            color: Color(0xFF6B7280),
          ),
          weekendStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: "Inter",
            color: Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }
}
