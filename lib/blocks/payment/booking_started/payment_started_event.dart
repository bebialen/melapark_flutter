
abstract class BookingStartedEvent {

}

class PostBookingStarted extends BookingStartedEvent {

  final String token;
  final String parkingspaceid;
  final String vehid;
  final String bookingdate;
  final String bookingtime;
  final String duration;
  final String amount;
  PostBookingStarted(this.token, this.parkingspaceid, this.vehid, this.bookingdate, this.bookingtime, this.duration, this.amount);


}