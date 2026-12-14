import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart' hide Color;
import '../../constants/rs_color.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

class ProductApplicationData {
  final String title;
  final String subtitle;
  final List<ProductFeatureData> features;

  ProductApplicationData({
    required this.title,
    required this.subtitle,
    required this.features,
  });
}

class ProductFeatureData {
  final String icon;
  final String title;
  final String description;
  final String route;
  final String? buttonText;
  final List<String>? subItems;

  ProductFeatureData({
    required this.icon,
    required this.title,
    required this.description,
    required this.route,
    this.buttonText,
    this.subItems,
  });
}

class ProductsController {
  String activeProduct = "Work Observers";
  void Function()? onUpdate;

  void setProduct(String productTitle) {
    if (activeProduct != productTitle) {
      activeProduct = productTitle;
      onUpdate?.call();
    }
  }

  final List<ProductApplicationData> products = [
    ProductApplicationData(
      title: "Work Observers",
      subtitle: "Smart Workforce Management, HRMS & Field Force Platform.",
      features: [
        ProductFeatureData(
          icon: 'badge',
          title: "Smart HRMS",
          description: "Attendance with Face/QR/Live GPS, Employee KYC, Leave & Onboarding, Offer & Pay Slip Generation.",
          route: "/products/work-observers/hrms",
        ),

        ProductFeatureData(
          icon: 'meeting_room',
          title: "Visitor Management (VMS)",
          description: "Face-based check-in & check-out, visitor logs, device management & automated visitor reports.",
          route: "/products/work-observers/vms",
        ),

        ProductFeatureData(
          icon: 'school',
          title: "Smart LMS & Learning",
          description: "Video learning & assessment, progress tracking, online exams, quizzes & notification alerts.",
          route: "/products/work-observers/lms",
        ),

        ProductFeatureData(
          icon: 'location_on',
          title: "Field Operations & CRM",
          description: "Live GPS route tracking, DWR plans, tour program management, digital catalogue & lead explorer.",
          route: "/products/work-observers/crm",
        ),
        ProductFeatureData(
          icon: 'groups',
          title: "Smart Workspace",
          description: "Meeting management, event planning, secure note sharing, email integration & team collaboration.",
          route: "/products/work-observers/workspace",
        ),

        ProductFeatureData(
          icon: 'notifications_active',
          title: "Alerts & Reminders",
          description: "Automated DWR submission reminders, customer visit alerts, lead follow-up reminders & meeting alerts.",
          route: "/products/work-observers/alerts",
        ),
      ],
    ),
    ProductApplicationData(
      title: "Rank Crackers",
      subtitle: "All-in-one exam preparation app, mock tests, PYQs & job updates.",
      features: [
        ProductFeatureData(
          icon: 'school',
          title: "Comprehensive Exam Prep",
          description: "Structured mock tests, previous years questions (PYQs), current affairs & expert study notes.",
          route: "/products/rank-crackers/prep",
        ),

        ProductFeatureData(
          icon: 'work_outline',
          title: "Latest Job & Vacancy Alerts",
          description: "Instant notifications for government jobs, upcoming competitive exams & vacancy updates.",
          route: "/products/rank-crackers/jobs",
        ),

        ProductFeatureData(
          icon: 'insights',
          title: "Track Your Progress",
          description: "Detailed performance analytics, accuracy meters, percentile ranking & weakness analysis.",
          route: "/products/rank-crackers/analytics",
        ),

        ProductFeatureData(
          icon: 'emoji_events',
          title: "Olympiad & Competitions",
          description: "Participate in national level student olympiads, live quizzes, and competitive rank challenges.",
          route: "/products/rank-crackers/olympiad",
        ),

        ProductFeatureData(
          icon: 'assignment',
          title: "Practice Tools & PYQs",
          description: "Chapter-wise quick tests, solved PYQ question bank, and smart timed practice sessions.",
          route: "/products/rank-crackers/practice",
        ),

        ProductFeatureData(
          icon: 'groups',
          title: "For Every Learner",
          description: "Dedicated learning tracks for school students, entrance exam aspirants, and government job seekers.",
          route: "/products/rank-crackers/learners",
        ),
      ],
    ),
    ProductApplicationData(
      title: "Rachit Bharat News",
      subtitle: "Your trusted Hindi news platform with 24/7 live updates & in-depth reporting.",
      features: [
        ProductFeatureData(
          icon: 'newspaper',
          title: "Latest News & Real-time Alerts",
          description: "Instant updates from India and around the world with 500+ news articles published daily.",
          route: "/products/rachit-bharat/latest-news",
        ),

        ProductFeatureData(
          icon: 'live_tv',
          title: "Live News & Video Streaming",
          description: "Watch 24/7 live broadcasts, ground reporting, debates, and exclusive video coverage.",
          route: "/products/rachit-bharat/live-stream",
        ),

        ProductFeatureData(
          icon: 'category',
          title: "Multi-Category Coverage",
          description: "Diverse reporting across politics, business, sports, technology, governance, and entertainment.",
          route: "/products/rachit-bharat/categories",
        ),

        ProductFeatureData(
          icon: 'groups',
          title: "For Every Indian",
          description: "Reliable, unbiased, and citizen-first journalism dedicated to truth, awareness, and public voice.",
          route: "/products/rachit-bharat/editorial",
        ),

        ProductFeatureData(
          icon: 'language',
          title: "24/7 National & Global Desk",
          description: "Round-the-clock live updates serving over 1M+ active monthly readers across states and globally.",
          route: "/products/rachit-bharat/global-desk",
        ),

        ProductFeatureData(
          icon: 'article',
          title: "In-Depth Perspectives & E-Paper",
          description: "Special investigative reporting, editorial opinions, digital edition access, and curated digests.",
          route: "/products/rachit-bharat/epaper",
        ),
      ],
    ),
  ];
}
class ProductsMenuView extends StatefulComponent {
  final ProductsController controller;

  const ProductsMenuView({super.key, required this.controller});

  @override
  State<ProductsMenuView> createState() => _ProductsMenuViewState();
}

class _ProductsMenuViewState extends State<ProductsMenuView> {
  @override
  void initState() {
    super.initState();
    component.controller.onUpdate = () => setState(() {});
  }

  @override
  Component build(BuildContext context) {
    final activeData = component.controller.products.firstWhere(
          (prod) => prod.title == component.controller.activeProduct,
      orElse: () => component.controller.products.first,
    );

    return div(
      attributes: {
        'style': 'width: 100%; height: 477px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
      },
      [
        div(
          attributes: {
            'style': 'width: 380px; height: 100%; background-color: #1A1C23; padding: 15px 12px; display: flex; flex-direction: column; justify-content: flex-start; border-bottom-left-radius: 12px; box-sizing: border-box; overflow-y: auto;'
          },
          component.controller.products.map((app) {
            bool isActive = app.title == component.controller.activeProduct;

            return div(
              events: {
                'mouseenter': (e) => component.controller.setProduct(app.title),
              },
              attributes: {
                'style': 'height: 85px; min-height: 85px; max-height: 85px; width: 100%; margin-bottom: 6px; padding: 0 15px; background-color: ${isActive ? "white" : "transparent"}; border-radius: 8px; cursor: pointer; transition: background-color 0.15s ease; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center; overflow: hidden;'
              },
              [
                RSText(
                  app.title,
                  style: TStyle.f16_B.styleWith(color: isActive ? const Color(0xFF1B1D24) : const Color(0xFFFFFFFF)),
                  maxLine: 1,
                ),
                div(attributes: {'style': 'height: 4px;'}, []),
                RSText(
                  app.subtitle,
                  style: TStyle.f12_R.styleWith(color: isActive ? const Color(0xFF616161) : const Color(0xFF9E9E9E)),
                  maxLine: 2,
                ),
              ],
            );
          }).toList(),
        ),
        div(
          attributes: {
            'style': 'flex-grow: 1; background-color: white; overflow-y: auto; height: 100%;'
          },
          [
            _buildFeaturesGridView(activeData.features),
          ],
        ),
      ],
    );
  }

  Component _buildFeaturesGridView(List<ProductFeatureData> features) {
    int columns = 3;
    int totalRows = (features.length / columns).ceil();

    return div(
      attributes: {
        'style': 'width: 100%; height: 100%; display: grid; grid-template-columns: repeat($columns, 1fr); grid-auto-rows: 1fr; align-content: flex-start;'
      },
      features.asMap().entries.map((entry) {
        int index = entry.key;
        var item = entry.value;

        int currentRow = index ~/ columns;
        int currentCol = index % columns;

        bool hasRightBorder = currentCol != columns - 1;
        bool hasBottomBorder = currentRow != totalRows - 1;

        return _buildFeatureCell(
          item,
          hasBottomBorder: hasBottomBorder,
          hasRightBorder: hasRightBorder,
        );
      }).toList(),
    );
  }

  Component _buildFeatureCell(
      ProductFeatureData item, {
        required bool hasBottomBorder,
        required bool hasRightBorder,
      }) {
    return a(
      href: item.route,
      classes: 'service-cell',
      attributes: {
        'style': 'padding: 30px 25px; border-right: ${hasRightBorder ? "1px solid #EAEAEA" : "none"}; border-bottom: ${hasBottomBorder ? "1px solid #EAEAEA" : "none"}; display: flex; flex-direction: column; align-items: flex-start; cursor: pointer; text-decoration: none;'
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
              attributes: {'style': 'color: #1A3BB2; font-size: 26px; transition: color 0.2s ease;'},
              [Component.text(item.icon)],
            )
          ],
        ),
        div(attributes: {'style': 'height: 15px;'}, []),

        div(
          attributes: {'style': 'display: flex; align-items: center; gap: 8px; width: 100%;'},
          [
            span(
              classes: 'service-title',
              attributes: {'style': 'font-size: 15px; font-weight: 600; color: #1B1D24; transition: color 0.2s ease; letter-spacing: -0.2px;'},
              [Component.text(item.title)],
            ),
            span(
              classes: 'material-icons-outlined service-arrow',
              attributes: {'style': 'color: #1A3BB2; font-size: 18px; opacity: 0; transform: translateX(-10px); transition: all 0.3s ease;'},
              [Component.text('arrow_forward')],
            ),
          ],
        ),
        div(attributes: {'style': 'height: 8px;'}, []),

        RSText(
          item.description,
          style: TStyle.f12_R.styleWith(color: const Color(0xFF757575)),
          maxLine: 3,
        ),
      ],
    );
  }
}