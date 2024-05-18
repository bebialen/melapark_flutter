abstract class BookingExtendConfirmEvent {
  const BookingExtendConfirmEvent();
}

class PostBookingExtendConfirm extends BookingExtendConfirmEvent {
  final String bookingid;
  final String razorpayid;
  final String paymentid;
  final String duration;
  const PostBookingExtendConfirm(this.bookingid, this.razorpayid,this.paymentid,this.duration,);
}