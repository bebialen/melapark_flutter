abstract class ExtendbookDetailsEvent {
  const ExtendbookDetailsEvent();
}

class GetExtendbookDetails extends ExtendbookDetailsEvent {
  final  String bookingid;
  GetExtendbookDetails(this.bookingid);
}
