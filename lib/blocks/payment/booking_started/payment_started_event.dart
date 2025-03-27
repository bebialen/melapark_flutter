abstract class BookingStartedEvent {}

class PostBookingStarted extends BookingStartedEvent {
  final String parkingspaceid;
  final String vehid;
  final String bookingdate;
  final String bookingtime;
  final String duration;
  final String amount;
  PostBookingStarted(this.parkingspaceid, this.vehid, this.bookingdate,
      this.bookingtime, this.duration, this.amount);
}



// Define the new event for showing the dialog
// class ShowReviewDialogEvent extends BookingStartedEvent {}

// Define a new state for the dialog visibility
