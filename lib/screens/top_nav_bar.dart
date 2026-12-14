
import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart';
import 'package:reospark_web1/screens/products/products_menu_view.dart';
import 'package:reospark_web1/screens/services/services_menu_view.dart';
import 'package:reospark_web1/screens/industries/industries_menu_view.dart';
import '../constants/rs_color.dart';
import '../widgets/style/rs_style.dart';
import '../widgets/style/rs_t_i_b.dart';
import 'about/about_us_menu_view.dart';
import 'clients/clients_menu_view.dart';
import 'insights/insights_menu_view.dart';


class _NavLeafItem {
  final String title;
  final String route;
  const _NavLeafItem({required this.title, required this.route});
}

class _NavSubGroup {
  final String title;
  final String? route;
  final List<_NavLeafItem> nestedItems;
  const _NavSubGroup({required this.title, this.route, this.nestedItems = const []});
}

class _NavCategoryData {
  final String title;
  final String? route;
  final List<_NavSubGroup> subGroups;
  const _NavCategoryData({required this.title, this.route, this.subGroups = const []});
}

final List<_NavCategoryData> _mobileMenuData = [
  const _NavCategoryData(
    title: "Services",
    subGroups: [
      _NavSubGroup(
        title: "Engineering",
        nestedItems: [
          _NavLeafItem(title: "Application development", route: "/services/application-development"),
          _NavLeafItem(title: "PoC development", route: "/services/poc-development"),
          _NavLeafItem(title: "Cloud computing", route: "/services/cloud-computing"),
          _NavLeafItem(title: "Enterprise applications", route: "/services/enterprise-applications"),
          _NavLeafItem(title: "Legacy software modernization", route: "/services/legacy-modernization"),
        ],
      ),
      _NavSubGroup(
        title: "Advisory",
        nestedItems: [
          _NavLeafItem(title: "Product and service design", route: "/services/product-service-design"),
          _NavLeafItem(title: "Cyber security", route: "/services/cyber-security"),
          _NavLeafItem(title: "Technical feasibility study", route: "/services/technical-feasibility"),
          _NavLeafItem(title: "Sustainability consulting", route: "/services/sustainability-consulting"),
          _NavLeafItem(title: "Agile transformation", route: "/services/agile-transformation"),
          _NavLeafItem(title: "AI consulting", route: "/services/ai-consulting"),
        ],
      ),
      _NavSubGroup(
        title: "Data & AI",
        nestedItems: [
          _NavLeafItem(title: "AI solutions advisor", route: "/services/ai-solutions-advisor"),
          _NavLeafItem(title: "Artificial intelligence", route: "/services/artificial-intelligence"),
          _NavLeafItem(title: "Data science", route: "/services/data-science"),
          _NavLeafItem(title: "MLOps", route: "/services/mlops"),
          _NavLeafItem(title: "Data engineering", route: "/services/data-engineering"),
          _NavLeafItem(title: "Intelligent automation", route: "/services/intelligent-automation"),
          _NavLeafItem(title: "LLMOps", route: "/services/llmops"),
        ],
      ),
      _NavSubGroup(
        title: "Optimisation",
        nestedItems: [
          _NavLeafItem(title: "Software audit", route: "/services/software-audit"),
          _NavLeafItem(title: "Quality assurance", route: "/services/quality-assurance"),
          _NavLeafItem(title: "Support", route: "/services/support"),
          _NavLeafItem(title: "FinOps", route: "/services/finops"),
        ],
      ),
      _NavSubGroup(
        title: "Expertise",
        nestedItems: [
          _NavLeafItem(title: "DevOps", route: "/services/devops"),
          _NavLeafItem(title: "VR/AR/MR", route: "/services/vr-ar-mr"),
          _NavLeafItem(title: "Internet of Things", route: "/services/iot"),
          _NavLeafItem(title: "Market research", route: "/services/market-research"),
          _NavLeafItem(title: "Customer experience", route: "/services/customer-experience"),
          _NavLeafItem(title: "Digital enterprise", route: "/services/digital-enterprise"),
          _NavLeafItem(title: "UX consulting", route: "/services/ux-consulting"),
          _NavLeafItem(title: "Nearshore development", route: "/services/nearshore-development"),
        ],
      ),
    ],
  ),

  const _NavCategoryData(
    title: "Industries",
    subGroups: [
      _NavSubGroup(title: "Fintech", route: "/industries/fintech"),
      _NavSubGroup(title: "Pharma", route: "/industries/pharma"),
      _NavSubGroup(title: "Energy", route: "/industries/energy"),
      _NavSubGroup(title: "Healthcare", route: "/industries/healthcare"),
      _NavSubGroup(title: "Insurance", route: "/industries/insurance"),
      _NavSubGroup(title: "Biotech", route: "/industries/biotech"),
      _NavSubGroup(title: "Government", route: "/industries/government"),
      _NavSubGroup(title: "Logistics", route: "/industries/logistics"),
      _NavSubGroup(title: "Hospitality", route: "/industries/hospitality"),
      _NavSubGroup(title: "Retail", route: "/industries/retail"),
      _NavSubGroup(title: "Agriculture", route: "/industries/agriculture"),
      _NavSubGroup(title: "Media & Entertainment", route: "/industries/media"),
    ],
  ),

  const _NavCategoryData(
    title: "Our Products",
    subGroups: [
      _NavSubGroup(
        title: "Work Observers",
        nestedItems: [
          _NavLeafItem(title: "Smart HRMS", route: "/products/work-observers/hrms"),
          _NavLeafItem(title: "Visitor Management (VMS)", route: "/products/work-observers/vms"),
          _NavLeafItem(title: "Smart LMS & Learning", route: "/products/work-observers/lms"),
          _NavLeafItem(title: "Field Operations & CRM", route: "/products/work-observers/crm"),
          _NavLeafItem(title: "Smart Workspace", route: "/products/work-observers/workspace"),
          _NavLeafItem(title: "Alerts & Reminders", route: "/products/work-observers/alerts"),
        ],
      ),

      _NavSubGroup(
        title: "Rank Crackers",
        nestedItems: [
          _NavLeafItem(title: "Comprehensive Exam Prep", route: "/products/rank-crackers/prep"),
          _NavLeafItem(title: "Latest Job Alerts", route: "/products/rank-crackers/jobs"),
          _NavLeafItem(title: "Track Your Progress", route: "/products/rank-crackers/analytics"),
          _NavLeafItem(title: "Olympiad & Competitions", route: "/products/rank-crackers/olympiad"),
          _NavLeafItem(title: "Practice Tools & PYQs", route: "/products/rank-crackers/practice"),
          _NavLeafItem(title: "For Every Learner", route: "/products/rank-crackers/learners"),
        ],
      ),
      _NavSubGroup(
        title: "Rachit Bharat News",
        nestedItems: [
          _NavLeafItem(title: "Latest News & Real-time Alerts", route: "/products/rachit-bharat/latest-news"),
          _NavLeafItem(title: "Live News & Video Streaming", route: "/products/rachit-bharat/live-stream"),
          _NavLeafItem(title: "Multi-Category Coverage", route: "/products/rachit-bharat/categories"),
          _NavLeafItem(title: "For Every Indian", route: "/products/rachit-bharat/editorial"),
          _NavLeafItem(title: "24/7 National & Global Desk", route: "/products/rachit-bharat/global-desk"),
          _NavLeafItem(title: "In-Depth Perspectives & E-Paper", route: "/products/rachit-bharat/epaper"),
        ],
      ),
    ],
  ),

  const _NavCategoryData(
    title: "Clients",
    subGroups: [
      _NavSubGroup(title: "Our Clients", route: "/our-clients"),
      _NavSubGroup(title: "Case Studies", route: "/case-studies"),
    ],
  ),

  const _NavCategoryData(
    title: "About us",
    route: "/about-us",
    subGroups: [
      _NavSubGroup(title: "About us", route: "/about-us"),
      _NavSubGroup(title: "How we work", route: "/how-we-work"),
      _NavSubGroup(title: "Awards and partners", route: "/awards"),
      _NavSubGroup(title: "Leadership team", route: "/leadership"),
      _NavSubGroup(title: "Trust Centre", route: "/trust-centre"),
      _NavSubGroup(title: "Our products", route: "/products"),
      _NavSubGroup(title: "CSR", route: "/csr"),
      _NavSubGroup(title: "Careers", route: "/careers"),
      _NavSubGroup(title: "Press kit", route: "/press-kit"),
    ],
  ),
  const _NavCategoryData(
    title: "Insights",
    subGroups: [
      _NavSubGroup(title: "Blog", route: "/insights/blog"),
      _NavSubGroup(title: "Events", route: "/insights/events"),
      _NavSubGroup(title: "R&D", route: "/insights/rnd"),
      _NavSubGroup(title: "News", route: "/insights/news"),
    ],
  ),

];

@client
class TopNavBar extends StatefulComponent {
  const TopNavBar({super.key});

  @override
  State<TopNavBar> createState() => _TopNavBarState();
}

class _TopNavBarState extends State<TopNavBar> {
  String? activeNavMenu;
  bool isContactHovered = false;

  bool _isMobileMenuOpen = false;
  int? _expandedCategoryIndex;
  int? _expandedSubGroupIndex;

  final ServicesController servicesController = ServicesController();
  final IndustriesController industriesController = IndustriesController();
  final ClientsController clientsController = ClientsController();
  final AboutUsController aboutUsController = AboutUsController();
  final InsightsController insightsController = InsightsController();
  final ProductsController productsController = ProductsController();

  final List<String> navItems = [
    "Services", "Industries", "Clients", "About us", "Insights", "Our Products"
  ];

  void _toggleCategory(int index) {
    setState(() {
      if (_expandedCategoryIndex == index) {
        _expandedCategoryIndex = null;
        _expandedSubGroupIndex = null;
      } else {
        _expandedCategoryIndex = index;
        _expandedSubGroupIndex = null;
      }
    });
  }

  void _toggleSubGroup(int index) {
    setState(() {
      _expandedSubGroupIndex = (_expandedSubGroupIndex == index) ? null : index;
    });
  }

  @override
  Component build(BuildContext context) {
    return div(
        events: {'mouseleave': (e) => setState(() => activeNavMenu = null)},
        attributes: {'style': 'position: relative; z-index: 999; flex-shrink: 0;'},
        [
          div(
              attributes: {
                'style': 'height: 70px; background-color: white; padding: 0 30px; display: flex; align-items: center; border-bottom: 1.5px solid #044B75; position: relative; z-index: 10;'
              },
              [
                a(href: '/', attributes: {'style': 'display: flex; align-items: center; text-decoration: none;'}, [
                  img(src: 'images/reospark_logo_transparent.png', attributes: {'style': 'height: 45px; object-fit: contain; cursor: pointer;'})
                ]),

                div(attributes: {'style': 'flex-grow: 1;'}, []),

                // Desktop Nav Menu
                div(
                  classes: 'desktop-nav-menu',
                  attributes: {'style': 'display: flex; gap: 10px; align-items: center; height: 100%;'},
                  navItems.map((item) => _buildHoverNavItem(item)).toList(),
                ),

                // span(classes: 'desktop-nav-menu', attributes: {'style': 'margin: 0 15px;'}, [
                //   RSText("EN", style: TStyle.f12_B.styleWith(color: const Color(0xFF1B1D24)))
                // ]),

                // button(
                //     events: {
                //       'mouseenter': (e) => setState(() => isContactHovered = true),
                //       'mouseleave': (e) => setState(() => isContactHovered = false),
                //     },
                //     attributes: {
                //       'type': 'button',
                //       'style': 'background: linear-gradient(90deg, #044B75, #209A47); padding: 8px 20px; border-radius: 20px; border: none; display: flex; align-items: center; cursor: pointer; transition: all 0.3s ease; transform: scale(${isContactHovered ? 1.05 : 1}); box-shadow: ${isContactHovered ? "0 4px 15px rgba(32, 154, 71, 0.4)" : "none"};'
                //     },
                //     [
                //       RSText("Contact us", style: TStyle.f12_B.styleWith(color: const Color(0xFFFFFFFF))),
                //       span(
                //           classes: 'material-icons-outlined',
                //           attributes: {
                //             'style': 'color: white; font-size: 14px; margin-left: 6px; transition: transform 0.3s ease; transform: ${isContactHovered ? "translate(3px, -3px)" : "translate(0, 0)"};'
                //           },
                //           [Component.text('arrow_outward')]
                //       )
                //     ]
                // ),

                a(
                  href: '/contact',
                  attributes: {
                    'style': 'display: flex; align-items: center; text-decoration: none;'
                  },
                  [
                    button(
                      events: {
                        'mouseenter': (e) => setState(() => isContactHovered = true),
                        'mouseleave': (e) => setState(() => isContactHovered = false),
                      },
                      attributes: {
                        'type': 'button',
                        'style':
                        'background: linear-gradient(90deg, #044B75, #209A47); padding: 8px 20px; border-radius: 20px; border: none; display: flex; align-items: center; cursor: pointer; transition: all 0.3s ease; transform: scale(${isContactHovered ? 1.05 : 1}); box-shadow: ${isContactHovered ? "0 4px 15px rgba(32, 154, 71, 0.4)" : "none"};'
                      },
                      [
                        RSText(
                          "Contact us",
                          style: TStyle.f12_B.styleWith(color: const Color(0xFFFFFFFF)),
                        ),
                        span(
                          classes: 'material-icons-outlined',
                          attributes: {
                            'style':
                            'color: white; font-size: 14px; margin-left: 6px; transition: transform 0.3s ease; transform: ${isContactHovered ? "translate(3px, -3px)" : "translate(0, 0)"};'
                          },
                          [Component.text('arrow_outward')],
                        ),
                      ],
                    ),
                  ],
                ),

                span(classes: 'desktop-nav-menu material-icons-outlined', attributes: {'style': 'margin-left: 15px; cursor: pointer; color: #1B1D24; font-size: 20px;'}, [
                  Component.text('search')
                ]),

                button(
                    classes: 'mobile-nav-toggle',
                    attributes: {'type': 'button'},
                    events: {
                      'click': (e) {
                        setState(() {
                          _isMobileMenuOpen = !_isMobileMenuOpen;
                          if (!_isMobileMenuOpen) {
                            _expandedCategoryIndex = null;
                            _expandedSubGroupIndex = null;
                          }
                        });
                      }
                    },
                    [
                      span(
                          classes: 'material-icons-outlined',
                          attributes: {'style': 'font-size: 28px;'},
                          [Component.text(_isMobileMenuOpen ? 'close' : 'menu')]
                      )
                    ]
                ),
              ]
          ),

          if (activeNavMenu != null && !_isMobileMenuOpen) _buildActiveDropdown(activeNavMenu!),

          if (_isMobileMenuOpen) _buildMobileDrawer()
        ]
    );
  }

  // -------------------------------------------------------------
  // MOBILE DRAWER BUILDER
  // -------------------------------------------------------------
  Component _buildMobileDrawer() {
    return div(
        classes: 'mobile-drawer-overlay',
        [
          div(
              classes: 'drawer-accordion-list',
              [
                ...List.generate(_mobileMenuData.length, (catIdx) {
                  final category = _mobileMenuData[catIdx];
                  final isCatOpen = _expandedCategoryIndex == catIdx;
                  final hasSubGroups = category.subGroups.isNotEmpty;

                  return div(
                      classes: 'accordion-card ${isCatOpen ? "open" : ""}',
                      [
                        div(
                            classes: 'accordion-header-btn',
                            events: {
                              'click': (e) {
                                e.preventDefault();
                                if (hasSubGroups) {
                                  _toggleCategory(catIdx);
                                } else {
                                  setState(() => _isMobileMenuOpen = false);
                                }
                              }
                            },
                            [
                              span(classes: 'accordion-header-title', [Component.text(category.title)]),
                              if (hasSubGroups)
                                div(
                                    classes: 'accordion-arrow-circle ${isCatOpen ? "open" : ""}',
                                    [
                                      span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 20px;'}, [
                                        Component.text('keyboard_arrow_down')
                                      ])
                                    ]
                                )
                            ]
                        ),

                        if (hasSubGroups && isCatOpen)
                          div(
                              classes: 'accordion-sub-panel',
                              [
                                ...List.generate(category.subGroups.length, (subIdx) {
                                  final subGroup = category.subGroups[subIdx];
                                  final isSubOpen = _expandedSubGroupIndex == subIdx;
                                  final hasNested = subGroup.nestedItems.isNotEmpty;

                                  if (hasNested) {
                                    return div(
                                        [
                                          div(
                                              classes: 'subgroup-header',
                                              events: {
                                                'click': (e) {
                                                  e.preventDefault();
                                                  _toggleSubGroup(subIdx);
                                                }
                                              },
                                              [
                                                span([Component.text(subGroup.title)]),
                                                span(
                                                    classes: 'material-icons-outlined subgroup-icon ${isSubOpen ? "open" : ""}',
                                                    [Component.text('keyboard_arrow_down')]
                                                )
                                              ]
                                          ),

                                          if (isSubOpen)
                                            div(
                                                classes: 'nested-items-panel',
                                                subGroup.nestedItems.map((leaf) => a(
                                                    href: leaf.route,
                                                    classes: 'nested-leaf-item',
                                                    events: {
                                                      'click': (e) => setState(() => _isMobileMenuOpen = false)
                                                    },
                                                    [Component.text(leaf.title)]
                                                )).toList()
                                            )
                                        ]
                                    );
                                  } else {
                                    // Subgroup WITHOUT nested items -> Direct Link (e.g. Fintech, Energy, etc.)
                                    return a(
                                        href: subGroup.route ?? '/',
                                        classes: 'subgroup-header',
                                        events: {
                                          'click': (e) => setState(() => _isMobileMenuOpen = false)
                                        },
                                        [
                                          span([Component.text(subGroup.title)]),
                                          span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 16px; opacity: 0.7;'}, [
                                            Component.text('arrow_outward')
                                          ])
                                        ]
                                    );
                                  }
                                })
                              ]
                          )
                      ]
                  );
                })
              ]
          )
        ]
    );
  }

  Component _buildHoverNavItem(String title) {
    bool isActive = activeNavMenu == title;
    return div(
        events: {'mouseenter': (e) => setState(() => activeNavMenu = title)},
        attributes: {'style': 'height: 100%; display: flex; flex-direction: column; align-items: center; justify-content: center; position: relative; padding: 0 15px; cursor: pointer; transition: color 0.3s;'},
        [
          RSText(title, style: TStyle.f14_M.styleWith(color: const Color(0xFF1B1D24))),
          div(attributes: {
            'style': 'position: absolute; bottom: 16px; width: 6px; height: 6px; border-radius: 50%; background-color: ${isActive ? "#044B75" : "transparent"}; transition: background-color 0.2s;'
          }, [])
        ]
    );
  }

  Component _buildActiveDropdown(String menu) {
    Component? dropdownContent;
    if (menu == "Services") {
      dropdownContent = ServicesMenuView(controller: servicesController);
    } else if (menu == "Industries") {
      dropdownContent = IndustriesMenuView(controller: industriesController);
    } else if (menu == "Clients") {
      dropdownContent = ClientsMenuView(controller: clientsController);
    } else if (menu == "About us") {
      dropdownContent = AboutUsMenuView(controller: aboutUsController);
    } else if (menu == "Insights") {
      dropdownContent = InsightsMenuView(controller: insightsController);
    } else if (menu == "Our Products") {
      dropdownContent = ProductsMenuView(controller: productsController);
    }

    if (dropdownContent == null) return div([]);

    return div(
        events: {
          'mouseenter': (e) => setState(() => activeNavMenu = menu),
          'click': (e) => setState(() => activeNavMenu = null),
        },
        attributes: {'style': 'position: absolute; top: 70px; left: 30px; right: 30px; background: transparent; cursor: default; z-index: 1000;'},
        [dropdownContent]
    );
  }
}