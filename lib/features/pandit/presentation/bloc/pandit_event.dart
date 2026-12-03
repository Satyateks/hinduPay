import '../../domain/entities/pandit.dart';

abstract class PanditEvent {
  const PanditEvent();
}

/// Loads the grid listing of pooja services.
class LoadPoojaServicesEvent extends PanditEvent {
  const LoadPoojaServicesEvent();
}

/// Legacy pandit list fetch (kept for backwards compat).
class FetchPanditsEvent extends PanditEvent {
  final String? poojaFilter;
  const FetchPanditsEvent({this.poojaFilter});
}

/// Initialises the booking flow for a chosen pooja service.
class InitBookingFlowEvent extends PanditEvent {
  final PanditPoojaService service;
  const InitBookingFlowEvent(this.service);
}

class SelectServiceModeEvent extends PanditEvent {
  final PanditServiceMode mode;
  const SelectServiceModeEvent(this.mode);
}

class SelectBookingDateEvent extends PanditEvent {
  final int dateIndex;
  const SelectBookingDateEvent(this.dateIndex);
}

class SelectTimeSlotEvent extends PanditEvent {
  final String slotId;
  const SelectTimeSlotEvent(this.slotId);
}

class SelectPaymentModeEvent extends PanditEvent {
  final PanditPaymentMode mode;
  const SelectPaymentModeEvent(this.mode);
}

class ToggleIncludeSamagriEvent extends PanditEvent {
  const ToggleIncludeSamagriEvent();
}

class LoadSamagriEvent extends PanditEvent {
  final PanditPoojaService? service;
  const LoadSamagriEvent({this.service});
}

class UpdateSamagriQuantityEvent extends PanditEvent {
  final String itemId;
  final int delta;
  const UpdateSamagriQuantityEvent({required this.itemId, required this.delta});
}

class ToggleSamagriFavoriteEvent extends PanditEvent {
  final String itemId;
  const ToggleSamagriFavoriteEvent(this.itemId);
}

class PlaceBookingEvent extends PanditEvent {
  const PlaceBookingEvent();
}

/// Legacy booking event (kept for backwards compat).
class BookPanditEvent extends PanditEvent {
  final String panditId;
  final String poojaName;
  final DateTime date;
  const BookPanditEvent({
    required this.panditId,
    required this.poojaName,
    required this.date,
  });
}
