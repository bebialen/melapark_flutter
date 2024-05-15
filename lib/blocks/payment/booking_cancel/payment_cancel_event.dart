abstract class BookingCancelEvent {
  const BookingCancelEvent();
}

class PostBookingCancel extends BookingCancelEvent {
  final String bookingid;
  final String paymentid;
  final String razorpayid;
  const PostBookingCancel(
     this.bookingid, this.paymentid, this.razorpayid);
}
