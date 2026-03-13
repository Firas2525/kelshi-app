import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../configs/app_colors.dart';
import '../../../../../generated/l10n.dart';
import 'package:intl/intl.dart';
import '../../../../../core/general_models/home_service_model/available_hours_model.dart';
import '../../../../../core/general_models/home_service_model/service_schedule.dart';

class HsBookWidgetDatePick extends StatefulWidget {
  final void Function(DateTime dateTime)? onChanged;
  final List<ServiceSchedule> schedules;

  const HsBookWidgetDatePick({
    super.key,
    required this.schedules,
    this.onChanged,
  });

  @override
  State<HsBookWidgetDatePick> createState() => _HsBookWidgetDatePickState();
}

class _HsBookWidgetDatePickState extends State<HsBookWidgetDatePick> {
  // ⬇️ make it mutable, not late final
  List<ServiceSchedule> _sortedSchedules = [];

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  AvailableHoursModel? _selectedSlot;
  List<AvailableHoursModel> _daySlots = [];

  @override
  void initState() {
    super.initState();
    _rebuildSchedules();
  }

  /// Rebuild internal schedules list from widget.schedules
  void _rebuildSchedules() {
    _sortedSchedules = [...widget.schedules]
      ..removeWhere((s) => s.date == null)
      ..sort((a, b) {
        final da = _safeParseDate(a.date);
        final db = _safeParseDate(b.date);
        return da.compareTo(db);
      });

    if (_sortedSchedules.isNotEmpty) {
      _selectedDay ??= _safeParseDate(_sortedSchedules.first.date);
    } else {
      final now = DateTime.now();
      _selectedDay ??= DateTime(now.year, now.month, now.day);
    }

    _focusedDay = _selectedDay!;
    _updateSlotsForSelectedDay();
  }

  @override
  void didUpdateWidget(covariant HsBookWidgetDatePick oldWidget) {
    super.didUpdateWidget(oldWidget);

    // When parent passes new schedules (API loaded), update internal state
    if (!listEquals(oldWidget.schedules, widget.schedules)) {
      _rebuildSchedules();
    }
  }

  // Safely parse date string; support "2025-11-23" and full ISO strings
  DateTime _safeParseDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return DateTime.now();
    }

    try {
      // Handles "2025-11-23" and "2025-11-23T00:00:00Z"
      return DateTime.parse(dateStr);
    } catch (_) {
      // Fallback if format is weird
      try {
        return DateFormat('yyyy-MM-dd').parse(dateStr);
      } catch (_) {
        return DateTime.now();
      }
    }
  }

  TimeOfDay? _parseTimeOfDay(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty) return null;

    // Force English locale because your time string is like "09:00 AM"
    final dt = DateFormat('hh:mm a', 'en').parse(timeStr);

    return TimeOfDay.fromDateTime(dt);
  }

  /// Compare actual DateTime dates instead of raw strings
  ServiceSchedule? _findScheduleForDay(DateTime day) {
    if (_sortedSchedules.isEmpty) return null;

    final target = DateTime(day.year, day.month, day.day);

    for (final s in _sortedSchedules) {
      if (s.date == null) continue;
      final d = _safeParseDate(s.date);
      final onlyDate = DateTime(d.year, d.month, d.day);
      if (onlyDate == target) return s;
    }
    return null;
  }

  void _updateSlotsForSelectedDay() {
    if (_selectedDay == null) {
      setState(() {
        _daySlots = [];
        _selectedSlot = null;
      });
      return;
    }

    final schedule = _findScheduleForDay(_selectedDay!);

    setState(() {
      _daySlots = List<AvailableHoursModel>.from(
        schedule?.availableHours ?? const [],
      );
      _selectedSlot = null;
    });
  }

  void _onSelectTime(AvailableHoursModel slot) {
    setState(() => _selectedSlot = slot);

    if (widget.onChanged != null && _selectedDay != null) {
      final tod = _parseTimeOfDay(slot.startTime) ??
          const TimeOfDay(hour: 0, minute: 0);

      final d = _selectedDay!;
      final dateTime = DateTime(
        d.year,
        d.month,
        d.day,
        tod.hour,
        tod.minute,
      );

      widget.onChanged!(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    final firstDay = _sortedSchedules.isNotEmpty
        ? _safeParseDate(_sortedSchedules.first.date)
        : DateTime.utc(2020, 1, 1);
    final lastDay = _sortedSchedules.isNotEmpty
        ? _safeParseDate(_sortedSchedules.last.date)
        : DateTime.utc(2030, 12, 31);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isLight ? Colors.white : Colors.white12,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --------- Date picker ----------
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).selectDate,
                style: AppFontStyle(fontSize: 18).getFontStyle(),
              ),
              const SizedBox(height: 10),
              TableCalendar(
                firstDay: firstDay,
                lastDay: lastDay,
                focusedDay: _focusedDay,
                calendarFormat: CalendarFormat.month,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                startingDayOfWeek: StartingDayOfWeek.monday,
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  defaultTextStyle: AppFontStyle().getFontStyle(),
                  todayTextStyle: AppFontStyle().getFontStyle(),
                  holidayTextStyle: AppFontStyle().getFontStyle(),
                  selectedTextStyle: AppFontStyle().getFontStyle(),
                  outsideTextStyle: AppFontStyle().getFontStyle(),
                ),
                headerStyle: HeaderStyle(
                  titleTextStyle: AppFontStyle().getFontStyle(),
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                // Mark days that have slots
                eventLoader: (day) {
                  final s = _findScheduleForDay(day);
                  return s?.availableHours ?? const [];
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = DateTime(
                      selectedDay.year,
                      selectedDay.month,
                      selectedDay.day,
                    );
                    _focusedDay = focusedDay;
                  });
                  _updateSlotsForSelectedDay();
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          // --------- Time slots ----------
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).SelectTimeFromAvailableTimes,
                style: AppFontStyle(fontSize: 18).getFontStyle(),
              ),
              const SizedBox(height: 20),
              if (_daySlots.isEmpty)
                Text(
                  'No available times for this day',
                  style: AppFontStyle().getFontStyle(),
                )
              else
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  spacing: 8,
                  runSpacing: 8,
                  children: _daySlots.map((slot) {
                    final bool isSelected = _selectedSlot == slot;

                    final label = slot.startTime ?? '';

                    return GestureDetector(
                      onTap: () => _onSelectTime(slot),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: isSelected
                              ? AppColors.primary
                              : isLight
                                  ? Colors.white
                                  : Colors.white12,
                          border: Border.all(
                            width: 0.6,
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Text(
                          label,
                          style: AppFontStyle(fontWeight: FontWeight.bold)
                              .getFontStyle(),
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
