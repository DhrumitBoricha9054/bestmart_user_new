import 'package:event_bus/event_bus.dart';

EventBus eventBus = EventBus();

class LocationChangeEvent {
  String city;
  String pincode;
  String locationId;

  LocationChangeEvent(this.city, this.pincode,this.locationId);
}

class OnGetCurrentLocation {
  double inquiryLat,inquiryLong;
  OnGetCurrentLocation(this.inquiryLat, this.inquiryLong);
}
