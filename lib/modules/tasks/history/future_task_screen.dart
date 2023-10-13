import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boxicons/flutter_boxicons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../models/task.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_text_style.dart';
import '../widgets/task_tile_widget.dart';
import 'calendar_tiles_widget.dart';
import 'cubit/calendar_cubit.dart';

class FutureTaskScreen extends StatelessWidget {
  const FutureTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CalendarCubit(),
      child: const _FutureTaskScreen(),
    );
  }
}

class _FutureTaskScreen extends HookWidget {
  const _FutureTaskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CalendarCubit>();
    final now = DateTime.now();

    useEffect(() {
      cubit.initialDate(DateTime(now.year, now.month, now.day + 1));
      return;
    });

    return Scaffold(
      backgroundColor: CustomColor.blue50,
      floatingActionButton: FloatingActionButton(
        backgroundColor: CustomColor.primary,
        onPressed: () {
          // showModalBottomSheet(
          //     isScrollControlled: true,
          //     backgroundColor: Colors.transparent,
          //     useSafeArea: true,
          //     context: context,
          //     builder: (context) {
          //       return Padding(
          //         padding: EdgeInsets.only(
          //             bottom: MediaQuery.of(context).viewInsets.bottom),
          //         child: const _AddUserSheet(),
          //       );
          //     });
        },
        child: const Icon(
          Boxicons.bx_plus,
          color: CustomColor.background,
        ),
      ),
      body: SafeArea(
        child: VStack([
          'Riwayat'
              .text
              .textStyle(CustomTextStyle.titleMedium)
              .color(CustomColor.text)
              .make()
              .p16(),
          VStack([
            16.heightBox,
            BlocConsumer<CalendarCubit, CalendarState>(
              listener: (context, state) {
                if (state.status.isChanged) {
                  // tCubit.initSetting();
                }
              },
              buildWhen: (previous, current) {
                if (current.status.isChanged) {
                  return true;
                } else {
                  return false;
                }
              },
              builder: (context, state) {
                return TableCalendar(
                  daysOfWeekVisible: false,
                  focusedDay: state.chosenDate,
                  firstDay: DateTime(now.year, now.month,
                      now.day + 1), //TODO: from first data exist
                  lastDay: DateTime(now.year + 2, now.month, now.day),
                  calendarFormat: CalendarFormat.week,
                  availableCalendarFormats: const {
                    CalendarFormat.week: 'compact'
                  },
                  selectedDayPredicate: (day) {
                    if (state.status.isInitial) {
                      return (DateTime(now.year, now.month, now.day + 1) ==
                          DateTime(day.year, day.month, day.day));
                    } else {
                      return state.chosenDate == day;
                    }
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    print(selectedDay);
                    cubit.changeChosenDate(selectedDay);
                  },
                  headerStyle: const HeaderStyle(
                    headerMargin: EdgeInsets.only(left: 16, right: 16),
                    formatButtonVisible: false,
                    leftChevronVisible: false,
                    rightChevronVisible: false,
                  ),
                  calendarStyle: const CalendarStyle(
                      tablePadding: EdgeInsets.symmetric(horizontal: 8)),
                  calendarBuilders: CalendarBuilders(
                    headerTitleBuilder: (context, date) {
                      final month = DateFormat('MMMM yyyy').format(date);
                      return HStack([
                        month.text
                            .textStyle(CustomTextStyle.titleMedium)
                            .make(),
                        8.heightBox,
                        const Icon(
                          Boxicons.bx_chevron_down,
                          size: 20,
                          color: CustomColor.neutral500,
                        )
                      ]);
                    },
                    selectedBuilder: (context, date, focusedDay) {
                      return CalendarTilesWidget(
                        date: date,
                        focusedDay: focusedDay,
                        isFocused: true,
                        isToday: false,
                      );
                    },
                    disabledBuilder: (context, date, focusedDay) {
                      return DisabledCalendarTiles(
                        date: date,
                        focusedDay: focusedDay,
                      );
                    },
                    todayBuilder: (context, date, focusedDay) {
                      return CalendarTilesWidget(
                        date: date,
                        focusedDay: focusedDay,
                        isFocused: false,
                        isToday: true,
                      );
                    },
                    defaultBuilder: (context, date, focusedDay) {
                      return CalendarTilesWidget(
                        date: date,
                        focusedDay: focusedDay,
                        isFocused: false,
                        isToday: false,
                      );
                    },
                  ),
                );
              },
            ),
            12.heightBox,
            BlocBuilder<CalendarCubit, CalendarState>(
              builder: (context, state) {
                // final date =
                //     DateFormat('dd MMMM yyyy').format(cubit.state.chosenDate);
                return VStack([
                  ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 5,
                          itemBuilder: (context, index) {
                            return TaskTileWidget(
                              task: Task(
                                  category: 'SIMPLE',
                                  moldName: 'CM-311 BOTTOM PLATE',
                                  item:
                                      'HS FOIL KURZ TXN 360 MAGENTA 75CMX122M',
                                  machine: 'INJ BPR 03 JSW 220T'),
                            );
                          })
                      .p16()
                      .box
                      .width(context.screenWidth)
                      .topRounded(value: 24)
                      .color(CustomColor.background)
                      .make()
                ]).scrollVertical().expand();
              },
            ),
          ])
              .box
              .width(context.screenWidth)
              .topRounded(value: 24)
              .color(CustomColor.background)
              .make()
              .expand(),
        ]),
      ),
    );
  }
}
