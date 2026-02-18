import '../json_ld.dart';
import 'organization.dart';

/// Schema.org LocalBusiness structured data.
///
/// For businesses with a physical location. Shows in Google Maps
/// and local search results.
///
/// ```dart
/// LocalBusinessSchema(
///   name: 'My Restaurant',
///   businessType: LocalBusinessType.restaurant,
///   address: PostalAddress(
///     streetAddress: '123 Main St',
///     addressLocality: 'Springfield',
///     addressRegion: 'IL',
///     postalCode: '62701',
///     addressCountry: 'US',
///   ),
///   telephone: '+1-555-0123',
///   openingHours: [
///     OpeningHours(dayOfWeek: 'Monday', opens: '08:00', closes: '22:00'),
///     OpeningHours(dayOfWeek: 'Tuesday', opens: '08:00', closes: '22:00'),
///   ],
///   priceRange: '\$\$',
///   geo: GeoCoordinates(latitude: 39.7817, longitude: -89.6501),
/// )
/// ```
///
/// See: https://schema.org/LocalBusiness
class LocalBusinessSchema extends JsonLdSchema {
  final String name;
  final LocalBusinessType? businessType;
  final String? description;
  final String? url;
  final String? image;
  final String? telephone;
  final String? email;
  final PostalAddress? address;
  final GeoCoordinates? geo;
  final List<OpeningHours>? openingHours;
  final String? priceRange;
  final List<String>? sameAs;
  final String? menu;
  final List<String>? servesCuisine;
  final String? currenciesAccepted;
  final String? paymentAccepted;

  const LocalBusinessSchema({
    required this.name,
    this.businessType,
    this.description,
    this.url,
    this.image,
    this.telephone,
    this.email,
    this.address,
    this.geo,
    this.openingHours,
    this.priceRange,
    this.sameAs,
    this.menu,
    this.servesCuisine,
    this.currenciesAccepted,
    this.paymentAccepted,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      '@type': businessType?.value ?? 'LocalBusiness',
      'name': name,
      if (description != null) 'description': description,
      if (url != null) 'url': url,
      if (image != null) 'image': image,
      if (telephone != null) 'telephone': telephone,
      if (email != null) 'email': email,
      if (address != null) 'address': address!.toMap(),
      if (geo != null) 'geo': geo!.toMap(),
      if (openingHours != null && openingHours!.isNotEmpty)
        'openingHoursSpecification': openingHours!
            .map((o) => o.toMap())
            .toList(),
      if (priceRange != null) 'priceRange': priceRange,
      if (sameAs != null && sameAs!.isNotEmpty) 'sameAs': sameAs,
      if (menu != null) 'menu': menu,
      if (servesCuisine != null && servesCuisine!.isNotEmpty)
        'servesCuisine': servesCuisine,
      if (currenciesAccepted != null) 'currenciesAccepted': currenciesAccepted,
      if (paymentAccepted != null) 'paymentAccepted': paymentAccepted,
    };
  }
}

/// Common local business types
enum LocalBusinessType {
  localBusiness('LocalBusiness'),
  restaurant('Restaurant'),
  barOrPub('BarOrPub'),
  cafeOrCoffeeShop('CafeOrCoffeeShop'),
  fastFoodRestaurant('FastFoodRestaurant'),
  store('Store'),
  clothingStore('ClothingStore'),
  electronicsStore('ElectronicsStore'),
  groceryStore('GroceryStore'),
  hardwareStore('HardwareStore'),
  hobbyShop('HobbyShop'),
  homeGoodsStore('HomeGoodsStore'),
  jewelryStore('JewelryStore'),
  shoeStore('ShoeStore'),
  sportingGoodsStore('SportingGoodsStore'),
  automotiveBusiness('AutomotiveBusiness'),
  autoBodyShop('AutoBodyShop'),
  autoDealer('AutoDealer'),
  autoRepair('AutoRepair'),
  gasStation('GasStation'),
  healthAndBeautyBusiness('HealthAndBeautyBusiness'),
  beautySalon('BeautySalon'),
  daySpa('DaySpa'),
  hairSalon('HairSalon'),
  healthClub('HealthClub'),
  dentist('Dentist'),
  medicalBusiness('MedicalBusiness'),
  pharmacy('Pharmacy'),
  physician('Physician'),
  realEstateAgent('RealEstateAgent'),
  travelAgency('TravelAgency'),
  financialService('FinancialService'),
  legalService('LegalService'),
  professionalService('ProfessionalService');

  final String value;
  const LocalBusinessType(this.value);
}

/// Geographic coordinates
class GeoCoordinates {
  final double latitude;
  final double longitude;

  const GeoCoordinates({required this.latitude, required this.longitude});

  Map<String, dynamic> toMap() => {
    '@type': 'GeoCoordinates',
    'latitude': latitude,
    'longitude': longitude,
  };
}

/// Opening hours specification
class OpeningHours {
  final String dayOfWeek;
  final String opens;
  final String closes;

  const OpeningHours({
    required this.dayOfWeek,
    required this.opens,
    required this.closes,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'OpeningHoursSpecification',
    'dayOfWeek': 'https://schema.org/$dayOfWeek',
    'opens': opens,
    'closes': closes,
  };
}
