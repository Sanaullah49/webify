import '../json_ld.dart';
import 'organization.dart';

/// Schema.org Event structured data.
///
/// For conferences, webinars, meetups, concerts, etc.
/// Shows event rich results in Google Search.
///
/// ```dart
/// EventSchema(
///   name: 'FlutterCon 2025',
///   startDate: '2025-07-15T09:00:00+02:00',
///   endDate: '2025-07-17T18:00:00+02:00',
///   location: EventLocation(
///     name: 'Convention Center',
///     address: PostalAddress(addressLocality: 'Berlin', addressCountry: 'DE'),
///   ),
///   description: 'The biggest Flutter conference in Europe',
///   image: 'https://fluttercon.dev/og.png',
///   organizer: EventOrganizer(name: 'Flutter Community'),
///   eventStatus: EventStatus.scheduled,
///   eventAttendanceMode: EventAttendanceMode.offline,
/// )
/// ```
///
/// See: https://schema.org/Event
class EventSchema extends JsonLdSchema {
  final String name;
  final String startDate;
  final String? endDate;
  final String? description;
  final String? image;
  final String? url;
  final EventLocation? location;
  final EventOrganizer? organizer;
  final List<EventPerformer>? performers;
  final EventOffer? offer;
  final EventStatus? eventStatus;
  final EventAttendanceMode? eventAttendanceMode;
  final String? previousStartDate;

  const EventSchema({
    required this.name,
    required this.startDate,
    this.endDate,
    this.description,
    this.image,
    this.url,
    this.location,
    this.organizer,
    this.performers,
    this.offer,
    this.eventStatus,
    this.eventAttendanceMode,
    this.previousStartDate,
  });

  @override
  Map<String, dynamic> toMap() => {
    '@type': 'Event',
    'name': name,
    'startDate': startDate,
    if (endDate != null) 'endDate': endDate,
    if (description != null) 'description': description,
    if (image != null) 'image': image,
    if (url != null) 'url': url,
    if (location != null) 'location': location!.toMap(),
    if (organizer != null) 'organizer': organizer!.toMap(),
    if (performers != null && performers!.isNotEmpty)
      'performer': performers!.map((p) => p.toMap()).toList(),
    if (offer != null) 'offers': offer!.toMap(),
    if (eventStatus != null) 'eventStatus': eventStatus!.url,
    if (eventAttendanceMode != null)
      'eventAttendanceMode': eventAttendanceMode!.url,
    if (previousStartDate != null) 'previousStartDate': previousStartDate,
  };
}

/// Event location — physical or virtual
class EventLocation {
  final String name;
  final PostalAddress? address;
  final String? url; // For virtual events

  const EventLocation({required this.name, this.address, this.url});

  Map<String, dynamic> toMap() {
    if (url != null) {
      // Virtual event
      return {'@type': 'VirtualLocation', 'url': url};
    }
    return {
      '@type': 'Place',
      'name': name,
      if (address != null) 'address': address!.toMap(),
    };
  }
}

/// Event organizer
class EventOrganizer {
  final String name;
  final String? url;

  const EventOrganizer({required this.name, this.url});

  Map<String, dynamic> toMap() => {
    '@type': 'Organization',
    'name': name,
    if (url != null) 'url': url,
  };
}

/// Event performer
class EventPerformer {
  final String name;
  final String? url;

  const EventPerformer({required this.name, this.url});

  Map<String, dynamic> toMap() => {
    '@type': 'Person',
    'name': name,
    if (url != null) 'url': url,
  };
}

/// Event ticket/offer info
class EventOffer {
  final String price;
  final String currency;
  final String? url;
  final String? validFrom;
  final String? availability;

  const EventOffer({
    required this.price,
    this.currency = 'USD',
    this.url,
    this.validFrom,
    this.availability,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'Offer',
    'price': price,
    'priceCurrency': currency,
    if (url != null) 'url': url,
    if (validFrom != null) 'validFrom': validFrom,
    if (availability != null)
      'availability': 'https://schema.org/$availability',
  };
}

/// Event status
enum EventStatus {
  scheduled('https://schema.org/EventScheduled'),
  cancelled('https://schema.org/EventCancelled'),
  movedOnline('https://schema.org/EventMovedOnline'),
  postponed('https://schema.org/EventPostponed'),
  rescheduled('https://schema.org/EventRescheduled');

  final String url;
  const EventStatus(this.url);
}

/// Event attendance mode
enum EventAttendanceMode {
  offline('https://schema.org/OfflineEventAttendanceMode'),
  online('https://schema.org/OnlineEventAttendanceMode'),
  mixed('https://schema.org/MixedEventAttendanceMode');

  final String url;
  const EventAttendanceMode(this.url);
}
