import 'package:easy_localization/easy_localization.dart';

extension DateExtentions on DateTime {
  String formatDate({String format = 'dd MMMM, y', local}) {
    final dateFormatter = DateFormat(format, local);
    return dateFormatter.format(this);
  }
}
