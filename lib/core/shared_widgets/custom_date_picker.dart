import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../helpers/extensions/date_time_ex.dart';
import 'app_button/app_button.dart';
import 'text/app_text.dart';
import 'text/app_text_style_enum.dart';
import '../theme/app_colors.dart';
import '../../generated/translations.g.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

typedef OnSelectDate = void Function(DateTime dateTime);

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker(
      {super.key, this.initialDate, required this.onSelectDate});
  final DateTime? initialDate;
  final OnSelectDate onSelectDate;

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  @override
  void initState() {
    if (widget.initialDate != null) {
      setState(() {
        _selectedDay = widget.initialDate;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        children: [
          Container(
            width: 345.w,
            height: 370.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Color(0x29000000),
                  blurRadius: 5,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: Container(
              padding: EdgeInsets.all(16.w),
              child: TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.now(),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                  // widget.onSelectDate(selectedDay);
                },
                calendarFormat: CalendarFormat.month,
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: GoogleFonts.poppins(
                    color: Color(0xff505050),
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  leftChevronIcon:
                      Icon(Icons.chevron_left, color: AppColors.primaryColor),
                  rightChevronIcon:
                      Icon(Icons.chevron_right, color: AppColors.primaryColor),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekendStyle: TextStyle(color: Colors.pinkAccent),
                  weekdayStyle: TextStyle(color: Colors.black),
                ),
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Color(0xffF34900),
                    ),
                  ),
                  todayTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                    color: Color(0xffF34900),
                  ),
                  selectedDecoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          Gap(20.h),
          AppText(
            title: _selectedDay?.formatDate() ?? "",
            style: AppTextStyle.poppinsBlackW500F16,
            isTranslated: false,
          ),
          Gap(20.h),
          AppButton.basic(
            onTap: () {
              widget.onSelectDate(_selectedDay!);
              Navigator.pop(context);
            },
            title: LocaleKeys.apply,
            appButtonConfig: AppButtonConfig(
              width: 345.w,
              height: 50.h,
            ),
          ),
        ],
      ),
    );
  }
}
