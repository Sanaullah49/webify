// Conditional export — automatically picks the right implementation
export 'ga4_provider_stub.dart'
    if (dart.library.js_interop) 'ga4_provider_web.dart';
