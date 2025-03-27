abstract class BookingConfirmEvent {
  const BookingConfirmEvent();
}

class ShowReviewDialogEvent extends BookingConfirmEvent {}


class PostBookingConfirm extends BookingConfirmEvent {
  final String bookingid;
  final int paymentid;
  final String razorpayid;
  final double amount;
  final String paymentType;
  const PostBookingConfirm(this.bookingid, this.paymentid, this.razorpayid,
      this.amount, this.paymentType);
}
