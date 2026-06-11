import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

enum AttendanceStatus { present, absent, onLeave, late, earlyCheckout }

extension AttendanceStatusExtension on AttendanceStatus {
  Color get bgColor {
    switch (this) {
      case AttendanceStatus.present:
        return const Color(0xFFD1FAE5);
      case AttendanceStatus.absent:
        return const Color(0xFFFFE4E6);
      case AttendanceStatus.onLeave:
        return const Color(0xFFFEF9C3);
      case AttendanceStatus.late:
        return const Color(0xFFEDE9FE);
      case AttendanceStatus.earlyCheckout:
        return const Color(0xFFFFEDD5);
    }
  }

  Color get textColor {
    switch (this) {
      case AttendanceStatus.present:
        return const Color(0xFF16A34A);
      case AttendanceStatus.absent:
        return const Color(0xFFDC2626);
      case AttendanceStatus.onLeave:
        return const Color(0xFFD97706);
      case AttendanceStatus.late:
        return const Color(0xFF7C3AED);
      case AttendanceStatus.earlyCheckout:
        return const Color(0xFFEA580C);
    }
  }

  Color get dotColor {
    switch (this) {
      case AttendanceStatus.present:
        return const Color(0xFF16A34A);
      case AttendanceStatus.absent:
        return const Color(0xFFDC2626);
      case AttendanceStatus.onLeave:
        return const Color(0xFFD97706);
      case AttendanceStatus.late:
        return const Color(0xFF7C3AED);
      case AttendanceStatus.earlyCheckout:
        return const Color(0xFFEA580C);
    }
  }

  String get label {
    switch (this) {
      case AttendanceStatus.present:
        return 'Present';
      case AttendanceStatus.absent:
        return 'Absent';
      case AttendanceStatus.onLeave:
        return 'On Leave';
      case AttendanceStatus.late:
        return 'Late';
      case AttendanceStatus.earlyCheckout:
        return 'Early Checkout';
    }
  }
}

class EmployeeAttendance extends StatefulWidget {
  const EmployeeAttendance({super.key});

  @override
  State<EmployeeAttendance> createState() => _EmployeeAttendanceState();
}

class _EmployeeAttendanceState extends State<EmployeeAttendance> {
  DateTime _focusedDay = DateTime(2025, 8, 1);
  DateTime? _selectedDay = DateTime(2025, 8, 20);

  final Map<DateTime, AttendanceStatus> _attendanceData = {
    DateTime(2025, 8, 1): AttendanceStatus.present,
    DateTime(2025, 8, 2): AttendanceStatus.absent,
    DateTime(2025, 8, 3): AttendanceStatus.present,
    DateTime(2025, 8, 4): AttendanceStatus.present,
    DateTime(2025, 8, 5): AttendanceStatus.present,
    DateTime(2025, 8, 6): AttendanceStatus.present,
    DateTime(2025, 8, 7): AttendanceStatus.present,
    DateTime(2025, 8, 8): AttendanceStatus.present,
    DateTime(2025, 8, 9): AttendanceStatus.present,
    DateTime(2025, 8, 10): AttendanceStatus.present,
    DateTime(2025, 8, 11): AttendanceStatus.absent,
    DateTime(2025, 8, 12): AttendanceStatus.absent,
    DateTime(2025, 8, 13): AttendanceStatus.absent,
    DateTime(2025, 8, 14): AttendanceStatus.present,
    DateTime(2025, 8, 15): AttendanceStatus.late,
    DateTime(2025, 8, 16): AttendanceStatus.present,
    DateTime(2025, 8, 17): AttendanceStatus.earlyCheckout,
    DateTime(2025, 8, 18): AttendanceStatus.onLeave,
    DateTime(2025, 8, 19): AttendanceStatus.present,
    DateTime(2025, 8, 20): AttendanceStatus.present,
  };

  AttendanceStatus? _getStatus(DateTime day) =>
      _attendanceData[DateTime(day.year, day.month, day.day)];

  int _countStatus(AttendanceStatus status) =>
      _attendanceData.values.where((s) => s == status).length;

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      _selectedDay = day;
      _focusedDay = focusedDay;
    });
  }

  Widget _buildDayCell(DateTime day, bool isSelected, bool isOutside) {
    final status = _getStatus(day);
    Color bgColor = Colors.transparent;
    Color textColor = isOutside ? Colors.grey.shade400 : Colors.black87;
    bool showFlag = false;

    if (isSelected) {
      bgColor = const Color(0xFF4F46E5);
      textColor = Colors.white;
    } else if (status != null) {
      bgColor = status.bgColor;
      textColor = status.textColor;
      showFlag = status == AttendanceStatus.absent;
    }

    return Container(
      margin: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              '${day.day}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
          if (showFlag && !isSelected)
            const Positioned(
              top: 3,
              right: 3,
              child: Text('🚩', style: TextStyle(fontSize: 7)),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ── Uses its own SingleChildScrollView so parent Expanded works fine ──
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // ── Calendar ────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TableCalendar(
              focusedDay: _focusedDay,
              firstDay: DateTime(2024),
              lastDay: DateTime(2050),
              availableGestures: AvailableGestures.all,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: _onDaySelected,
              onPageChanged: (fd) => setState(() => _focusedDay = fd),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                leftChevronIcon: Icon(Icons.chevron_left, size: 22),
                rightChevronIcon: Icon(Icons.chevron_right, size: 22),
                titleTextStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
                headerPadding: EdgeInsets.symmetric(vertical: 12),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6B7280),
                ),
                weekendStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6B7280),
                ),
              ),
              calendarStyle: const CalendarStyle(
                outsideDaysVisible: true,
                cellMargin: EdgeInsets.all(2),
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (ctx, day, fd) =>
                    _buildDayCell(day, false, false),
                selectedBuilder: (ctx, day, fd) =>
                    _buildDayCell(day, true, false),
                todayBuilder: (ctx, day, fd) =>
                    _buildDayCell(day, isSameDay(_selectedDay, day), false),
                outsideBuilder: (ctx, day, fd) =>
                    _buildDayCell(day, false, true),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ── Summary Row 1 ────────────────────────────────────────────────
          Row(
            children: [
              _summaryCard(
                AttendanceStatus.present,
                _countStatus(AttendanceStatus.present),
              ),
              const SizedBox(width: 10),
              _summaryCard(
                AttendanceStatus.absent,
                _countStatus(AttendanceStatus.absent),
              ),
              const SizedBox(width: 10),
              _summaryCard(
                AttendanceStatus.onLeave,
                _countStatus(AttendanceStatus.onLeave),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Summary Row 2 ────────────────────────────────────────────────
          Row(
            children: [
              _summaryCard(
                AttendanceStatus.late,
                _countStatus(AttendanceStatus.late),
              ),
              const SizedBox(width: 10),
              _summaryCard(
                AttendanceStatus.earlyCheckout,
                _countStatus(AttendanceStatus.earlyCheckout),
              ),
              const SizedBox(width: 10),
              // empty spacer to balance the 3-column grid
              Expanded(child: const SizedBox()),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _summaryCard(AttendanceStatus status, int count) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    status.label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: status.dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
