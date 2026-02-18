// Example showing go_router integration (optional)
//
// If users prefer go_router over Navigator, they can use
// SeoHead/SeoPage widgets the same way — they work with any
// navigation system.
//
// For go_router, wrap each page with SeoPage:
//
// GoRouter(
//   routes: [
//     GoRoute(
//       path: '/',
//       builder: (context, state) => SeoPage(
//         title: 'Home',
//         description: 'Welcome',
//         child: HomePage(),
//       ),
//     ),
//   ],
// )
//
// Or use the SeoAwarePage mixin on your page state classes.
//
// This file is intentionally a documentation placeholder.
// The example uses basic Navigator for simplicity.
// go_router integration works identically — just wrap with SeoPage.
