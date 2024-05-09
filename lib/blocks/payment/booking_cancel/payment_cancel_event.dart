abstract class BookingCancelEvent {
  const BookingCancelEvent();
}

class PostBookingCancel extends BookingCancelEvent {
  final String token;
  final String bookingid;
  final String paymentid;
  final String razorpayid;
  const PostBookingCancel(
      this.token, this.bookingid, this.paymentid, this.razorpayid);
}
