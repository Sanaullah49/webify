// lib/src/structured_data/schema_validator.dart

import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'json_ld.dart';

/// Validates JSON-LD schemas for common issues at development time.
///
/// This is NOT a replacement for Google's Rich Results Test,
/// but catches basic problems before you even deploy.
///
/// ```dart
/// final results = SchemaValidator.validate(mySchema);
/// for (final issue in results) {
///   print('${issue.severity}: ${issue.message}');
/// }
/// ```
class SchemaValidator {
  const SchemaValidator._();

  /// Validate a JSON-LD schema and return a list of issues found.
  static List<ValidationIssue> validate(JsonLdSchema schema) {
    final issues = <ValidationIssue>[];
    final map = schema.toMap();

    // Check @type exists
    if (!map.containsKey('@type')) {
      issues.add(
        const ValidationIssue(
          severity: IssueSeverity.error,
          message: 'Missing @type — every schema must have a @type field',
          field: '@type',
        ),
      );
      return issues; // Can't validate further without type
    }

    final type = map['@type'] as String;

    // Type-specific validation
    switch (type) {
      case 'Product':
        _validateProduct(map, issues);
        break;
      case 'Article':
      case 'NewsArticle':
      case 'BlogPosting':
      case 'TechArticle':
        _validateArticle(map, issues);
        break;
      case 'Organization':
        _validateOrganization(map, issues);
        break;
      case 'FAQPage':
        _validateFaq(map, issues);
        break;
      case 'BreadcrumbList':
        _validateBreadcrumb(map, issues);
        break;
      case 'LocalBusiness':
      case 'Restaurant':
      case 'Store':
        _validateLocalBusiness(map, issues);
        break;
      case 'Event':
        _validateEvent(map, issues);
        break;
    }

    // Validate JSON output
    try {
      final jsonStr = schema.toJsonLd();
      jsonDecode(jsonStr); // Make sure it's valid JSON
    } catch (e) {
      issues.add(
        ValidationIssue(
          severity: IssueSeverity.error,
          message: 'Generated JSON-LD is not valid JSON: $e',
        ),
      );
    }

    return issues;
  }

  /// Validate and print results (convenience for development)
  static void validateAndPrint(JsonLdSchema schema) {
    final issues = validate(schema);
    if (issues.isEmpty) {
      debugPrint(
        '[webify] ✅ Schema validation passed: ${schema.toMap()['@type']}',
      );
    } else {
      debugPrint('[webify] Schema validation for ${schema.toMap()['@type']}:');
      for (final issue in issues) {
        final icon = switch (issue.severity) {
          IssueSeverity.error => '❌',
          IssueSeverity.warning => '⚠️',
          IssueSeverity.info => 'ℹ️',
        };
        debugPrint('[webify]   $icon ${issue.message}');
      }
    }
  }

  static void _validateProduct(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    _requireField(map, 'name', issues, 'Product');
    _recommendField(map, 'description', issues, 'Product');
    _recommendField(map, 'image', issues, 'Product');

    if (!map.containsKey('offers')) {
      issues.add(
        const ValidationIssue(
          severity: IssueSeverity.warning,
          message: 'Product should have "offers" for rich snippets in Google',
          field: 'offers',
        ),
      );
    }

    if (!map.containsKey('aggregateRating') && !map.containsKey('review')) {
      issues.add(
        const ValidationIssue(
          severity: IssueSeverity.info,
          message:
              'Adding aggregateRating or review enables star ratings in search results',
          field: 'aggregateRating',
        ),
      );
    }
  }

  static void _validateArticle(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    _requireField(map, 'headline', issues, 'Article');
    _recommendField(map, 'image', issues, 'Article');
    _recommendField(map, 'datePublished', issues, 'Article');
    _recommendField(map, 'author', issues, 'Article');
    _recommendField(map, 'publisher', issues, 'Article');

    // Headline length check
    if (map.containsKey('headline')) {
      final headline = map['headline'] as String;
      if (headline.length > 110) {
        issues.add(
          const ValidationIssue(
            severity: IssueSeverity.warning,
            message:
                'Article headline should be under 110 characters for best display',
            field: 'headline',
          ),
        );
      }
    }
  }

  static void _validateOrganization(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    _requireField(map, 'name', issues, 'Organization');
    _recommendField(map, 'url', issues, 'Organization');
    _recommendField(map, 'logo', issues, 'Organization');
  }

  static void _validateFaq(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    if (!map.containsKey('mainEntity')) {
      issues.add(
        const ValidationIssue(
          severity: IssueSeverity.error,
          message: 'FAQPage requires mainEntity with question-answer pairs',
          field: 'mainEntity',
        ),
      );
    } else {
      final questions = map['mainEntity'] as List?;
      if (questions == null || questions.isEmpty) {
        issues.add(
          const ValidationIssue(
            severity: IssueSeverity.error,
            message: 'FAQPage must have at least one question',
            field: 'mainEntity',
          ),
        );
      }
    }
  }

  static void _validateBreadcrumb(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    if (!map.containsKey('itemListElement')) {
      issues.add(
        const ValidationIssue(
          severity: IssueSeverity.error,
          message: 'BreadcrumbList requires itemListElement',
          field: 'itemListElement',
        ),
      );
    } else {
      final items = map['itemListElement'] as List?;
      if (items == null || items.length < 2) {
        issues.add(
          const ValidationIssue(
            severity: IssueSeverity.warning,
            message: 'BreadcrumbList should have at least 2 items',
            field: 'itemListElement',
          ),
        );
      }
    }
  }

  static void _validateLocalBusiness(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    _requireField(map, 'name', issues, 'LocalBusiness');
    _recommendField(map, 'address', issues, 'LocalBusiness');
    _recommendField(map, 'telephone', issues, 'LocalBusiness');
    _recommendField(map, 'openingHoursSpecification', issues, 'LocalBusiness');
  }

  static void _validateEvent(
    Map<String, dynamic> map,
    List<ValidationIssue> issues,
  ) {
    _requireField(map, 'name', issues, 'Event');
    _requireField(map, 'startDate', issues, 'Event');
    _recommendField(map, 'location', issues, 'Event');
    _recommendField(map, 'description', issues, 'Event');
    _recommendField(map, 'image', issues, 'Event');
  }

  static void _requireField(
    Map<String, dynamic> map,
    String field,
    List<ValidationIssue> issues,
    String typeName,
  ) {
    if (!map.containsKey(field)) {
      issues.add(
        ValidationIssue(
          severity: IssueSeverity.error,
          message: '$typeName requires "$field"',
          field: field,
        ),
      );
    }
  }

  static void _recommendField(
    Map<String, dynamic> map,
    String field,
    List<ValidationIssue> issues,
    String typeName,
  ) {
    if (!map.containsKey(field)) {
      issues.add(
        ValidationIssue(
          severity: IssueSeverity.warning,
          message: '$typeName should include "$field" for better SEO',
          field: field,
        ),
      );
    }
  }
}

/// A validation issue found in a schema
class ValidationIssue {
  final IssueSeverity severity;
  final String message;
  final String? field;

  const ValidationIssue({
    required this.severity,
    required this.message,
    this.field,
  });

  @override
  String toString() => '${severity.name}: $message';
}

/// Severity level of a validation issue
enum IssueSeverity {
  /// Required field missing or invalid — will likely cause errors
  error,

  /// Recommended field missing — schema will work but won't be optimal
  warning,

  /// Optional improvement suggestion
  info,
}
