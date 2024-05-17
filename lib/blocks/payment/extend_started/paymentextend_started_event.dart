abstract class BookingExtendStartedEvent {}

class PostBookingExtendStarted extends BookingExtendStartedEvent {
  final String bookingid;
  final String duration;
  final String amount;
  PostBookingExtendStarted(this.bookingid,this.duration, this.amount);
}