abstract class AppRoutes {
  static const String home = '/';
  static const String contact = '/contact';
  static const String serviceDetail = '/services/:id';
  static const String industryDetail = '/industries/:id';
  static const String ourClients = '/our-clients';
  static const String caseStudies = '/case-studies';
  static const String wildcard = '/:wildcard(.*)';
  static String serviceDetailPath(String id) => '/services/$id';
  static String industryDetailPath(String id) => '/industries/$id';
}