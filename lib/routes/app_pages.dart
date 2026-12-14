import 'package:jaspr_router/jaspr_router.dart';
import '../screens/clients/case_studies_view.dart';
import '../screens/clients/our_clients_view.dart';
import '../screens/contact_view.dart';
import '../screens/home/home_view.dart';
import '../screens/industries/industry_detail_view.dart';
import '../screens/services/service_detail_view.dart';
import 'app_routes.dart';
class AppPages {
  static final List<Route> routes = [
    Route(
      path: AppRoutes.home,
      title: 'Home',
      builder: (context, state) => const HomeView(),
    ),
    Route(
      path: AppRoutes.contact,
      title: 'Contact Us',
      builder: (context, state) => const ContactView(),
    ),
    Route(
      path: AppRoutes.serviceDetail,
      title: 'Service Details',
      builder: (context, state) => ServiceDetailView(
        serviceId: state.params['id'] ?? '',
      ),
    ),
    Route(
      path: AppRoutes.industryDetail,
      title: 'Industry Details',
      builder: (context, state) => IndustryDetailView(
        industryId: state.params['id'] ?? '',
      ),
    ),
    Route(
      path: AppRoutes.ourClients,
      title: 'Our Clients',
      builder: (context, state) => const OurClientsView(),
    ),
    Route(
      path: AppRoutes.caseStudies,
      title: 'Case Studies',
      builder: (context, state) => const CaseStudiesView(),
    ),
    Route(
      path: AppRoutes.wildcard,
      title: 'Home',
      builder: (context, state) => const HomeView(),
    ),
  ];
}