// /// The entrypoint for the **server** environment.
// ///
// /// The [main] method will only be executed on the server during pre-rendering.
// /// To run code on the client, check the `main.client.dart` file.
// library;
//
// import 'dart:io';
//
// import 'package:jaspr/dom.dart';
// // Server-specific Jaspr import.
// import 'package:jaspr/server.dart';
// import 'package:shelf/shelf.dart';
// import 'package:shelf/shelf_io.dart' as shelf_io;
// import 'package:shelf_router/shelf_router.dart';
//
// // Imports the [App] component.
// import 'app.dart';
//
// // This file is generated automatically by Jaspr, do not remove or edit.
// import 'main.server.options.dart';
//
// /// Initializes the custom shelf server.
// ///
// /// The main() function will be called again during development when hot-reloading.
// /// Custom backend implementations must take care of properly managing open http servers
// /// and other resources that might be re-created when hot-reloading.
// void main() async {
//   Jaspr.initializeApp(
//     options: defaultServerOptions,
//   );
//
//   var router = Router();
//
//   // Route your api requests to your own endpoint.
//   router.mount('/api', (request) {
//     return Response.ok("Hello Api");
//   });
//
//   // Use [serveApp] instead of [runApp] to get a shelf handler you can mount.
//   router.mount('/', serveApp((request, render) {
//     // Optionally do something with `request`
//     print("Request uri is ${request.requestedUri} (${request.url})");
//     // Return a server-rendered response by calling `render()` with your root component
//     return render(Document(
//       title: 'reospark_web1',
//       styles: [
//         // Special import rule to include to another css file.
//         css.import('https://fonts.googleapis.com/css?family=Roboto'),
//         // Each style rule takes a valid css selector and a set of styles.
//         // Styles are defined using type-safe css bindings and can be freely chained and nested.
//         css('html, body').styles(
//           width: 100.percent,
//           minHeight: 100.vh,
//           padding: .zero,
//           margin: .zero,
//           fontFamily: const .list([FontFamily('Roboto'), FontFamilies.sansSerif]),
//         ),
//         css('h1').styles(
//           margin: .unset,
//           fontSize: 4.rem,
//         ),
//       ],
//       head: [
//         // The generated flutter manifest and bootstrap script.
//         link(rel: 'manifest', href: 'manifest.json'),
//         script(src: "flutter_bootstrap.js", async: true),
//       ],
//       body: App(),
//     ));
//   }));
//
//   var handler = const Pipeline() //
//       .addMiddleware(logRequests())
//       .addHandler(router);
//
//   // Object to resolve async locking of reloads.
//   var reloadLock = activeReloadLock = Object();
//
//   var server = await shelf_io.serve(handler, InternetAddress.anyIPv4, 8080, shared: true);
//
//   // If the reload lock changed, another reload happened and we should abort.
//   if (reloadLock != activeReloadLock) {
//     server.close();
//     return;
//   }
//
//   // Else we can safely update the active server.
//   activeServer?.close();
//   activeServer = server;
//
//   print('Serving at http://${server.address.host}:${server.port}');
// }
//
// /// Keeps track of the currently running http server.
// HttpServer? activeServer;
//
// /// Keeps track of the last created reload lock.
// /// This is needed to track reloads which might happen in quick succession.
// Object? activeReloadLock;

/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
library;

import 'dart:io';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

import 'app.dart';
import 'main.server.options.dart';

void main() async {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  final router = Router();

  router.get('/health', (Request request) => Response.ok('OK'));

  router.mount('/', serveApp((request, render) {
    return render(Document(
      title: 'Reospark Technology Pvt. Ltd. | Enterprise IT & Software Solutions',
      styles: [
        css.import('https://fonts.googleapis.com/css?family=Roboto:wght@300;400;500;700&display=swap'),
        css('html, body').styles(
          width: 100.percent,
          minHeight: 100.vh,
          padding: .zero,
          margin: .zero,
          fontFamily: const .list([FontFamily('Roboto'), FontFamilies.sansSerif]),
        ),
        css('h1').styles(
          margin: .unset,
          fontSize: 4.rem,
        ),
      ],
      head: [
        link(rel: 'icon', type: 'image/png', href: 'reo_logo.png'),
        link(rel: 'apple-touch-icon', href: 'reo_logo.png'),

        // 2. Search Engine Optimization (SEO Meta Tags)
        meta(
          name: 'description',
          content: 'Reospark Technology delivers enterprise-grade software development, cloud infrastructure, AI ecosystems, and bespoke IT solutions.',
        ),
        meta(
          name: 'keywords',
          content: 'Reospark, Software Development, EdTech, HRMS, Cloud Services, Enterprise Architecture, IT Support, Noida',
        ),
        meta(name: 'author', content: 'Reospark Technology Pvt. Ltd.'),
        meta(name: 'robots', content: 'index, follow'),

        // 3. Social Media Link Previews (LinkedIn, WhatsApp, Twitter)
        meta(attributes: {'property': 'og:title', 'content': 'Reospark Technology Pvt. Ltd.'}),
        meta(
          attributes: {
            'property': 'og:description',
            'content': 'Empowering businesses with cutting-edge IT solutions, custom development, and digital growth.',
          },
        ),
        meta(attributes: {'property': 'og:image', 'content': 'https://reospark.com/images/reospark_logo_transparent.png'}),
        meta(attributes: {'property': 'og:url', 'content': 'https://reospark.com'}),
        meta(attributes: {'property': 'og:type', 'content': 'website'}),

        // 4. Stylesheets & Scripts
        link(
          rel: 'stylesheet',
          href: 'https://fonts.googleapis.com/icon?family=Material+Icons+Outlined',
        ),
        link(rel: 'stylesheet', href: 'styles.css'),
        link(rel: 'manifest', href: 'manifest.json'),
        script(src: 'flutter_bootstrap.js', async: true),
      ],
      body: const App(),
    ));
  }));

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router);

  var reloadLock = activeReloadLock = Object();

  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;
  final server = await shelf_io.serve(handler, InternetAddress.anyIPv4, port, shared: true);

  if (reloadLock != activeReloadLock) {
    server.close();
    return;
  }

  activeServer?.close();
  activeServer = server;

  print('Serving at http://${server.address.host}:${server.port}');
}

HttpServer? activeServer;
Object? activeReloadLock;
