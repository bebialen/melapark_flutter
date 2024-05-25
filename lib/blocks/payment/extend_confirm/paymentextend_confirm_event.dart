abstract class BookingExtendConfirmEvent {
  const BookingExtendConfirmEvent();
}

class PostBookingExtendConfirm extends BookingExtendConfirmEvent {
  final String bookingid;
  final String razorpayid;
  final int paymentid;
  final String duration;
  final String paytype;
  const PostBookingExtendConfirm(this.bookingid, this.razorpayid,this.paymentid,this.duration, this.paytype,);
}