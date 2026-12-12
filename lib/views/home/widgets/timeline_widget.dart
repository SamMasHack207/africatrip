import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';

// Création d'un widget réutilisable
class TimelineWidget extends StatefulWidget {
  final Color activeGreenColor;

  // 2. Constructeur
  TimelineWidget({super.key, required this.activeGreenColor});

  @override
  State<TimelineWidget> createState() => _TimelineWidgetState();
}

class _TimelineWidgetState extends State<TimelineWidget> {
  // 1. Déclaration des paramètres
  DateTime _selectedDate = DateTime.now();

  // 3. Construction de l'interface
  @override
  Widget build(BuildContext context) {
    return Container(
      //  Calendrier horizontal avec le package easy_date_timeline
      child: EasyDateTimeLine(
        initialDate: _selectedDate,
        onDateChange: (selectedDate) {
          setState(() {
            _selectedDate = selectedDate;
          });
        },
        headerProps: const EasyHeaderProps(
          showHeader: false, // On garde notre propre titre "Select Date"
        ),
        timeLineProps: const EasyTimeLineProps(
          hPadding: 0,
          separatorPadding: 12,
        ),
        dayProps: EasyDayProps(
          width: 58,
          height: 58,
          dayStructure: DayStructure.dayStrDayNum,
          activeDayStyle: DayStyle(
            decoration: BoxDecoration(
              color: widget.activeGreenColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.activeGreenColor.withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            dayStrStyle: const TextStyle(
              fontSize: 11,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            dayNumStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          inactiveDayStyle: const DayStyle(
            decoration: BoxDecoration(
              color: Color(0xFFF3ECE0),
              shape: BoxShape.circle,
            ),
            dayStrStyle: TextStyle(
              fontSize: 11,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
            dayNumStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          todayStyle: const DayStyle(
            decoration: BoxDecoration(
              color: Color(0xFFF3ECE0),
              shape: BoxShape.circle,
            ),
            dayStrStyle: TextStyle(
              fontSize: 11,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
            dayNumStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
