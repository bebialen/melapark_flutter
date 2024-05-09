
abstract class BookingConfirmEvent {
  const BookingConfirmEvent();
}

class PostBookingConfirm extends BookingConfirmEvent {

  final String token;
  final String bookingid;
  final String paymentid;
  final String razorpayid;
  final String amount;
  const PostBookingConfirm(this.token, this.bookingid, this.paymentid, this.razorpayid, this.amount);

}