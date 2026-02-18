import '../json_ld.dart';

/// Schema.org Person structured data.
///
/// For personal branding, author pages, team member pages, etc.
///
/// ```dart
/// PersonSchema(
///   name: 'John Doe',
///   jobTitle: 'Flutter Developer',
///   url: 'https://johndoe.dev',
///   image: 'https://johndoe.dev/photo.jpg',
///   sameAs: [
///     'https://twitter.com/johndoe',
///     'https://github.com/johndoe',
///   ],
/// )
/// ```
///
/// See: https://schema.org/Person
class PersonSchema extends JsonLdSchema {
  final String name;
  final String? url;
  final String? image;
  final String? email;
  final String? telephone;
  final String? jobTitle;
  final String? description;
  final String? worksFor;
  final String? alumniOf;
  final String? birthDate;
  final String? nationality;
  final List<String>? sameAs;
  final List<String>? knowsAbout;

  const PersonSchema({
    required this.name,
    this.url,
    this.image,
    this.email,
    this.telephone,
    this.jobTitle,
    this.description,
    this.worksFor,
    this.alumniOf,
    this.birthDate,
    this.nationality,
    this.sameAs,
    this.knowsAbout,
  });

  @override
  Map<String, dynamic> toMap() => {
    '@type': 'Person',
    'name': name,
    if (url != null) 'url': url,
    if (image != null) 'image': image,
    if (email != null) 'email': email,
    if (telephone != null) 'telephone': telephone,
    if (jobTitle != null) 'jobTitle': jobTitle,
    if (description != null) 'description': description,
    if (worksFor != null)
      'worksFor': {'@type': 'Organization', 'name': worksFor},
    if (alumniOf != null)
      'alumniOf': {'@type': 'EducationalOrganization', 'name': alumniOf},
    if (birthDate != null) 'birthDate': birthDate,
    if (nationality != null)
      'nationality': {'@type': 'Country', 'name': nationality},
    if (sameAs != null && sameAs!.isNotEmpty) 'sameAs': sameAs,
    if (knowsAbout != null && knowsAbout!.isNotEmpty) 'knowsAbout': knowsAbout,
  };
}
