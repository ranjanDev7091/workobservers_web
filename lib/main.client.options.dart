// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:reospark_web1/screens/clients/case_studies_view.dart'
    deferred as _case_studies_view;
import 'package:reospark_web1/screens/clients/our_clients_view.dart'
    deferred as _our_clients_view;
import 'package:reospark_web1/screens/home/home_view.dart'
    deferred as _home_view;
import 'package:reospark_web1/screens/top_nav_bar.dart'
    deferred as _top_nav_bar;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'case_studies_view': ClientLoader(
      (p) => _case_studies_view.CaseStudyCard(
        logoName: p['logoName'] as String,
        logoColor: p['logoColor'] as String,
        title: p['title'] as String,
        imageUrl: p['imageUrl'] as String,
        hasVideo: p['hasVideo'] as bool,
      ),
      loader: _case_studies_view.loadLibrary,
    ),
    'our_clients_view': ClientLoader(
      (p) => _our_clients_view.ClientGridItem(
        industry: p['industry'] as String,
        logoName: p['logoName'] as String,
        logoColor: p['logoColor'] as String,
        title: p['title'] as String,
        caseStudyUrl: p['caseStudyUrl'] as String,
      ),
      loader: _our_clients_view.loadLibrary,
    ),
    'home_view': ClientLoader(
      (p) => _home_view.HomeView(),
      loader: _home_view.loadLibrary,
    ),
    'top_nav_bar': ClientLoader(
      (p) => _top_nav_bar.TopNavBar(),
      loader: _top_nav_bar.loadLibrary,
    ),
  },
);
