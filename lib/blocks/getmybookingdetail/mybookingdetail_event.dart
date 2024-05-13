abstract class MyBookingDetailEvent {
  const MyBookingDetailEvent();
}

class GetMyBookingDetail extends MyBookingDetailEvent {
  final String bookingId;
  const GetMyBookingDetail(this.bookingId);
}
