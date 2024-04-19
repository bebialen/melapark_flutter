import 'package:equatable/equatable.dart';

class BookingDetailsEntity extends Equatable {
  final int logCode;
  final String logMsg;

  const BookingDetailsEntity({
    required this.logCode,
    required this.logMsg,
  });

  @override
  List<Object?> get props => [logCode, logMsg];
}
