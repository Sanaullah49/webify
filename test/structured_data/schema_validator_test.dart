import 'package:flutter_test/flutter_test.dart';
import 'package:webify_toolkit/webify.dart';

void main() {
  group('SchemaValidator', () {
    test('product missing name returns error', () {
      const schema = CustomSchema(data: {'@type': 'Product'});
      final issues = SchemaValidator.validate(schema);

      expect(
        issues.any(
          (i) => i.severity == IssueSeverity.error && i.field == 'name',
        ),
        isTrue,
      );
    });

    test('valid product passes required fields', () {
      const schema = ProductSchema(
        name: 'Widget',
        description: 'A widget',
        image: 'https://test.com/img.png',
        offer: ProductOffer(price: '10', currency: 'USD'),
        aggregateRating: AggregateRating(ratingValue: 4.5, reviewCount: 10),
      );

      final issues = SchemaValidator.validate(schema);
      final errors = issues.where((i) => i.severity == IssueSeverity.error);
      expect(errors, isEmpty);
    });

    test('article missing headline returns error', () {
      const schema = CustomSchema(data: {'@type': 'Article'});
      final issues = SchemaValidator.validate(schema);

      expect(
        issues.any(
          (i) => i.severity == IssueSeverity.error && i.field == 'headline',
        ),
        isTrue,
      );
    });

    test('FAQ with empty questions returns error', () {
      const schema = FaqSchema(questions: []);
      final issues = SchemaValidator.validate(schema);

      expect(issues.any((i) => i.severity == IssueSeverity.error), isTrue);
    });

    test('breadcrumb with one item returns warning', () {
      const schema = BreadcrumbSchema(items: [BreadcrumbItem(name: 'Home')]);

      final issues = SchemaValidator.validate(schema);
      expect(
        issues.any(
          (i) =>
              i.severity == IssueSeverity.warning &&
              i.field == 'itemListElement',
        ),
        isTrue,
      );
    });

    test('missing @type returns error', () {
      const schema = CustomSchema(data: {'name': 'Test'});
      final issues = SchemaValidator.validate(schema);

      expect(
        issues.any(
          (i) => i.severity == IssueSeverity.error && i.field == '@type',
        ),
        isTrue,
      );
    });

    test('valid organization passes', () {
      const schema = OrganizationSchema(
        name: 'Test Co',
        url: 'https://test.com',
        logo: 'https://test.com/logo.png',
      );

      final issues = SchemaValidator.validate(schema);
      final errors = issues.where((i) => i.severity == IssueSeverity.error);
      expect(errors, isEmpty);
    });
  });
}
