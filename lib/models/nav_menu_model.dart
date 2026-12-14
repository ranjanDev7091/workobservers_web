class NavSubItem {
  final String title;
  final String? route;
  final List<String> nestedItems;

  const NavSubItem({
    required this.title,
    this.route,
    this.nestedItems = const [],
  });
}

class NavItem {
  final String title;
  final String? route;
  final List<NavSubItem> subItems;

  const NavItem({
    required this.title,
    this.route,
    this.subItems = const [],
  });
}

const List<NavItem> appNavItems = [
  NavItem(
    title: 'Services',
    subItems: [
      NavSubItem(
        title: 'Engineering',
        nestedItems: [
          'Application development',
          'PoC development',
          'Cloud computing',
          'Enterprise applications',
          'Legacy software modernization',
        ],
      ),
      NavSubItem(title: 'Advisory'),
      NavSubItem(title: 'Data & AI'),
      NavSubItem(title: 'Optimisation'),
      NavSubItem(title: 'Expertise'),
    ],
  ),
  NavItem(
    title: 'Industries',
    subItems: [
      NavSubItem(title: 'Fintech'),
      NavSubItem(title: 'Energy'),
      NavSubItem(title: 'Healthcare'),
      NavSubItem(title: 'Logistics'),
      NavSubItem(title: 'Retail'),
    ],
  ),
  NavItem(
    title: 'Our Products',
    subItems: [
      NavSubItem(title: 'Work Observers'),
      NavSubItem(title: 'Rank Crackers'),
      NavSubItem(title: 'Advisor Connect'),
    ],
  ),
  NavItem(title: 'Clients', route: '/clients'),
  NavItem(title: 'About us', route: '/about'),
  NavItem(title: 'Insights', route: '/insights'),
];