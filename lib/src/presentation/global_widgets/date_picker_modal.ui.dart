import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:rovvo/src/domain/services/services.dart';

Future<void> showDatePickerModalPopup({
  required BuildContext context,
  required void Function(String) onDatePicked,
  String dateFormat = 'yyyy-MM-dd',
  String? initialDate,
  int? maximumYear,
  DateTime? minimumDate,
  DateTime? maximumDate,
  int minimumYear = 1940,
  bool isCustom = false,
  CupertinoDatePickerMode mode = CupertinoDatePickerMode.date,
}) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (_) {
      return DatePickerModalUi(
        mode: mode,
        onDatePicked: onDatePicked,
        dateFormat: dateFormat,
        isCustom: isCustom,
        minimumYear: minimumYear,
        initialDate: initialDate,
        minimumDate: minimumDate,
        maximumDate: maximumDate,
        maximumYear: maximumYear,
      );
    },
  );
}

class DatePickerModalUi extends StatelessWidget {
  DatePickerModalUi({
    required this.onDatePicked,
    required this.dateFormat,
    required this.minimumYear,
    super.key,
    this.initialDate,
    this.maximumYear,
    this.maximumDate,
    this.minimumDate,
    this.isCustom = false,
    this.mode = CupertinoDatePickerMode.date,
  });

  final String? initialDate;
  final String dateFormat;
  final DateTime? minimumDate;
  final DateTime? maximumDate;
  final int minimumYear;
  final int? maximumYear;
  final bool isCustom;
  final CupertinoDatePickerMode mode;
  final void Function(String) onDatePicked;

  final _date = ''.obs;

  DateTime get _initialDateTime => isCustom
      ? DateTime(minimumYear)
      : initialDate == null
      ? DateTime(maximumYear ?? DateTime.now().year)
      : DateFormat(dateFormat).parse(
          initialDate!,
        );
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 4).r,
        child: CupertinoActionSheet(
          actions: [
            SizedBox(
              height: 180.r,
              child: CupertinoDatePicker(
                mode: mode,
                initialDateTime: _initialDateTime,
                onDateTimeChanged: (date) {
                  final formattedDate = isCustom ? date.toIso8601String() : DateFormat(dateFormat).format(date);
                  if (formattedDate.isEmpty) {
                    _date('');
                    return;
                  }
                  _date(formattedDate);
                },
                minimumDate: minimumDate,
                maximumDate: maximumDate,
                minimumYear: minimumYear,
                maximumYear: maximumYear ?? DateTime.now().year,
                dateOrder: DatePickerDateOrder.dmy,
              ),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              if (_date.value.isEmpty) {
                final formattedInitDate = isCustom
                    ? _initialDateTime.toIso8601String()
                    : DateFormat(dateFormat).format(_initialDateTime);

                //user chose to select initialDate
                onDatePicked(formattedInitDate);
              } else {
                onDatePicked(_date.value);
              }
              navigationService.goBack();
            },
            child: const Text(
              'Done',
            ),
          ),
        ),
      ),
    );
  }
}
