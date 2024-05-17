abstract class BookingExtendCancelEvent {
  const BookingExtendCancelEvent();
}

class PostBookingExtendCancel extends BookingExtendCancelEvent {
  final String bookingid;
  final String paymentid;
  final String duration;
  const PostBookingExtendCancel(
      this.bookingid, this.paymentid, this.duration);
}