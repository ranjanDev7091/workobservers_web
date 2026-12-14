// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:reospark_web1/constants/theme.dart' as _theme;
import 'package:reospark_web1/screens/clients/case_studies_view.dart'
    as _case_studies_view;
import 'package:reospark_web1/screens/clients/our_clients_view.dart'
    as _our_clients_view;
import 'package:reospark_web1/screens/home/home_view.dart' as _home_view;
import 'package:reospark_web1/screens/top_nav_bar.dart' as _top_nav_bar;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _case_studies_view.CaseStudyCard:
        ClientTarget<_case_studies_view.CaseStudyCard>(
          'case_studies_view',
          params: __case_studies_viewCaseStudyCard,
        ),
    _our_clients_view.ClientGridItem:
        ClientTarget<_our_clients_view.ClientGridItem>(
          'our_clients_view',
          params: __our_clients_viewClientGridItem,
        ),
    _home_view.HomeView: ClientTarget<_home_view.HomeView>('home_view'),
    _top_nav_bar.TopNavBar: ClientTarget<_top_nav_bar.TopNavBar>('top_nav_bar'),
  },
  styles: () => [..._theme.styles],
);

Map<String, Object?> __case_studies_viewCaseStudyCard(
  _case_studies_view.CaseStudyCard c,
) => {
  'logoName': c.logoName,
  'logoColor': c.logoColor,
  'title': c.title,
  'imageUrl': c.imageUrl,
  'hasVideo': c.hasVideo,
};
Map<String, Object?> __our_clients_viewClientGridItem(
  _our_clients_view.ClientGridItem c,
) => {
  'industry': c.industry,
  'logoName': c.logoName,
  'logoColor': c.logoColor,
  'title': c.title,
  'caseStudyUrl': c.caseStudyUrl,
};
