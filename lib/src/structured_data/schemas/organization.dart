import '../json_ld.dart';

/// Schema.org Organization structured data.
///
/// Helps Google understand your brand and show knowledge panels.
///
/// ```dart
/// OrganizationSchema(
///   name: 'My Company',
///   url: 'https://mycompany.com',
///   logo: 'https://mycompany.com/logo.png',
///   sameAs: [
///     'https://twitter.com/mycompany',
///     'https://linkedin.com/company/mycompany',
///   ],
/// )
/// ```
///
/// See: https://schema.org/Organization
class OrganizationSchema extends JsonLdSchema {
  final String name;
  final String? url;
  final String? logo;
  final String? description;
  final String? email;
  final String? telephone;
  final List<String>? sameAs;
  final PostalAddress? address;
  final ContactPoint? contactPoint;
  final String? foundingDate;
  final String? numberOfEmployees;

  const OrganizationSchema({
    required this.name,
    this.url,
    this.logo,
    this.description,
    this.email,
    this.telephone,
    this.sameAs,
    this.address,
    this.contactPoint,
    this.foundingDate,
    this.numberOfEmployees,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      '@type': 'Organization',
      'name': name,
      if (url != null) 'url': url,
      if (logo != null) 'logo': {'@type': 'ImageObject', 'url': logo},
      if (description != null) 'description': description,
      if (email != null) 'email': email,
      if (telephone != null) 'telephone': telephone,
      if (sameAs != null && sameAs!.isNotEmpty) 'sameAs': sameAs,
      if (address != null) 'address': address!.toMap(),
      if (contactPoint != null) 'contactPoint': contactPoint!.toMap(),
      if (foundingDate != null) 'foundingDate': foundingDate,
      if (numberOfEmployees != null)
        'numberOfEmployees': {
          '@type': 'QuantitativeValue',
          'value': numberOfEmployees,
        },
    };
  }
}

/// Schema.org PostalAddress
///
/// See: https://schema.org/PostalAddress
class PostalAddress {
  final String? streetAddress;
  final String? addressLocality;
  final String? addressRegion;
  final String? postalCode;
  final String? addressCountry;

  const PostalAddress({
    this.streetAddress,
    this.addressLocality,
    this.addressRegion,
    this.postalCode,
    this.addressCountry,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'PostalAddress',
    if (streetAddress != null) 'streetAddress': streetAddress,
    if (addressLocality != null) 'addressLocality': addressLocality,
    if (addressRegion != null) 'addressRegion': addressRegion,
    if (postalCode != null) 'postalCode': postalCode,
    if (addressCountry != null) 'addressCountry': addressCountry,
  };
}

/// Schema.org ContactPoint
///
/// See: https://schema.org/ContactPoint
class ContactPoint {
  final String telephone;
  final String contactType;
  final List<String>? areaServed;
  final List<String>? availableLanguage;
  final String? email;

  const ContactPoint({
    required this.telephone,
    required this.contactType,
    this.areaServed,
    this.availableLanguage,
    this.email,
  });

  Map<String, dynamic> toMap() => {
    '@type': 'ContactPoint',
    'telephone': telephone,
    'contactType': contactType,
    if (areaServed != null) 'areaServed': areaServed,
    if (availableLanguage != null) 'availableLanguage': availableLanguage,
    if (email != null) 'email': email,
  };
}
