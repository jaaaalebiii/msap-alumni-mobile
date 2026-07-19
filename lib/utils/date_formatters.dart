import 'package:intl/intl.dart';

String formatDate(DateTime date) {
  return DateFormat('dd MMM yyyy').format(date);
}

String formatDateTime(DateTime dateTime) {
  return DateFormat('dd MMM, hh:mm a').format(dateTime);
}
