import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';

class SearchFlightsScreen extends StatefulWidget {
  const SearchFlightsScreen({super.key});

  @override
  State<SearchFlightsScreen> createState() => _SearchFlightsScreenState();
}

class _SearchFlightsScreenState extends State<SearchFlightsScreen> {
  @override
  Widget build(BuildContext context) {
    DateTime _selectedDate = DateTime.now();
    Color? activeGreenColor = Colors.green;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.more_horiz_outlined),
          ),
        ],
        leading: Container(child: Icon(Icons.arrow_back_ios_new)),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Container(
          margin: EdgeInsets.symmetric(horizontal: 120),
          child: Text("Search"),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Column(
          children: [
            //container
            Container(
              padding: EdgeInsets.all(16),
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromRGBO(203, 231, 118, 1),
                shape: BoxShape.rectangle,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "USA",
                            style: TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Chicago",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        child: Row(
                          spacing: 5,
                          children: [
                            Text("--------"),
                            Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.flight_takeoff_outlined),
                            ),
                            Text("---------"),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            "IDN",
                            style: TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Jakarta",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 45,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black,
                            shape: BoxShape.rectangle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Search Flights",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.swap_horiz_sharp, size: 30),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            //suite
            Container(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select Date",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            //  Calendrier horizontal avec le package easy_date_timeline
            EasyDateTimeLine(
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
                    color: activeGreenColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: activeGreenColor.withValues(alpha: 0.35),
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
          ],
        ),
      ),
    );
  }
}
