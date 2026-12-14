import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

class IndustryItemData {
  final String icon;
  final String title;
  final String route;
  final String heroTitle;
  final String heroSubtitle;
  final String heroImage;

  IndustryItemData({
    required this.icon,
    required this.title,
    required this.route,
    required this.heroTitle,
    required this.heroSubtitle,
    required this.heroImage,
  });
}

class IndustriesController {
  void Function()? onUpdate;

  final IndustryItemData defaultData = IndustryItemData(
    icon: 'dashboard',
    title: "Default",
    route: "",
    heroTitle: "Innovative solutions across industries",
    heroSubtitle: "Expert software services tailored to meet the unique needs of every sector.",
    heroImage: 'images/Data_ai.png',
  );

  IndustryItemData? hoveredIndustry;

  void setHoveredIndustry(IndustryItemData? item) {
    if (hoveredIndustry != item) {
      hoveredIndustry = item;
      onUpdate?.call();
    }
  }

  final List<IndustryItemData> industries = [
    IndustryItemData(
      icon: 'show_chart',
      title: "Fintech",
      route: "/industries/fintech",
      heroTitle: "Fintech",
      heroSubtitle: "Effectively manage risks, protect your assets against fraud and maximize the potential of your data.",
      heroImage: 'images/Fintech.jpeg',
    ),
    IndustryItemData(
      icon: 'monitor_heart',
      title: "Pharma",
      route: "/industries/pharma",
      heroTitle: "Pharma",
      heroSubtitle: "We transform pharmaceutical operations across the entire value chain through custom development or seamless system integration.",
      heroImage: 'images/Energy.png',
    ),
    IndustryItemData(
      icon: 'ev_station',
      title: "Energy",
      route: "/industries/energy",
      heroTitle: "Energy",
      heroSubtitle: "Elevate your power system's productivity, safety and sustainability with energy management software.",
      heroImage: 'images/Energy.png',
    ),
    IndustryItemData(
      icon: 'health_and_safety',
      title: "Healthcare",
      route: "/industries/healthcare",
      heroTitle: "Healthcare",
      heroSubtitle: "Leverage new technologies to provide outstanding patient care focused on improving clinical results.",
      heroImage: 'images/Data_ai.png',
    ),
    IndustryItemData(
      icon: 'shield',
      title: "Insurance",
      route: "/industries/insurance",
      heroTitle: "Insurance",
      heroSubtitle: "Adopt data-driven insurance software solutions boosting efficiency, profitability, and security in your sector.",
      heroImage: 'images/Fintech.jpeg',
    ),
    IndustryItemData(
      icon: 'biotech',
      title: "Biotech",
      route: "/industries/biotech",
      heroTitle: "Biotech",
      heroSubtitle: "Accelerate research, trials, and manufacturing with compliant, AI-ready software for life sciences.",
      heroImage: 'images/Reospark review.png',
    ),
    IndustryItemData(
      icon: 'account_balance',
      title: "Government",
      route: "/industries/government",
      heroTitle: "Government",
      heroSubtitle: "Digitize your public services to create a transparent, efficient, and data-centric government agency.",
      heroImage: 'images/Data_ai.png',
    ),
    IndustryItemData(
      icon: 'inventory_2',
      title: "Logistics",
      route: "/industries/logistics",
      heroTitle: "Logistics",
      heroSubtitle: "Streamline your supply chain, fleets, and warehousing for industry-leading logistics services.",
      heroImage: 'images/Energy.png',
    ),
    IndustryItemData(
      icon: 'hotel',
      title: "Hospitality",
      route: "/industries/hospitality",
      heroTitle: "Hospitality",
      heroSubtitle: "Implement tailored hospitality solutions designed to maximize revenue and guest satisfaction.",
      heroImage: 'images/Fintech.jpeg',
    ),
    IndustryItemData(
      icon: 'storefront',
      title: "Retail",
      route: "/industries/retail",
      heroTitle: "Retail",
      heroSubtitle: "Transform retail experiences through e-commerce platforms, inventory management, and personalized customer engagement.",
      heroImage: 'images/Data_ai.png',
    ),
    IndustryItemData(
      icon: 'grass',
      title: "Agriculture",
      route: "/industries/agriculture",
      heroTitle: "Agriculture",
      heroSubtitle: "Adopt data-driven innovations to balance supply and optimise production under increasing pressures.",
      heroImage: 'images/Energy.png',
    ),
    IndustryItemData(
      icon: 'smart_display',
      title: "Media & Entertainment",
      route: "/industries/media",
      heroTitle: "Media & Entertainment",
      heroSubtitle: "Engage wider audiences with unparalleled digital experiences crafted for maximum engagement.",
      heroImage: 'images/Fintech.jpeg',
    ),
  ];
}

class IndustriesMenuView extends StatefulComponent {
  final IndustriesController controller;

  const IndustriesMenuView({super.key, required this.controller});

  @override
  State<IndustriesMenuView> createState() => _IndustriesMenuViewState();
}

class _IndustriesMenuViewState extends State<IndustriesMenuView> {

  @override
  void initState() {
    super.initState();
    component.controller.onUpdate = () => setState(() {});
  }

  @override
  Component build(BuildContext context) {
    final displayData = component.controller.hoveredIndustry ?? component.controller.defaultData;

    return div(
        attributes: {
          'style': 'width: 100%; height: 477px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
        },
        [
          div(
            events: {'mouseleave': (e) => component.controller.setHoveredIndustry(null)},
            attributes: {
              'style': 'width: 650px; height: 100%; background-color: #1A1C23; padding: 25px 30px; box-sizing: border-box; display: grid; grid-template-columns: repeat(2, 1fr); gap: 10px; align-content: flex-start; border-bottom-left-radius: 12px;'
            },
            component.controller.industries.map((item) {
              bool isHovered = component.controller.hoveredIndustry?.title == item.title;

              return a(
                  href: item.route,
                  events: {'mouseenter': (e) => component.controller.setHoveredIndustry(item)},
                  attributes: {
                    'style': 'height: 60px; background-color: ${isHovered ? "white" : "transparent"}; border-radius: 8px; padding: 0 15px; display: flex; align-items: center; cursor: pointer; transition: background-color 0.15s ease; text-decoration: none; overflow: hidden;'
                  },
                  [
                    div(
                        attributes: {
                          'style': 'width: 38px; height: 38px; background-color: ${isHovered ? "#E8F0FE" : "transparent"}; border: 1px solid ${isHovered ? "transparent" : "rgba(255, 255, 255, 0.2)"}; border-radius: 8px; display: flex; justify-content: center; align-items: center; transition: all 0.15s ease; flex-shrink: 0;'
                        },
                        [
                          span(
                              classes: 'material-icons-outlined',
                              attributes: {
                                'style': 'color: ${isHovered ? "#1A3BB2" : "white"}; font-size: 24px; transition: color 0.15s ease;'
                              },
                              [Component.text(item.icon)]
                          )
                        ]
                    ),

                    div(
                        attributes: {'style': 'flex-grow: 1; margin-left: 15px; overflow: hidden;'},
                        [
                          RSText(item.title, style: TStyle.f14_M.styleWith(color: isHovered ? const Color(0xFF1B1D24) : const Color(0xFFFFFFFF)), maxLine: 1)
                        ]
                    )
                  ]
              );
            }).toList(),
          ),

          div(
              attributes: {
                'style': 'flex-grow: 1; height: 100%; padding: 40px; background-color: white; display: flex; flex-direction: column; box-sizing: border-box; overflow: hidden;'
              },
              [
                h2(
                    attributes: {'style': 'font-size: 28px; margin: 0; font-weight: 400; color: #1B1D24;'},
                    [Component.text(displayData.heroTitle)]
                ),
                div(attributes: {'style': 'height: 12px;'}, []),

                p(
                    attributes: {'style': 'font-size: 16px; color: #616161; margin: 0; line-height: 1.5; max-width: 80%;'},
                    [Component.text(displayData.heroSubtitle)]
                ),
                div(attributes: {'style': 'height: 30px;'}, []),

                div(
                    attributes: {
                      'style': 'flex-grow: 1; width: 100%; background-color: #EEEEEE; border-radius: 12px; overflow: hidden; position: relative;'
                    },
                    [
                      img(
                          src: displayData.heroImage,
                          attributes: {
                            'style': 'width: 100%; height: 100%; object-fit: cover; position: absolute; top: 0; left: 0;'
                          }
                      )
                    ]
                )
              ]
          )
        ]
    );
  }
}