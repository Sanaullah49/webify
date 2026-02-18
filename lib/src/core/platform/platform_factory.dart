import 'platform_interface.dart';
import 'stub_platform.dart'
    if (dart.library.js_interop) 'web_platform.dart'
    as platform;

/// Creates the appropriate platform implementation.
///
/// On web: returns [WebPlatform] which manipulates real DOM
/// On all other platforms: returns [StubPlatform] which does nothing
WebifyPlatform createPlatform() => platform.createPlatform();
