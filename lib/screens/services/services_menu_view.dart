import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart' hide Color;
import '../../constants/rs_color.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

class ServiceCategoryData {
  final String title;
  final String subtitle;
  final List<ServiceItemData> items;

  ServiceCategoryData({required this.title, required this.subtitle, required this.items});
}

class ServiceItemData {
  final String icon;
  final String title;
  final String description;
  final String route;
  final String? buttonText;
  final List<String>? subItems;

  ServiceItemData({
    required this.icon,
    required this.title,
    required this.description,
    required this.route,
    this.buttonText,
    this.subItems,
  });
}

class ServicesController {
  String activeCategory = "Engineering";
  void Function()? onUpdate;

  void setCategory(String category) {
    if (activeCategory != category) {
      activeCategory = category;
      onUpdate?.call();
    }
  }

  final List<ServiceCategoryData> serviceCategories = [
    ServiceCategoryData(
        title: "Engineering",
        subtitle: "End-to-end engineering services for seamless software delivery.",
        items: [
          ServiceItemData(icon: 'code', title: "Application development", description: "Bring your software vision to life with a tailored solution and deliver an industry-leading user experience.", route: "/services/application-development"),
          ServiceItemData(icon: 'science', title: "PoC development", description: "Safely explore business-boosting concepts with robust testing and expert road mapping.", route: "/services/poc-development"),
          ServiceItemData(icon: 'cloud', title: "Cloud computing", subItems: ["Cloud migration"], description: "", route: "/services/cloud-computing"),
          ServiceItemData(icon: 'business', title: "Enterprise applications", subItems: ["ERP consulting", "CRM consulting"], description: "", route: "/services/enterprise-applications"),
          ServiceItemData(icon: 'update', title: "Legacy software modernization", description: "Transform your core legacy systems to elevate performance, agility, scalability, and UX.", route: "/services/legacy-modernization"),
        ]
    ),
    ServiceCategoryData(
        title: "Advisory",
        subtitle: "Strategic guidance for top-notch products and services.",
        items: [
          ServiceItemData(icon: 'design_services', title: "Product and service design", description: "Validate niche ideas and create innovative products and services that scale as your business does.", route: "/services/product-service-design"),
          ServiceItemData(icon: 'security', title: "Cyber security", description: "Proactively identify threats to your digital infrastructure to futureproof your IT ecosystem.", route: "/services/cyber-security"),
          ServiceItemData(icon: 'architecture', title: "Technical feasibility study", description: "Explore new technologies and their potential for your business before making an investment.", route: "/services/technical-feasibility"),
          ServiceItemData(icon: 'eco', title: "Sustainability consulting", description: "Reach your net-zero goals and seize new, sustainable business growth opportunities.", route: "/services/sustainability-consulting"),
          ServiceItemData(icon: 'sync', title: "Agile transformation", description: "Transform your organization to achieve agility, resilience, and sustainable business growth.", route: "/services/agile-transformation"),
          ServiceItemData(icon: 'psychology', title: "AI consulting", description: "Get strategic guidance on implementing AI solutions for scalable business growth.", route: "/services/ai-consulting"),
        ]
    ),
    ServiceCategoryData(
        title: "Data & AI",
        subtitle: "Custom solutions to maximize the value of your data.",
        items: [
          ServiceItemData(icon: 'auto_awesome', title: "AI solutions advisor", description: "", route: "/services/ai-solutions-advisor", buttonText: "Start the assessment"),
          ServiceItemData(icon: 'memory', title: "Artificial intelligence", subItems: ["Generative AI", "Machine learning", "Conversational AI", "Agentic AI", "Data anonymization"], description: "Get expert support and guidance at every stage of your AI journey.", route: "/services/artificial-intelligence"),
          ServiceItemData(icon: 'analytics', title: "Data science", description: "Boost your business performance and achieve optimization through tailored data-driven solutions.", route: "/services/data-science"),
          ServiceItemData(icon: 'layers', title: "MLOps", description: "Achieve seamless integration and maximum ROI for your machine learning models.", route: "/services/mlops"),
          ServiceItemData(icon: 'account_tree', title: "Data engineering", subItems: ["Data strategy", "Data platforms", "Business intelligence"], description: "", route: "/services/data-engineering"),
          ServiceItemData(icon: 'smart_toy', title: "Intelligent automation", subItems: ["Intelligent document processing"], description: "", route: "/services/intelligent-automation"),
          ServiceItemData(icon: 'all_inclusive', title: "LLMOps", description: "Streamline deployment, optimize performance, and maximize ROI for your large language models.", route: "/services/llmops"),
        ]
    ),
    ServiceCategoryData(
        title: "Optimisation",
        subtitle: "Expert help for flawless performance of your products and services.",
        items: [
          ServiceItemData(icon: 'dashboard_customize', title: "Software audit", description: "Assess your software products and processes to mitigate risks and minimize revenue loss.", route: "/services/software-audit"),
          ServiceItemData(icon: 'verified_user', title: "Quality assurance", description: "Deliver flawless products and seamless user experiences with our expert QA services.", route: "/services/quality-assurance"),
          ServiceItemData(icon: 'support_agent', title: "Support", description: "Efficiently handle technical issues and system changes with our IT support services.", route: "/services/support"),
          ServiceItemData(icon: 'analytics', title: "FinOps", description: "Get expert guidance to maximise your cloud infrastructure value, optimise costs, and boost ROI.", route: "/services/finops"),
        ]
    ),
    ServiceCategoryData(
        title: "Expertise",
        subtitle: "Latest technologies and innovative approaches to drive your business growth forward.",
        items: [
          ServiceItemData(icon: 'all_inclusive', title: "DevOps", description: "Full-cycle DevOps solutions to optimise your SDLC for greater agility and cost-efficiency.", route: "/services/devops"),
          ServiceItemData(icon: 'view_in_ar', title: "VR/AR/MR", description: "Utilize virtual reality technologies to deliver brand-defining, immersive user experiences.", route: "/services/vr-ar-mr"),
          ServiceItemData(icon: 'hub', title: "Internet of Things", description: "Embrace the potential of IoT for better efficiency, smoother collaboration and powerful data insights.", route: "/services/iot"),
          ServiceItemData(icon: 'pie_chart', title: "Market research", description: "Evaluate your business landscape to capitalise on promising niches and get ahead of the competition.", route: "/services/market-research"),
          ServiceItemData(icon: 'thumb_up_alt', title: "Customer experience", description: "Refine every customer interaction to enhance satisfaction and drive sustainable revenue growth.", route: "/services/customer-experience"),
          ServiceItemData(icon: 'domain', title: "Digital enterprise", description: "Introduce digital transformation to your enterprise to drive efficiency, productivity, and revenue.", route: "/services/digital-enterprise"),
          ServiceItemData(icon: 'computer', title: "UX consulting", description: "Launch successful products and deliver services that your customers will truly want to use.", route: "/services/ux-consulting"),
          ServiceItemData(icon: 'group_work', title: "Nearshore development", description: "Partner with a trusted nearshore software development company to deliver your software project.", route: "/services/nearshore-development"),
        ]
    ),
  ];
}

class ServicesMenuView extends StatefulComponent {
  final ServicesController controller;

  const ServicesMenuView({super.key, required this.controller});

  @override
  State<ServicesMenuView> createState() => _ServicesMenuViewState();
}

class _ServicesMenuViewState extends State<ServicesMenuView> {

  @override
  void initState() {
    super.initState();
    component.controller.onUpdate = () => setState(() {});
  }

  @override
  Component build(BuildContext context) {
    final activeData = component.controller.serviceCategories.firstWhere(
          (cat) => cat.title == component.controller.activeCategory,
      orElse: () => component.controller.serviceCategories.first,
    );

    bool isDataAndAI = activeData.title == "Data & AI";
    bool isOptimisation = activeData.title == "Optimisation";
    bool isExpertise = activeData.title == "Expertise";

    int crossAxisCount;

    if (isDataAndAI) {
      crossAxisCount = 4;
    } else if (isOptimisation) {
      crossAxisCount = 2;
    } else if (isExpertise) {
      crossAxisCount = 4;
    } else {
      crossAxisCount = 3;
    }

    return div(
        attributes: {
          'style': 'width: 100%; height: 477px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
        },
        [
          div(
            attributes: {
              'style': 'width: 400px; height: 100%; background-color: #1A1C23; padding: 15px 12px; display: flex; flex-direction: column; justify-content: flex-start; border-bottom-left-radius: 12px; box-sizing: border-box;'
            },
            component.controller.serviceCategories.map((category) {
              bool isActive = category.title == component.controller.activeCategory;

              return div(
                  events: {'mouseenter': (e) => component.controller.setCategory(category.title)},
                  attributes: {
                    'style': 'height: 85px; min-height: 85px; max-height: 85px; width: 100%; margin-bottom: 6px; padding: 0 10px; background-color: ${isActive ? "white" : "transparent"}; border-radius: 8px; cursor: pointer; transition: background-color 0.1s ease; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center; overflow: hidden;'
                  },
                  [
                    RSText(category.title, style: TStyle.f16_B.styleWith(color: isActive ? const Color(0xFF1B1D24) : const Color(0xFFFFFFFF)),maxLine: 2),
                    div(attributes: {'style': 'height: 4px;'}, []),
                    RSText(category.subtitle, style: TStyle.f12_R.styleWith(color: isActive ? const Color(0xFF616161) : const Color(0xFF9E9E9E)),maxLine: 3),
                  ]
              );
            }).toList(),
          ),

          div(
              attributes: {
                'style': 'flex-grow: 1; background-color: white; overflow-y: auto;'
              },
              [
                isDataAndAI
                    ? _buildDataAndAICustomLayout(activeData.items)
                    : _buildDynamicGridView(activeData.items, crossAxisCount)
              ]
          )
        ]
    );
  }

  Component _buildDataAndAICustomLayout(List<ServiceItemData> items) {
    if (items.length < 7) return div([]);
    return div(
        attributes: {
          'style': 'display: flex; flex-direction: row; width: 100%; height: 100%;'
        },
        [
          div(
              attributes: {'style': 'flex-grow: 1; display: flex; flex-direction: column; width: 25%;'},
              [
                _buildGridCell(items[0], hasBottomBorder: true, hasRightBorder: true, flexGrow: true),
                _buildGridCell(items[4], hasBottomBorder: false, hasRightBorder: true, flexGrow: true),
              ]
          ),
          div(
              attributes: {'style': 'width: 25%; display: flex; flex-direction: column;'},
              [
                _buildGridCell(items[1], hasBottomBorder: false, hasRightBorder: true, flexGrow: true),
              ]
          ),
          div(
              attributes: {'style': 'flex-grow: 1; display: flex; flex-direction: column; width: 25%;'},
              [
                _buildGridCell(items[2], hasBottomBorder: true, hasRightBorder: true, flexGrow: true),
                _buildGridCell(items[5], hasBottomBorder: false, hasRightBorder: true, flexGrow: true),
              ]
          ),
          div(
              attributes: {'style': 'flex-grow: 1; display: flex; flex-direction: column; width: 25%;'},
              [
                _buildGridCell(items[3], hasBottomBorder: true, hasRightBorder: false, flexGrow: true),
                _buildGridCell(items[6], hasBottomBorder: false, hasRightBorder: false, flexGrow: true),
              ]
          ),
        ]
    );
  }

  Component _buildDynamicGridView(List<ServiceItemData> items, int columns) {
    int totalRows = (items.length / columns).ceil();

    return div(
      attributes: {
        'style': 'width: 100%; height: 100%; display: grid; grid-template-columns: repeat($columns, 1fr); grid-auto-rows: 1fr; align-content: flex-start;'
      },
      items.asMap().entries.map((entry) {
        int index = entry.key;
        var item = entry.value;

        int currentRow = index ~/ columns;
        int currentCol = index % columns;

        bool hasRightBorder = currentCol != columns - 1;
        bool hasBottomBorder = currentRow != totalRows - 1;

        return _buildGridCell(item, hasBottomBorder: hasBottomBorder, hasRightBorder: hasRightBorder, flexGrow: false);
      }).toList(),
    );
  }

  Component _buildGridCell(ServiceItemData item, {required bool hasBottomBorder, required bool hasRightBorder, required bool flexGrow}) {
    return a(
        href: item.route,
        classes: 'service-cell',
        attributes: {
          'style': 'padding: 35px 30px; ${flexGrow ? "flex-grow: 1;" : ""} border-right: ${hasRightBorder ? "1px solid #EAEAEA" : "none"}; border-bottom: ${hasBottomBorder ? "1px solid #EAEAEA" : "none"}; display: flex; flex-direction: column; align-items: flex-start; cursor: pointer; text-decoration: none;'
        },
        [
          div(
              classes: 'service-icon-box',
              attributes: {
                'style': 'padding: 10px; background-color: #E8F0FE; border-radius: 8px; display: inline-flex; transition: all 0.2s ease;'
              },
              [
                span(
                    classes: 'material-icons-outlined service-icon',
                    attributes: {'style': 'color: #1A3BB2; font-size: 28px; transition: color 0.2s ease;'},
                    [Component.text(item.icon)]
                )
              ]
          ),
          div(attributes: {'style': 'height: 20px;'}, []),

          div(
              attributes: {'style': 'display: flex; align-items: center; gap: 8px;'},
              [
                span(classes: 'service-title', attributes: {'style': 'font-size: 15px; font-weight: 600; color: #1B1D24; transition: color 0.2s ease; letter-spacing: -0.2px;'}, [Component.text(item.title)]),
                span(classes: 'material-icons-outlined service-arrow', attributes: {'style': 'color: #1A3BB2; font-size: 18px; opacity: 0; transform: translateX(-10px); transition: all 0.3s ease;'}, [Component.text('arrow_forward')])
              ]
          ),
          div(attributes: {'style': 'height: 12px;'}, []),

          if (item.subItems != null && item.subItems!.isNotEmpty)
            ...item.subItems!.map((subItem) => div(
                attributes: {'style': 'padding-bottom: 8px;'},
                [RSText(subItem, style: TStyle.f14_M.styleWith(color: const Color(0xFF9E9E9E)), maxLine: 1)]
            )).toList(),

          div(attributes: {'style': 'flex-grow: 1;'}, []),

          if (item.buttonText != null)
            div(
                classes: 'service-btn',
                attributes: {
                  'style': 'padding: 8px 16px; background-color: #F5F6F8; border-radius: 20px; display: flex; align-items: center; transition: background-color 0.2s ease; margin-top: 10px;'
                },
                [
                  RSText(item.buttonText!, style: TStyle.f12_B.styleWith(color: const Color(0xFF1B1D24)), maxLine: 1),
                  span(
                      classes: 'material-icons-outlined',
                      attributes: {'style': 'color: #1B1D24; font-size: 14px; margin-left: 6px;'},
                      [Component.text('arrow_outward')]
                  )
                ]
            )
          else if (item.description.isNotEmpty)
            div(
                attributes: {'style': 'margin-top: 8px;'},
                [RSText(item.description, style: TStyle.f14_R.styleWith(color: const Color(0xFF757575), ), maxLine: 3),]
            )
        ]
    );
  }
}