abstract class RefundRequestedEvent {

}
class PostRefundRequested extends RefundRequestedEvent {
  final String bookingid;
  final String payid;
  final String amount;
  final String charges;
  final String canceltime;

  PostRefundRequested(this.bookingid, this.payid, this.amount, this.charges,
      this.canceltime);
}