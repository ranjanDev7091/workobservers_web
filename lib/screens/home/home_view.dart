import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart' hide Color;
import 'dart:async';
import '../../../constants/rs_color.dart';
import '../../../widgets/style/rs_style.dart';
import '../../../widgets/style/rs_t_i_b.dart';
import '../footer_section.dart';

class HeroSectionData {
  final String title;
  final String subtitle;
  final String? buttonText;
  final String tabName;
  final String imageUrl;

  HeroSectionData({
    required this.title,
    required this.subtitle,
    this.buttonText,
    required this.tabName,
    required this.imageUrl,
  });
}

@client
class HomeView extends StatefulComponent {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int activeIndex = 0;
  Timer? _autoSlideTimer;

  final List<HeroSectionData> heroData = [
    HeroSectionData(
      title: "Your trusted partner for\nguaranteed software delivery",
      subtitle:
          "Combining advanced technology and decades of industry insight, we design and develop bespoke full-cycle solutions tailored to deliver your unique software vision.",
      tabName: "REOSPARK overview",
      imageUrl: "images/Reospark review.png",
    ),
    HeroSectionData(
      title: "Harness the full potential\nof your data",
      subtitle:
          "Maximize your business potential by delving deeper into your data and gaining invaluable insights into your customers' needs.",
      buttonText: "View service",
      tabName: "Data&AI",
      imageUrl: "images/Data_ai.png",
    ),
    HeroSectionData(
      title: "Deliver industry-leading\nfinancial services",
      subtitle:
          "Strategically address risks while unlocking the full potential of Big Data for the financial services sector with our custom fintech solutions.",
      buttonText: "Explore industry solutions",
      tabName: "Fintech",
      imageUrl: "images/Fintech.jpeg",
    ),
    HeroSectionData(
      title: "Enable streamlined energy\nmanagement",
      subtitle:
          "Maximize productivity, increase accessibility, ensure safety, and promote sustainability throughout your energy ecosystem.",
      buttonText: "Explore industry solutions",
      tabName: "Energy",
      imageUrl: "images/Energy.png",
    ),
  ];

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _startAutoSlide();
      });
    }
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    super.dispose();
  }

  void _startAutoSlide() {
    if (!kIsWeb) return;
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        activeIndex = (activeIndex + 1) % heroData.length;
      });
    });
  }

  void _onManualInteraction(int index) {
    if (activeIndex != index) {
      setState(() {
        activeIndex = index;
      });
      _startAutoSlide();
    }
  }

  @override
  Component build(BuildContext context) {
    return div(

      attributes: {
        'style': 'width: 100%; display: block; position: relative; background-color: #ffffff;'
      },

      [

        div(
          classes: 'hero-container',
          [
            ...List.generate(heroData.length, (index) {
              bool isActive = index == activeIndex;
              return _buildHeroAccordionItem(index, isActive);
            }),
          ],
        ),
        const LogoMarquee(),
        const IndustriesServedSection(),
        const DominatingStatsSection(),
        const AiEcosystemSection(),
        const FlagshipProductsSection(),
        const TechArsenalSection(),
        const ClientTestimonialsSection(),
        const DiscoveryCtaSection(),
        const FooterSection(),
      ],
    );
  }

  Component _buildHeroAccordionItem(int index, bool isActive) {
    final data = heroData[index];

    return div(
      key: Key('hero_tab_$index'),
      classes: 'hero-tab ${isActive ? "active" : ""}',
      events: isActive ? {} : {'click': (e) => _onManualInteraction(index)},
      attributes: {'style': "background-image: url('${data.imageUrl}');"},
      [
        // div(classes: 'hero-overlay', []),
        div(
          classes: 'hero-overlay',
          attributes: {
            'style':
                'background: rgba(0, 0, 0, 0.3); position: absolute; top: 0; left: 0; right: 0; bottom: 0; z-index: 1;',
          },
          [],
        ),
        _buildActiveHeroContent(data, index),
        _buildVerticalTab(index),
      ],
    );
  }

  Component _buildVerticalTab(int index) {
    return div(classes: 'tab-collapsed-content', [
      div(classes: 'vertical-text', [
        RSText(heroData[index].tabName, style: TStyle.f14_M.styleWith(color: const Color(0xFFFFFFFF))),
        span(
          classes: 'material-icons-outlined',
          attributes: {'style': 'color: white; font-size: 12px; margin-top: 8px;'},
          [Component.text('circle_outlined')],
        ),
      ]),
      button(
        classes: 'icon-circle-btn',
        attributes: {'type': 'button', 'style': 'width: 40px; height: 40px;'},
        [
          span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 16px;'}, [Component.text('add')]),
        ],
      ),
    ]);
  }


  Component _buildBottomSection(String title, Component content) {
    return div(
      attributes: {'style': 'display: flex; flex-direction: column; width: 100%; max-width: 650px; margin-top: 10px;'},
      [
        // div(attributes: {
        //   'style': 'height: 1px; width: 100%; background: linear-gradient(to right, rgba(255,255,255,0.8) 15%, rgba(255,255,255,0.2) 15%); margin-bottom: 15px;'
        // },
        //[]),
        RSText(title, style: TStyle.f14_B.styleWith(color: const Color(0xFFFFFFFF))),
        div(
          attributes: {
            'style':
                'height: 3px; width: 50px; background: linear-gradient(90deg, #044B75, #4285F4); margin-top: 8px; border-radius: 2px;',
          },
          [],
        ),
        div(attributes: {'style': 'margin-top: 15px;'}, [content]),
      ],
    );
  }

  Component _buildAwardsLogos() {
    return div(
      attributes: {'style': 'display: flex; gap: 30px; align-items: center;'},
      [
        img(
          src: 'https://placehold.co/60x60/transparent/white?text=100',
          attributes: {'style': 'height: 45px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/60x60/transparent/white?text=GOLD',
          attributes: {'style': 'height: 45px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/60x60/transparent/white?text=ISO',
          attributes: {'style': 'height: 45px; opacity: 0.9;'},
        ),
      ],
    );
  }

  Component _buildServicesGrid() {
    return div(
      attributes: {'style': 'display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px 20px;'},
      [
        RSText("Business intelligence", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        RSText("Artificial intelligence", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        RSText("Machine learning", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        RSText("Data strategy", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        RSText("Intelligent automation", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        RSText("MLOps", style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
      ],
    );
  }

  Component _buildActiveHeroContent(HeroSectionData activeData, int index) {
    return div(classes: 'tab-active-content', [
      div(classes: 'active-tab-indicator', [
        RSText(activeData.tabName, style: TStyle.f12_M.styleWith(color: const Color(0xFFFFFFFF))),
        span(
          classes: 'material-icons-outlined',
          attributes: {'style': 'color: white; font-size: 12px; margin-left: 6px;'},
          [Component.text('circle_outlined')],
        ),
      ]),

      div(classes: 'content-wrapper', [
        div(classes: 'hero-title', [Component.text(activeData.title)]),
        div(classes: 'hero-subtitle', [Component.text(activeData.subtitle)]),

        if (activeData.buttonText != null)
          div(
            attributes: {'style': 'display: flex; margin-top: 10px; margin-bottom: 25px;'},
            [
              button(
                attributes: {
                  'type': 'button',
                  'style':
                  'background-color: white; color: black; padding: 10px 24px; border-radius: 24px; border: none; display: flex; align-items: center; cursor: pointer; font-weight: bold; font-size: 14px; transition: transform 0.2s;',
                },
                [
                  Component.text(activeData.buttonText!),
                  span(
                    classes: 'material-icons-outlined',
                    attributes: {'style': 'font-size: 16px; margin-left: 6px;'},
                    [Component.text('arrow_outward')],
                  ),
                ],
              ),
            ],
          ),

        if (index == 0) _buildBottomSection("Awards", _buildAwardsLogos()),
        if (index == 1) _buildBottomSection("Services", _buildServicesGrid()),
        if (index == 2) _buildBottomSection("Clients", _buildFintechClients()),
        if (index == 3) _buildBottomSection("Clients", _buildEnergyClients()),
      ]),

      div(classes: 'progress-bar-container', [
        div(key: Key('prog_bar_inner_$index'), classes: 'progress-bar-fill', []),
      ]),

      div(classes: 'arrow-controls', [
        _buildArrowBtn('arrow_back', () {
          int prevIndex = activeIndex > 0 ? activeIndex - 1 : heroData.length - 1;
          _onManualInteraction(prevIndex);
        }),
        _buildArrowBtn('arrow_forward', () {
          int nextIndex = activeIndex < heroData.length - 1 ? activeIndex + 1 : 0;
          _onManualInteraction(nextIndex);
        }),
      ]),
    ]);
  }


  Component _buildFintechClients() {
    return div(
      classes: 'hero-clients-grid',
      attributes: {'style': 'display: flex; gap: 35px; align-items: center;'},
      [
        img(
          src: 'https://placehold.co/120x30/transparent/white?text=AdviserConnect',
          attributes: {'style': 'height: 35px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/100x40/transparent/white?text=V5',
          attributes: {'style': 'height: 30px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/120x35/transparent/white?text=SAMSUNG',
          attributes: {'style': 'height: 30px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/100x40/transparent/white?text=RELAXO',
          attributes: {'style': 'height: 30px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/100x30/transparent/white?text=Maruti Suzuki',
          attributes: {'style': 'height: 40px; opacity: 0.9;'},
        ),
      ],
    );
  }

  Component _buildEnergyClients() {
    return div(
      classes: 'hero-clients-grid',
      attributes: {'style': 'display: flex; gap: 35px; align-items: center;'},
      [
        img(
          src: 'https://placehold.co/120x40/transparent/white?text=Gyan Tantra',
          attributes: {'style': 'height: 35px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/120x30/transparent/white?text=Doordarshi News',
          attributes: {'style': 'height: 35px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/120x40/transparent/white?text=FABER',
          attributes: {'style': 'height: 30px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/120x40/transparent/white?text=Force India',
          attributes: {'style': 'height: 35px; opacity: 0.9;'},
        ),
        img(
          src: 'https://placehold.co/120x30/transparent/white?text=Literacy India',
          attributes: {'style': 'height: 35px; opacity: 0.9;'},
        ),
      ],
    );
  }
  Component _buildArrowBtn(String icon, VoidCallback onTap) {
    return button(
      events: {
        'click': (e) {
          e.preventDefault();
          e.stopPropagation();
          onTap();
        },
      },
      classes: 'icon-circle-btn',
      attributes: {'type': 'button', 'style': 'width: 40px; height: 40px; z-index: 100; margin-left: 10px;'},
      [
        span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px;'}, [Component.text(icon)]),
      ],
    );
  }

  Component _buildSuccessStoryCard(String title, String clientName) {
    return div(
      attributes: {
        'style':
            'min-width: 300px; height: 400px; border-radius: 12px; background-color: #1A1C23; position: relative; overflow: hidden; display: flex; flex-direction: column; justify-content: flex-end; padding: 25px;',
      },
      [
        div(
          attributes: {
            'style':
                'position: absolute; top: 0; left: 0; right: 0; bottom: 0; background: linear-gradient(to bottom, transparent 40%, rgba(0,0,0,0.8) 100%); z-index: 1;',
          },
          [],
        ),
        div(
          attributes: {
            'style':
                'position: absolute; top: 20px; left: 20px; background-color: rgba(255,255,255,0.2); padding: 5px 10px; border-radius: 20px; z-index: 2; color: white; font-size: 12px; display: flex; align-items: center; gap: 5px;',
          },
          [
            span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 14px;'}, [text('play_circle')]),
            text("Watch the video"),
          ],
        ),
        h3(
          attributes: {
            'style':
                'color: white; font-size: 20px; font-weight: 500; z-index: 2; margin-bottom: 15px; line-height: 1.4;',
          },
          [text(title)],
        ),
        div(
          attributes: {
            'style':
                'position: absolute; bottom: 25px; right: 25px; width: 35px; height: 35px; border-radius: 50%; border: 1px solid rgba(255,255,255,0.5); display: flex; align-items: center; justify-content: center; z-index: 2; color: white; cursor: pointer;',
          },
          [text("+")],
        ),
      ],
    );
  }
}

class LogoMarquee extends StatelessComponent {
  const LogoMarquee({super.key});

  @override
  Component build(BuildContext context) {
    final List<String> clientLogos = [
      'logos/work observer.png',
      'logos/advisorConnect.PNG',
      'logos/anand.png',
      'logos/deepu prakshan.png',
      'logos/digi gyan.png',
      'logos/force india.png',
      'logos/gyan.png',
      'logos/samsung.png',
      'logos/v5.png',
      'logos/nearzo.jpeg',
      'logos/cos.png',
      'logos/studyville.png',
      'logos/overseas.jpeg',
    ];

    return div(
      classes: 'marquee-section',
      [
        div(classes: 'marquee-container', [
          div(classes: 'marquee-content-left', [
            ...clientLogos.map((logoPath) => _buildLogoBox(logoPath)),
            ...clientLogos.map((logoPath) => _buildLogoBox(logoPath)),
          ]),
        ]),

        div(classes: 'marquee-container marquee-row-gap', [
          div(classes: 'marquee-content-right', [
            ...clientLogos.reversed.map((logoPath) => _buildLogoBox(logoPath)),
            ...clientLogos.reversed.map((logoPath) => _buildLogoBox(logoPath)),
          ]),
        ]),
      ],
    );
  }

  Component _buildLogoBox(String logoPath) {
    return div(classes: 'logo-box', [
      img(src: logoPath, classes: 'logo-image', attributes: {'alt': 'Client Logo'}),
    ]);
  }
}

class DominatingStatsSection extends StatefulComponent {
  const DominatingStatsSection({super.key});

  @override
  State<DominatingStatsSection> createState() => _DominatingStatsSectionState();
}

class _DominatingStatsSectionState extends State<DominatingStatsSection> {
  int _animTrigger = 0;

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'stats-section-wrapper',
      [
        div(
          classes: 'stats-card-container',
          events: {
            'mouseenter': (e) => setState(() => _animTrigger++),
          },
          [
            div(
              classes: 'stats-header-row',
              [
                div(
                  classes: 'stats-header-left',
                  [
                    div(
                      classes: 'stats-title-col',
                      [
                        RSText(
                          'Dominating Digital Transformation For',
                          style: TStyle.f32_B.styleWith(color: const Color(0xFF1B1D24)),
                          maxLine: 3,
                        ),
                        RSText(
                          '1200+ Industry Leaders',
                          style: TStyle.f32_B.styleWith(color: const Color(0xFF044B75)),
                          maxLine: 2,
                        ),
                      ],
                    ),
                  ],
                ),

                div(
                  classes: 'stats-header-right',
                  [
                    div(
                      classes: 'stat-number-wrapper',
                      [
                        AnimatedStatNumber(
                          key: Key('stat_top_$_animTrigger'),
                          text: '300+',
                          style: TStyle.f32_B,
                          color: const Color(0xFF1B1D24),
                        ),
                      ],
                    ),
                    RSText(
                      'Global enterprises trust ReoSpark to lead their transformation',
                      style: TStyle.f16_B.styleWith(color: const Color(0xFF044B75)),
                      maxLine: 3,
                    ),
                  ],
                ),
              ],
            ),

            div(
              classes: 'stats-grid',
              [
                _buildStatBox('120+', 'Developers', true),
                _buildStatBox('12+', 'A decade of enterprise delivery, zero shortcuts', true),
                _buildStatBox('600+', 'Complex problems, delivered at scale', true),
                _buildStatBox('24+', 'Agentforce & AI, built for enterprise complexity', false),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildStatBox(String number, String description, bool showBorder) {
    return div(
      classes: 'stat-grid-box ${showBorder ? "" : "no-border"}',
      [
        div(
          classes: 'stat-number-wrapper',
          [
            AnimatedStatNumber(
              key: Key('stat_box_${_animTrigger}_$number'),
              text: number,
              style: TStyle.f24_B,
              color: const Color(0xFF1B1D24),
            ),
          ],
        ),
        RSText(
          description,
          style: TStyle.f14_M.styleWith(color: const Color(0xFF044B75)),
          maxLine: 4,
        ),
      ],
    );
  }
}

class AnimatedStatNumber extends StatefulComponent {
  final String text;
  final TStyle style;
  final Color color;

  const AnimatedStatNumber({
    super.key,
    required this.text,
    required this.style,
    required this.color,
  });

  @override
  State<AnimatedStatNumber> createState() => _AnimatedStatNumberState();
}

class _AnimatedStatNumberState extends State<AnimatedStatNumber> {
  int _currentValue = 0;
  int _targetValue = 0;
  String _suffix = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final raw = component.text.trim();
    _targetValue = int.tryParse(raw.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
    _suffix = raw.replaceAll(RegExp(r'[\d]'), '');

    if (kIsWeb) {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) _startAnimation();
      });
    } else {
      _currentValue = _targetValue;
    }
  }

  void _startAnimation() {
    _timer?.cancel();
    if (_targetValue == 0) return;

    setState(() => _currentValue = 0);

    final step = (_targetValue / 35).ceil().clamp(1, _targetValue);

    _timer = Timer.periodic(const Duration(milliseconds: 35), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _currentValue += step;
        if (_currentValue >= _targetValue) {
          _currentValue = _targetValue;
          t.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return RSText(
      '$_currentValue$_suffix',
      style: component.style.styleWith(color: component.color),
      maxLine: 1,
    );
  }
}


class AiEcosystemSection extends StatelessComponent {
  const AiEcosystemSection({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'ai-section-wrapper',
      [
        div(
          classes: 'ai-video-box',
          [
            video(
              src: 'videos/ai_video.mp4',
              attributes: {
                'autoplay': 'autoplay',
                'loop': 'loop',
                'muted': 'muted',
                'playsinline': 'playsinline',
                'webkit-playsinline': 'webkit-playsinline',
                'preload': 'auto',
              },
              [],
            ),

            div(
              classes: 'ai-brand-badge',
              [
                RSText(
                  'ReosparkAI',
                  style: TStyle.f28_R.styleWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            div(classes: 'ai-video-gradient', []),
          ],
        ),

        div(
          classes: 'ai-content-box',
          [
            div(
              classes: 'ai-tagline',
              [
                RSText(
                  'Engineering AI Ecosystems',
                  style: TStyle.f16_S.styleWith(color: const Color(0xFF044B75)),
                ),
              ],
            ),
            div(
              classes: 'ai-heading',
              [
                RSText(
                  'That integrates seamlessly with\nyour goals',
                  style: TStyle.f32_B.styleWith(color: const Color(0xFFFFFFFF)),
                  maxLine: 2,
                ),
              ],
            ),
            div(
              classes: 'ai-description',
              [
                RSText(
                  'AI isn\'t just about models - it\'s about business outcomes which are measurable. We engineer end-to-end AI ecosystems that creates data, automation, and enterprise platforms to accelerate growth. Whether it\'s embedding AI into Salesforce, modernizing legacy systems, or launching intelligent digital products, Reospark has an award winning team that ensures your AI strategy is aligned, secure, and built to scale as per modern tech.',
                  style: TStyle.f16_R.styleWith(color: const Color(0xFFA0A0A0)),
                  maxLine: 6,
                ),
              ],
            ),

            div(
              classes: 'ai-features-grid',
              [
                _buildFeatureList('GenAI\nIntegration', ['AI Agents', 'Chatbots', 'Coding\nAssistants']),
                _buildFeatureList('Computer\nVision', [
                  'Quality\nControl',
                  'Facial\nRecognition',
                  'Image\nIntelligence',
                ]),
                _buildFeatureList('Data\nEngineering', [
                  'AI Data\nPipelines',
                  'Scalable\nInfrastructure',
                  'AI-ready\nArchitecture',
                ]),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildFeatureList(String title, List<String> items) {
    return div(
      classes: 'ai-feature-col',
      [
        div(
          classes: 'ai-feature-title',
          [
            RSText(
              title,
              style: TStyle.f18_S.styleWith(color: const Color(0xFFFFFFFF)),
              maxLine: 2,
            ),
          ],
        ),
        div(
          classes: 'ai-feature-list',
          items
              .map(
                (item) => div(
              classes: 'ai-feature-item',
              [
                span(
                  classes: 'material-icons-outlined ai-feature-icon',
                  [Component.text('check_circle')],
                ),
                div(
                  classes: 'ai-feature-text',
                  [
                    RSText(
                      item,
                      style: TStyle.f14_M.styleWith(color: const Color(0xFFCCCCCC)),
                      maxLine: 2,
                    ),
                  ],
                ),
              ],
            ),
          )
              .toList(),
        ),
      ],
    );
  }
}

class TestimonialItem {
  final String quote;
  final String author;
  final String designation;

  const TestimonialItem({
    required this.quote,
    required this.author,
    required this.designation,
  });
}

class ClientTestimonialsSection extends StatefulComponent {
  const ClientTestimonialsSection({super.key});

  @override
  State<ClientTestimonialsSection> createState() => _ClientTestimonialsSectionState();
}

class _ClientTestimonialsSectionState extends State<ClientTestimonialsSection> {
  int currentIndex = 0;

  static const List<TestimonialItem> testimonials = [
    TestimonialItem(
      quote:
      'REOSPARK TECHNOLOGY PVT. LTD. has been an excellent technology partner for our educational content requirements. Their team developed high-quality Lecture Videos, TG Activities, and Blackboard Teaching Videos that made our learning materials more engaging and interactive. We were particularly impressed with their creativity, attention to detail, and timely project delivery.',
      author: 'Mr. Arpit Mittal',
      designation: 'Director of Student Adviser',
    ),
    TestimonialItem(
      quote:
      'We had a great experience working with REOSPARK TECHNOLOGY PVT. LTD. Their team is highly professional, creative, and committed to delivering quality work on time. They supported us with digital content solutions, and the final output exceeded our expectations. Their communication throughout the project was excellent, and they were always open to feedback.',
      author: 'Mr. OP. Arora',
      designation: 'Director of Choice On Studio',
    ),
    TestimonialItem(
      quote:
      'Work Observers has made HR and employee management much more efficient. From attendance tracking and leave management to offer letters, payslips, LMS training modules, and custom reports, everything is available on a single platform. The software is easy to use, highly customizable, and has helped us save both time and operational costs.',
      author: 'Mr. Nirbhay Shukla',
      designation: 'Director of O₂ Info System',
    ),
  ];

  void _nextSlide() {
    setState(() {
      currentIndex = (currentIndex + 1) % testimonials.length;
    });
  }

  void _prevSlide() {
    setState(() {
      currentIndex = (currentIndex - 1 + testimonials.length) % testimonials.length;
    });
  }

  @override
  Component build(BuildContext context) {
    final len = testimonials.length;
    final card1 = testimonials[currentIndex % len];
    final card2 = testimonials[(currentIndex + 1) % len];
    final card3 = testimonials[(currentIndex + 2) % len];

    return div(
      classes: 'testimonials-section',
      [
        div(
          classes: 'testimonials-container',
          [
            div(
              classes: 'testimonials-header',
              [
                div(
                  classes: 'testimonials-tag',
                  [
                    RSText(
                      'CLIENT TESTIMONIALS',
                      style: TStyle.f12_B.styleWith(color: const Color(0xFF044B75)),
                    ),
                  ],
                ),
                div(
                  classes: 'testimonials-headline',
                  [
                    RSText(
                      'Trusted By Growing Enterprises',
                      style: TStyle.f32_B.styleWith(color: const Color(0xFF1B1D24)),
                      maxLine: 1,
                    ),
                  ],
                ),
                div(classes: 'testimonials-title-bar', []),
              ],
            ),

            div(
              classes: 'testimonials-slider-row',
              [
                button(
                  classes: 'slider-nav-btn',
                  events: {'click': (e) => _prevSlide()},
                  attributes: {'type': 'button', 'aria-label': 'Previous'},
                  [
                    span(
                      classes: 'material-icons-outlined',
                      [Component.text('chevron_left')],
                    ),
                  ],
                ),

                div(
                  key: Key('testimonial_row_$currentIndex'),
                  classes: 'testimonials-cards-viewport',
                  [
                    _buildSpeechCard(card1, slotClass: ''),
                    _buildSpeechCard(card2, slotClass: 'card-slot-2nd'),
                    _buildSpeechCard(card3, slotClass: 'card-slot-3rd'),
                  ],
                ),

                button(
                  classes: 'slider-nav-btn',
                  events: {'click': (e) => _nextSlide()},
                  attributes: {'type': 'button', 'aria-label': 'Next'},
                  [
                    span(
                      classes: 'material-icons-outlined',
                      [Component.text('chevron_right')],
                    ),
                  ],
                ),
              ],
            ),

            div(
              classes: 'testimonials-dots-row',
              List.generate(testimonials.length, (index) {
                final isActive = index == currentIndex;
                return button(
                  classes: 'testimonial-dot ${isActive ? "active" : ""}',
                  events: {'click': (e) => setState(() => currentIndex = index)},
                  attributes: {'type': 'button'},
                  [],
                );
              }),
            ),
          ],
        ),
      ],
    );
  }

  Component _buildSpeechCard(TestimonialItem item, {required String slotClass}) {
    return div(
      classes: 'speech-bubble-card $slotClass',
      [
        div(
          classes: 'bubble-top-banner',
          [
            div(
              classes: 'bubble-quote-icon',
              [Component.text('“')],
            ),
            svg(
              classes: 'bubble-curve-svg',
              attributes: {
                'viewBox': '0 0 360 120',
                'preserveAspectRatio': 'none',
              },
              [
                path(
                  attributes: {
                    'd': 'M 0,120 L 0,85 C 50,60 105,42 165,36 L 228,32 C 205,52 192,70 186,82 C 235,84 295,96 360,108 L 360,120 Z',
                    'fill': '#FFFFFF',
                  },
                  [],
                ),
              ],
            ),
          ],
        ),

        div(
          classes: 'bubble-content-body',
          [
            p(
              classes: 'bubble-quote-text',
              [Component.text('"${item.quote}"')],
            ),
            div(
              classes: 'bubble-author-row',
              [
                span(classes: 'bubble-dash', [Component.text('— ')]),
                span(classes: 'bubble-author-name', [Component.text(item.author)]),
                span(classes: 'bubble-author-role', [Component.text(' , ${item.designation}')]),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class IndustryItemData {
  final String title;
  final String description;
  final String icon;
  final String route;

  const IndustryItemData({
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
  });
}

class IndustriesServedSection extends StatelessComponent {
  const IndustriesServedSection({super.key});

  static const List<IndustryItemData> industries = [
    IndustryItemData(
      title: 'BFSI',
      description: 'Core banking workflows, digital wallets & financial security.',
      icon: 'account_balance',
      route: '/industries/bfsi',
    ),
    IndustryItemData(
      title: 'Professional Services',
      description: 'Consulting operations, team productivity & workflows.',
      icon: 'business_center',
      route: '/industries/professional-services',
    ),
    IndustryItemData(
      title: 'NBFC',
      description: 'Digital lending engines, regulatory reporting & KYC.',
      icon: 'currency_rupee',
      route: '/industries/nbfc',
    ),
    IndustryItemData(
      title: 'Education',
      description: 'Interactive LMS, campus portals & online evaluations.',
      icon: 'school',
      route: '/industries/education',
    ),

    IndustryItemData(
      title: 'Banking',
      description: 'RBI-aligned, auditor-defensible, branch-to-app.',
      icon: 'account_balance_wallet',
      route: '/industries/banking',
    ),
    IndustryItemData(
      title: 'Insurance',
      description: 'Underwriting, claims & policyholder operations.',
      icon: 'security',
      route: '/industries/insurance',
    ),
    IndustryItemData(
      title: 'Healthcare',
      description: 'HIPAA, patient privacy & clinical-grade workflow.',
      icon: 'favorite_border',
      route: '/industries/healthcare',
    ),
    IndustryItemData(
      title: 'Government',
      description: 'Sovereign deployment & citizen-facing portals.',
      icon: 'domain',
      route: '/industries/government',
    ),
    IndustryItemData(
      title: 'Retail',
      description: 'Omni-channel commerce & single customer views.',
      icon: 'shopping_bag',
      route: '/industries/retail',
    ),
    IndustryItemData(
      title: 'Media',
      description: 'Personalization, distribution & audience metrics.',
      icon: 'tv',
      route: '/industries/media',
    ),
    IndustryItemData(
      title: 'Travel',
      description: 'Booking engines & end-to-end traveller journeys.',
      icon: 'flight_takeoff',
      route: '/industries/travel',
    ),
    IndustryItemData(
      title: 'Publication',
      description: 'Digital editorial workflows, DRM & multi-format content distribution.',
      icon: 'menu_book',
      route: '/industries/publication',
    ),
  ];

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'industries-served-section',
      [
        div(
          classes: 'industries-container',
          [
            div(
              classes: 'industries-header',
              [
                div(
                  classes: 'industries-tag',
                  [
                    RSText(
                      'INDUSTRIES SERVED',
                      style: TStyle.f12_B.styleWith(color: const Color(0xFF044B75)),
                    ),
                  ],
                ),
                div(
                  classes: 'industries-headline',
                  [
                    RSText(
                      'In production wherever the work has to defend itself.',
                      style: TStyle.f32_B.styleWith(color: const Color(0xFF1B1D24)),
                      maxLine: 2,
                    ),
                  ],
                ),
                div(
                  classes: 'industries-subtext',
                  [
                    RSText(
                      'We run inside institutions operating under strict regulations — and consumer businesses scaling globally.',
                      style: TStyle.f16_R.styleWith(color: const Color(0xFF6B7280)),
                      maxLine: 2,
                    ),
                  ],
                ),
              ],
            ),

            div(
              classes: 'industries-grid',
              industries.map((item) => _buildIndustryCard(item)).toList(),
            ),
          ],
        ),
      ],
    );
  }

  Component _buildIndustryCard(IndustryItemData item) {
    return a(
      href: item.route,
      classes: 'industry-card',
      [
        div(
          classes: 'industry-card-top-row',
          [
            div(
              classes: 'industry-card-title-group',
              [
                div(
                  classes: 'industry-card-icon-pill',
                  [
                    span(
                      classes: 'material-icons-outlined',
                      [Component.text(item.icon)],
                    ),
                  ],
                ),
                RSText(
                  item.title,
                  style: TStyle.f16_B.styleWith(color: const Color(0xFF1B1D24)),
                  maxLine: 1,
                ),
              ],
            ),
            span(
              classes: 'material-icons-outlined industry-card-arrow',
              [Component.text('arrow_outward')],
            ),
          ],
        ),

        div(
          classes: 'industry-card-desc',
          [
            RSText(
              item.description,
              style: TStyle.f14_R.styleWith(color: const Color(0xFF6B7280)),
              maxLine: 2,
            ),
          ],
        ),
      ],
    );
  }
}
class ProductFeatureItem {
  final String title;
  final String description;
  final String icon;
  final String route;

  const ProductFeatureItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
  });
}

class ProductPlatformData {
  final String title;
  final String tag;
  final String icon;
  final String? logoUrl;
  final String headline;
  final String description;
  final String mainRoute;
  final List<ProductFeatureItem> features;

  const ProductPlatformData({
    required this.title,
    required this.tag,
    required this.icon,
    this.logoUrl,
    required this.headline,
    required this.description,
    required this.mainRoute,
    required this.features,
  });
}

class FlagshipProductsSection extends StatefulComponent {
  const FlagshipProductsSection({super.key});

  @override
  State<FlagshipProductsSection> createState() => _FlagshipProductsSectionState();
}

class _FlagshipProductsSectionState extends State<FlagshipProductsSection> {
  int activeIndex = 0;

  static const List<ProductPlatformData> platforms = [
    ProductPlatformData(
      title: 'Work Observers',
      tag: 'HRMS & Workforce Platform',
      icon: 'badge',
      logoUrl: 'logos/work_observers1.png',
      headline: 'Next-Gen Enterprise Workforce & HR Infrastructure',
      description:
      'Streamline entire employee lifecycles, visitor safety, field operations, and automated payroll from a single high-availability portal.',
      mainRoute: '/products/work-observers/hrms',
      features: [
        ProductFeatureItem(
          title: 'Smart HRMS',
          description: 'Automated biometric attendance, shifts & payroll calculation.',
          icon: 'badge',
          route: '/products/work-observers/hrms',
        ),
        ProductFeatureItem(
          title: 'Visitor Management (VMS)',
          description: 'Contactless check-ins, security badges & real-time host notifications.',
          icon: 'meeting_room',
          route: '/products/work-observers/vms',
        ),
        ProductFeatureItem(
          title: 'Smart LMS & Learning',
          description: 'Corporate training modules, lecture video delivery & evaluations.',
          icon: 'school',
          route: '/products/work-observers/lms',
        ),
        ProductFeatureItem(
          title: 'Field Operations & CRM',
          description: 'Live field staff tracking, client site logs & sales pipeline.',
          icon: 'share_location',
          route: '/products/work-observers/crm',
        ),
        ProductFeatureItem(
          title: 'Smart Workspace',
          description: 'Desk booking, branch inventory & shared asset scheduling.',
          icon: 'business',
          route: '/products/work-observers/workspace',
        ),
        ProductFeatureItem(
          title: 'Alerts & Reminders',
          description: 'Automated compliance nudges, salary roll alerts & instant alerts.',
          icon: 'notifications_active',
          route: '/products/work-observers/alerts',
        ),
      ],
    ),

    ProductPlatformData(
      title: 'Rank Crackers',
      tag: 'EdTech & Exam Analytics',
      icon: 'trending_up',
      logoUrl: 'logos/rankcrackers_logo2.png',
      headline: 'Adaptive Exam Prep & Career Readiness Engine',
      description:
      'Empowering students with adaptive practice tools, deep diagnostics, competitive olympiads, and instant employment alerts.',
      mainRoute: '/products/rank-crackers/prep',
      features: [
        ProductFeatureItem(
          title: 'Comprehensive Exam Prep',
          description: 'Full syllabus test series with dynamic question banks & mock tests.',
          icon: 'menu_book',
          route: '/products/rank-crackers/prep',
        ),
        ProductFeatureItem(
          title: 'Latest Job Alerts',
          description: 'Real-time government vacancies & verified enterprise opportunities.',
          icon: 'work_outline',
          route: '/products/rank-crackers/jobs',
        ),
        ProductFeatureItem(
          title: 'Track Your Progress',
          description: 'AI percentile diagnostics, subject heatmaps & growth metrics.',
          icon: 'insights',
          route: '/products/rank-crackers/analytics',
        ),
        ProductFeatureItem(
          title: 'Olympiad & Competitions',
          description: 'National level challenges, ranking leaderboards & scholarship badges.',
          icon: 'emoji_events',
          route: '/products/rank-crackers/olympiad',
        ),
        ProductFeatureItem(
          title: 'Practice Tools & PYQs',
          description: '10+ years solved previous papers with step-by-step smart reasoning.',
          icon: 'quiz',
          route: '/products/rank-crackers/practice',
        ),
        ProductFeatureItem(
          title: 'For Every Learner',
          description: 'Adaptive difficulty tailored from foundational school to master levels.',
          icon: 'groups',
          route: '/products/rank-crackers/learners',
        ),
      ],
    ),

    ProductPlatformData(
      title: 'Rachit Bharat',
      tag: 'Digital Media & Broadcast',
      icon: 'newspaper',
      logoUrl: 'logos/rachit1.png',
      headline: '24/7 National Digital Media & Real-Time Broadcast Suite',
      description:
      'Delivering multi-category news coverage, high-definition live streaming, regional perspectives, and investigative digital editions.',
      mainRoute: '/products/rachit-bharat/latest-news',
      features: [
        ProductFeatureItem(
          title: 'Latest News & Alerts',
          description: 'Breaking regional & global news verified by certified editorial desks.',
          icon: 'campaign',
          route: '/products/rachit-bharat/latest-news',
        ),
        ProductFeatureItem(
          title: 'Live News & Streaming',
          description: 'Ultra low-latency 24/7 video broadcasts, panels & field reports.',
          icon: 'live_tv',
          route: '/products/rachit-bharat/live-stream',
        ),
        ProductFeatureItem(
          title: 'Multi-Category Coverage',
          description: 'Economy, technology, geopolitics, sports & governance sections.',
          icon: 'dashboard',
          route: '/products/rachit-bharat/categories',
        ),
        ProductFeatureItem(
          title: 'For Every Indian',
          description: 'Grassroots citizen reportage and authentic local perspectives.',
          icon: 'public',
          route: '/products/rachit-bharat/editorial',
        ),
        ProductFeatureItem(
          title: 'Global & National Desk',
          description: 'Round-the-clock international desk verifying source credibility.',
          icon: 'language',
          route: '/products/rachit-bharat/global-desk',
        ),
        ProductFeatureItem(
          title: 'In-Depth Perspectives & E-Paper',
          description: 'Analytical op-eds, digital replica e-papers & downloadable prints.',
          icon: 'feed',
          route: '/products/rachit-bharat/epaper',
        ),
      ],
    ),
  ];

  @override
  Component build(BuildContext context) {
    final activePlatform = platforms[activeIndex];

    return div(
      classes: 'product-showcase-section',
      [
        div(
          classes: 'product-showcase-container',
          [
            div(
              classes: 'product-showcase-header',
              [
                div(
                  classes: 'product-showcase-tag',
                  [
                    RSText(
                      'FLAGSHIP SUITE',
                      style: TStyle.f12_B.styleWith(color: const Color(0xFF044B75)),
                    ),
                  ],
                ),
                div(
                  classes: 'product-showcase-headline',
                  [
                    RSText(
                      'Three core platforms. One engineering discipline.',
                      style: TStyle.f32_B.styleWith(color: const Color(0xFF1B1D24)),
                      maxLine: 2,
                    ),
                  ],
                ),
                div(
                  classes: 'product-showcase-subtext',
                  [
                    RSText(
                      'Explore our scalable, mission-critical digital platforms engineered for enterprise management, competitive examinations, and digital broadcast.',
                      style: TStyle.f16_R.styleWith(color: const Color(0xFF6B7280)),
                      maxLine: 3,
                    ),
                  ],
                ),
              ],
            ),

            div(
              classes: 'product-horizontal-tabs',
              List.generate(platforms.length, (index) {
                final item = platforms[index];
                final isActive = index == activeIndex;

                return div(
                  classes: 'product-tab-item ${isActive ? "active" : ""}',
                  events: {
                    'click': (e) => setState(() => activeIndex = index),
                    'mouseenter': (e) => setState(() => activeIndex = index),
                  },
                  [
                    div(
                      classes: 'tab-icon-box',
                      [
                        if (item.logoUrl != null)
                          img(
                            src: item.logoUrl!,
                            attributes: {
                              'style': 'width: 40; height:30px; object-fit: contain;',
                              'alt': item.title,
                            },
                          )
                        else
                          span(
                            classes: 'material-icons-outlined tab-icon',
                            [Component.text(item.icon)],
                          ),
                      ],
                    ),
                    div(
                      classes: 'tab-text-col',
                      [
                        div(classes: 'tab-title', [Component.text(item.title)]),
                        div(classes: 'tab-subtitle', [Component.text(item.tag)]),
                      ],
                    ),
                  ],
                );
              }),
            ),

            div(
              key: Key('product_panel_$activeIndex'),
              classes: 'product-active-panel',
              [
                div(
                  classes: 'product-overview-banner',
                  [
                    div(
                      classes: 'banner-info-left',
                      [
                        RSText(
                          activePlatform.headline,
                          style: TStyle.f20_B.styleWith(color: const Color(0xFF044B75)),
                          maxLine: 2,
                        ),
                        RSText(
                          activePlatform.description,
                          style: TStyle.f14_R.styleWith(color: const Color(0xFF4B5563)),
                          maxLine: 3,
                        ),
                      ],
                    ),
                    a(
                      href: activePlatform.mainRoute,
                      classes: 'banner-action-btn',
                      [
                        Component.text('Explore Platform'),
                        span(
                          classes: 'material-icons-outlined',
                          attributes: {'style': 'font-size: 16px;'},
                          [Component.text('arrow_outward')],
                        ),
                      ],
                    ),
                  ],
                ),

                div(
                  classes: 'product-features-grid',
                  activePlatform.features.map((feature) => _buildFeatureCard(feature)).toList(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildFeatureCard(ProductFeatureItem feature) {
    return a(
      href: feature.route,
      classes: 'product-feature-card',
      [
        div(
          classes: 'feature-card-header',
          [
            div(
              classes: 'feature-icon-pill',
              [
                span(
                  classes: 'material-icons-outlined',
                  [Component.text(feature.icon)],
                ),
              ],
            ),
            div(
              classes: 'feature-info-col',
              [
                RSText(
                  feature.title,
                  style: TStyle.f16_B.styleWith(color: const Color(0xFF1B1D24)),
                  maxLine: 1,
                ),
                RSText(
                  feature.description,
                  style: TStyle.f14_R.styleWith(color: const Color(0xFF6B7280)),
                  maxLine: 3,
                ),
              ],
            ),
          ],
        ),
        div(
          classes: 'feature-bottom-row',
          [
            span(
              classes: 'material-icons-outlined feature-card-arrow',
              [Component.text('arrow_outward')],
            ),
          ],
        ),
      ],
    );
  }
}

class TechStackItem {
  final String name;
  final String role;
  final String logoUrl;

  const TechStackItem({
    required this.name,
    required this.role,
    required this.logoUrl,
  });
}

class TechArsenalSection extends StatelessComponent {
  const TechArsenalSection({super.key});

  static const List<TechStackItem> techStack = [
    TechStackItem(
      name: 'React',
      role: 'Frontend UI',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg',
    ),
    TechStackItem(
      name: 'Next.js',
      role: 'Fullstack React',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg',
    ),
    TechStackItem(
      name: 'Flutter',
      role: 'Cross-Platform',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg',
    ),
    TechStackItem(
      name: 'Jaspr',
      role: 'Dart Web',
      logoUrl: 'images/logo.svg',
    ),
    TechStackItem(
      name: 'Dart',
      role: 'Client Runtime',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg',
    ),

    TechStackItem(
      name: 'HTML5',
      role: 'Web Structure',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg',
    ),
    TechStackItem(
      name: 'CSS3',
      role: 'Modern Styling',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg',
    ),

    // --- Backend & Languages ---
    TechStackItem(
      name: 'Python',
      role: 'AI & Backend',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg',
    ),
    TechStackItem(
      name: 'Django',
      role: 'Python Web',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/django/django-plain.svg',
    ),
    TechStackItem(
      name: 'DBMS',
      role: 'Data Management',
      logoUrl:
      'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="%23044B75"><path d="M12 2C6.48 2 2 3.79 2 6v12c0 2.21 4.48 4 10 4s10-1.79 10-4V6c0-2.21-4.48-4-10-4zm0 2c4.41 0 8 1.34 8 2s-3.59 2-8 2-8-1.34-8-2 3.59-2 8-2zm8 6.55c-1.57.94-4.52 1.45-8 1.45s-6.43-.51-8-1.45V8.87C5.46 9.58 8.44 10 12 10s6.54-.42 8-1.13v1.68zm0 5c-1.57.94-4.52 1.45-8 1.45s-6.43-.51-8-1.45v-1.68c1.46.71 4.44 1.13 8 1.13s6.54-.42 8-1.13v1.68zm0 5c-1.57.94-4.52 1.45-8 1.45s-6.43-.51-8-1.45v-1.68c1.46.71 4.44 1.13 8 1.13s6.54-.42 8-1.13v1.68z"/></svg>',
    ),
    TechStackItem(
      name: 'PHP',
      role: 'Server Backend',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg',
    ),
    TechStackItem(
      name: 'Java',
      role: 'Enterprise Core',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg',
    ),
    TechStackItem(
      name: 'Kotlin',
      role: 'Modern Android',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg',
    ),

    // --- Enterprise & Cloud Infra ---
    TechStackItem(
      name: 'C#',
      role: 'Backend & Services',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg',
    ),
    TechStackItem(
      name: '.NET',
      role: 'Enterprise Platform',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dotnetcore/dotnetcore-original.svg',
    ),
    TechStackItem(
      name: 'Postgre',
      role: 'SQL Database',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg',
    ),
    TechStackItem(
      name: 'MongoDB',
      role: 'NoSQL Database',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg',
    ),
    TechStackItem(
      name: 'AWS',
      role: 'Cloud Infra',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/amazonwebservices/amazonwebservices-original-wordmark.svg',
    ),
    TechStackItem(
      name: 'Docker',
      role: 'Containers & DevOps',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg',
    ),
    TechStackItem(
      name: 'REST',
      role: 'API Architecture',
      logoUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg',
    ),
  ];

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'arsenal-section',
      [
        div(
          classes: 'arsenal-container',
          [
            div(
              classes: 'arsenal-header',
              [
                div(
                  classes: 'arsenal-tag',
                  [
                    RSText(
                      'OUR ARSENAL',
                      style: TStyle.f12_B.styleWith(color: const Color(0xFF209A47)),
                    ),
                  ],
                ),
                div(
                  classes: 'arsenal-headline',
                  [
                    Component.text('Built With The '),
                    span(
                      classes: 'arsenal-headline-gradient',
                      [Component.text('Best')],
                    ),
                  ],
                ),
                div(
                  classes: 'arsenal-subtext',
                  [
                    RSText(
                      'We use cutting-edge technologies to ensure your project is fast, scalable, resilient, and future-proof.',
                      style: TStyle.f16_R.styleWith(color: const Color(0xFF6B7280)),
                      maxLine: 2,
                    ),
                  ],
                ),
              ],
            ),

            div(
              classes: 'arsenal-grid',
              techStack.map((tech) => _buildTechCard(tech)).toList(),
            ),
          ],
        ),
      ],
    );
  }

  Component _buildTechCard(TechStackItem tech) {
    return div(
      classes: 'arsenal-card',
      [
        div(classes: 'arsenal-card-dot', []),

        div(
          classes: 'arsenal-icon-box',
          [
            img(
              src: tech.logoUrl,
              classes: 'arsenal-icon-img',
              attributes: {'alt': tech.name},
            ),
          ],
        ),

        div(
          classes: 'arsenal-tech-name',
          [
            RSText(
              tech.name,
              style: TStyle.f16_B.styleWith(color: const Color(0xFF1B1D24)),
              maxLine: 1,
            ),
          ],
        ),

        div(
          classes: 'arsenal-tech-role',
          [
            RSText(
              tech.role,
              style: TStyle.f11_M.styleWith(color: const Color(0xFF94A3B8)),
              maxLine: 1,
            ),
          ],
        ),
      ],
    );
  }
}

class DiscoveryCtaSection extends StatelessComponent {
  const DiscoveryCtaSection({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'compact-cta-section',
      [
        div(
          classes: 'compact-cta-container',
          [
            div(
              classes: 'compact-cta-card',
              [
                div(
                  classes: 'cta-content-left',
                  [
                    div(
                      classes: 'cta-live-pill',
                      [
                        div(classes: 'cta-live-dot', []),
                        span(
                          classes: 'cta-live-text',
                          [Component.text('Solution Architects Online')],
                        ),
                      ],
                    ),

                    h3(
                      classes: 'cta-title',
                      [Component.text('Ready to build your next breakthrough platform?')],
                    ),

                    p(
                      classes: 'cta-subtitle',
                      [
                        Component.text(
                          'Partner with our engineering team to design, build, and deploy mission-critical solutions.',
                        ),
                      ],
                    ),
                  ],
                ),

                div(
                  classes: 'cta-right-group',
                  [

                    div(
                      classes: 'cta-avatar-stack',
                      [
                        img(

                          src: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=120&h=120&q=80',
                          classes: 'cta-avatar-item',
                          attributes: {'alt': 'Lead Architect'},
                        ),
                        img(
                          src: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=120&h=120&q=80',
                          classes: 'cta-avatar-item',
                          attributes: {'alt': 'Cloud Specialist'},
                        ),
                        img(
                          src: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=120&h=120&q=80',
                          classes: 'cta-avatar-item',
                          attributes: {'alt': 'Technical Lead'},
                        ),
                      ],
                    ),

                    a(
                      href: '/contact',
                      classes: 'cta-action-btn',
                      [
                        Component.text('Book Discovery Call'),
                        span(
                          classes: 'material-icons-outlined cta-btn-icon',
                          [Component.text('arrow_outward')],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}



