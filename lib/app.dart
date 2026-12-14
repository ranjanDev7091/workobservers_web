// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_router/jaspr_router.dart';
// import 'package:reospark_web1/screens/clients/case_studies_view.dart';
// import 'package:reospark_web1/screens/clients/our_clients_view.dart';
// import 'package:reospark_web1/screens/contact_view.dart';
// import 'package:reospark_web1/screens/home/home_view.dart';
// import 'package:reospark_web1/screens/industries/industry_detail_view.dart';
// import 'package:reospark_web1/screens/services/service_detail_view.dart';
// import 'package:reospark_web1/screens/top_nav_bar.dart';
//
// class App extends StatelessComponent {
//   const App({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//       classes: 'main',
//       attributes: {
//         // Desktop & Mobile safe viewport height
//         'style': 'display: flex; flex-direction: column; height: 100vh; height: 100dvh; overflow: hidden; background-color: white;',
//       },
//       [
//         link(href: 'https://fonts.googleapis.com/icon?family=Material+Icons+Outlined', rel: 'stylesheet'),
//         link(href: 'styles.css', rel: 'stylesheet'),
//
//         // 1. GLOBAL NAVBAR (Fixed Header)
//         const TopNavBar(),
//
//         // 2. SCROLLABLE ROUTE VIEWPORT
//         div(
//           attributes: {
//             'style': 'flex: 1; overflow-y: auto; overflow-x: hidden; position: relative;'
//           },
//           [
//             Router(
//               routes: [
//                 // 1. Home Base Route
//                 Route(
//                   path: '/',
//                   title: 'Home',
//                   builder: (context, state) => const HomeView(),
//                 ),
//                 Route(path: '/contact', title: 'Contact Us', builder: (context, state) => const ContactView()),
//
//                 // 2. Services Detail Route
//                 Route(
//                   path: '/services/:id',
//                   title: 'Service Details',
//                   builder: (context, state) => ServiceDetailView(
//                     serviceId: state.params['id'] ?? '',
//                   ),
//                 ),
//
//                 // 3. Industries Detail Route
//                 Route(
//                   path: '/industries/:id',
//                   title: 'Industry Details',
//                   builder: (context, state) => IndustryDetailView(
//                     industryId: state.params['id'] ?? '',
//                   ),
//                 ),
//
//                 Route(
//                   path: '/our-clients',
//                   title: 'Our Clients',
//                   builder: (context, state) => const OurClientsView(),
//                 ),
//                 Route(
//                   path: '/case-studies',
//                   title: 'Case Studies',
//                   builder: (context, state) => const CaseStudiesView(),
//                 ),
//                 Route(
//                   path: '/:wildcard(.*)',
//                   title: 'Home',
//                   builder: (context, state) => const HomeView(),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }


// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import 'routes/app_pages.dart';
// import 'screens/top_nav_bar.dart';
//
// class App extends StatelessComponent {
//   const App({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//       classes: 'main',
//       attributes: {
//         'style':
//         'display: flex; flex-direction: column; height: 100vh; height: 100dvh; overflow: hidden; background-color: white;',
//       },
//       [
//         link(
//           href:
//           'https://fonts.googleapis.com/icon?family=Material+Icons+Outlined',
//           rel: 'stylesheet',
//         ),
//         link(href: 'styles.css', rel: 'stylesheet'),
//
//         const TopNavBar(),
//
//         div(
//           attributes: {
//             'style':
//             'flex: 1; overflow-y: auto; overflow-x: hidden; position: relative;'
//           },
//           [
//             Router(
//               routes: AppPages.routes,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'routes/app_pages.dart';
import 'screens/top_nav_bar.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'main',
      attributes: {
        'style':
        'display: flex; flex-direction: column; height: 100vh; height: 100dvh; overflow: hidden; background-color: white;',
      },
      [
        const TopNavBar(),

        div(
          attributes: {
            'style':
            'flex: 1; overflow-y: auto; overflow-x: hidden; position: relative;'
          },
          [
            Router(
              routes: AppPages.routes,
            ),
          ],
        ),
      ],
    );
  }
}