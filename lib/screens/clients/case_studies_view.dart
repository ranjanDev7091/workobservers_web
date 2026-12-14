// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class CaseStudiesView extends StatelessComponent {
//   const CaseStudiesView({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//         attributes: {
//           'style': 'min-height: 100%; width: 100%; background-color: #ffffff; display: block; font-family: sans-serif; position: relative;'
//         },
//         [
//           div(
//               attributes: {
//                 'style': 'padding: 80px 10% 40px 10%; background-color: #F8F9FA; display: flex; flex-direction: column; align-items: flex-start;'
//               },
//               [
//                 h1(
//                     attributes: {'style': 'font-size: 56px; margin-bottom: 20px; font-weight: 300; color: #1B1D24;'},
//                     [text('Case Studies')]
//                 ),
//                 p(
//                     attributes: {'style': 'font-size: 18px; color: #757575; line-height: 1.6; max-width: 600px;'},
//                     [text("See how ReoSpark has helped its clients achieve their vision of digital innovation.")]
//                 ),
//                 div(
//                     attributes: {'style': 'display: grid; grid-template-columns: repeat(3, 1fr); gap: 40px; margin-top: 40px; width: 100%; border-top: 1px solid #EAEAEA; padding-top: 20px;'},
//                     [
//                       _buildFilterDropdown("Industries"),
//                       _buildFilterDropdown("Services"),
//                       _buildFilterDropdown("Expertises"),
//                     ]
//                 )
//               ]
//           ),
//
//           div(
//               attributes: {
//                 'style': 'padding: 60px 10%; background-color: white;'
//               },
//               [
//                 div(
//                     attributes: {
//                       'style': 'display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px;'
//                     },
//                     [
//                       CaseStudyCard(logoName: 'dpd', logoColor: 'D32F2F', title: 'Re-engineering the entire IT infrastructure in the cloud', imageUrl: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=400&auto=format&fit=crop', hasVideo: true),
//                       CaseStudyCard(logoName: 'aramex', logoColor: 'D32F2F', title: 'Optimising a Logistics Enterprise’s Digital Ecosystem', imageUrl: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?q=80&w=400&auto=format&fit=crop', hasVideo: false),
//                       CaseStudyCard(logoName: 'eset', logoColor: '0277BD', title: 'ESET Benefits from Hiring a Flexible QA Team and Assessing IT Security Risks', imageUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=400&auto=format&fit=crop', hasVideo: false),
//                       CaseStudyCard(logoName: 'WELLAIR', logoColor: '00BCD4', title: 'GUI and IoT Remote-control Application for a Smart Air Disinfector', imageUrl: 'https://images.unsplash.com/photo-1581092334651-ddf26d9a09d0?q=80&w=400&auto=format&fit=crop', hasVideo: false),
//                       CaseStudyCard(logoName: 'David Lloyd', logoColor: '000000', title: 'Transforming Member Experience for Europe\'s Largest Leisure Club Chain', imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=400&auto=format&fit=crop', hasVideo: true),
//                       CaseStudyCard(logoName: 'iXM', logoColor: '4CAF50', title: 'Migration of SAP BusinessObjects Platform for a Global Enterprise', imageUrl: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?q=80&w=400&auto=format&fit=crop', hasVideo: false),
//                     ]
//                 )
//               ]
//           )
//         ]
//     );
//   }
//
//   Component _buildFilterDropdown(String label) {
//     return div(
//         attributes: {'style': 'display: flex; flex-direction: column; gap: 5px; cursor: pointer;'},
//         [
//           span(attributes: {'style': 'font-size: 12px; color: #9E9E9E;'}, [text(label)]),
//           div(
//               attributes: {'style': 'display: flex; align-items: center; gap: 10px;'},
//               [
//                 span(attributes: {'style': 'font-size: 16px; color: #1B1D24;'}, [text("All")]),
//                 span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px; color: #757575;'}, [text('expand_more')])
//               ]
//           )
//         ]
//     );
//   }
// }
//
// @client
// class CaseStudyCard extends StatefulComponent {
//   final String logoName;
//   final String logoColor;
//   final String title;
//   final String imageUrl;
//   final bool hasVideo;
//
//   const CaseStudyCard({super.key, required this.logoName, required this.logoColor, required this.title, required this.imageUrl, required this.hasVideo});
//
//   @override
//   State<CaseStudyCard> createState() => _CaseStudyCardState();
// }
//
// class _CaseStudyCardState extends State<CaseStudyCard> {
//   bool isHovered = false;
//
//   @override
//   Component build(BuildContext context) {
//     String logoUrl = 'https://placehold.co/100x30/transparent/${component.logoColor}?text=${component.logoName}&font=Montserrat';
//
//     return div(
//         events: {
//           'mouseenter': (e) => setState(() => isHovered = true),
//           'mouseleave': (e) => setState(() => isHovered = false),
//         },
//         attributes: {
//           'style': 'display: flex; flex-direction: column; border: 1px solid #EAEAEA; border-radius: 8px; overflow: hidden; cursor: pointer; transition: transform 0.3s ease, box-shadow 0.3s ease; transform: ${isHovered ? "translateY(-5px)" : "translateY(0)"}; box-shadow: ${isHovered ? "0 15px 30px rgba(0,0,0,0.08)" : "none"};'
//         },
//         [
//           // Top Image Area
//           div(
//               attributes: {
//                 'style': 'height: 220px; background-color: #F5F5F5; display: flex; align-items: center; justify-content: center; position: relative;'
//               },
//               [
//                 img(src: component.imageUrl, attributes: {'style': 'width: 100%; height: 100%; object-fit: cover;'}),
//
//                 // Video Play Button Overlay (Agar video hai)
//                 if (component.hasVideo)
//                   div(
//                       attributes: {'style': 'position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 50px; height: 50px; background-color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 10px rgba(0,0,0,0.15);'},
//                       [
//                         span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 24px; color: #1B1D24;'}, [text('play_arrow')])
//                       ]
//                   )
//               ]
//           ),
//
//           div(
//               attributes: {
//                 'style': 'padding: 30px; display: flex; flex-direction: column; flex-grow: 1; background-color: white;'
//               },
//               [
//                 img(src: logoUrl, attributes: {'style': 'height: 25px; object-fit: contain; margin-bottom: 25px; align-self: flex-start;'}),
//                 h3(attributes: {'style': 'font-size: 18px; font-weight: 500; color: #1B1D24; line-height: 1.5; margin: 0 0 30px 0;'}, [text(component.title)]),
//                 div(attributes: {'style': 'flex-grow: 1;'}, []),
//
//                 div(
//                     attributes: {'style': 'display: flex; align-items: center; gap: 5px;'},
//                     [
//                       span(attributes: {'style': 'font-size: 14px; font-weight: bold; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.3s ease;'}, [text("View case study")]),
//                       span(
//                           classes: 'material-icons-outlined',
//                           attributes: {'style': 'font-size: 16px; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: all 0.3s ease; transform: ${isHovered ? "translateX(5px)" : "translateX(0)"};'},
//                           [text('arrow_forward')]
//                       )
//                     ]
//                 )
//               ]
//           )
//         ]
//     );
//   }
// }

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../footer_section.dart';

class CaseStudiesView extends StatelessComponent {
  const CaseStudiesView({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      attributes: {
        'style':
        'min-height: 100%; width: 100%; background-color: #ffffff; display: block; font-family: sans-serif; position: relative;'
      },
      [
        div(
          classes: 'case-studies-header-section',
          attributes: {
            'style':
            'padding: 80px 10% 40px 10%; background-color: #F8F9FA; display: flex; flex-direction: column; align-items: flex-start;'
          },
          [
            h1(
              attributes: {
                'style':
                'font-size: 56px; margin-bottom: 20px; font-weight: 300; color: #1B1D24;'
              },
              [text('Case Studies')],
            ),
            p(
              attributes: {
                'style':
                'font-size: 18px; color: #757575; line-height: 1.6; max-width: 600px;'
              },
              [
                text(
                  "See how ReoSpark has helped its clients achieve their vision of digital innovation.",
                ),
              ],
            ),
            div(
              classes: 'case-studies-filters-grid',
              attributes: {
                'style':
                'display: grid; grid-template-columns: repeat(3, 1fr); gap: 40px; margin-top: 40px; width: 100%; border-top: 1px solid #EAEAEA; padding-top: 20px;'
              },
              [
                _buildFilterDropdown("Industries"),
                _buildFilterDropdown("Services"),
                _buildFilterDropdown("Expertises"),
              ],
            ),
          ],
        ),

        div(
          classes: 'case-studies-body-container',
          attributes: {
            'style': 'padding: 60px 10%; background-color: white;'
          },
          [
            div(
              classes: 'case-studies-grid',
              attributes: {
                'style':
                'display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px;'
              },
              [
                const CaseStudyCard(
                  logoName: 'dpd',
                  logoColor: 'D32F2F',
                  title:
                  'Re-engineering the entire IT infrastructure in the cloud',
                  imageUrl:
                  'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=400&auto=format&fit=crop',
                  hasVideo: true,
                ),
                const CaseStudyCard(
                  logoName: 'aramex',
                  logoColor: 'D32F2F',
                  title:
                  'Optimising a Logistics Enterprise’s Digital Ecosystem',
                  imageUrl:
                  'https://images.unsplash.com/photo-1460925895917-afdab827c52f?q=80&w=400&auto=format&fit=crop',
                  hasVideo: false,
                ),
                const CaseStudyCard(
                  logoName: 'eset',
                  logoColor: '0277BD',
                  title:
                  'ESET Benefits from Hiring a Flexible QA Team and Assessing IT Security Risks',
                  imageUrl:
                  'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=400&auto=format&fit=crop',
                  hasVideo: false,
                ),
                const CaseStudyCard(
                  logoName: 'WELLAIR',
                  logoColor: '00BCD4',
                  title:
                  'GUI and IoT Remote-control Application for a Smart Air Disinfector',
                  imageUrl:
                  'https://images.unsplash.com/photo-1581092334651-ddf26d9a09d0?q=80&w=400&auto=format&fit=crop',
                  hasVideo: false,
                ),
                const CaseStudyCard(
                  logoName: 'David Lloyd',
                  logoColor: '000000',
                  title:
                  'Transforming Member Experience for Europe\'s Largest Leisure Club Chain',
                  imageUrl:
                  'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=400&auto=format&fit=crop',
                  hasVideo: true,
                ),
                const CaseStudyCard(
                  logoName: 'iXM',
                  logoColor: '4CAF50',
                  title:
                  'Migration of SAP BusinessObjects Platform for a Global Enterprise',
                  imageUrl:
                  'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?q=80&w=400&auto=format&fit=crop',
                  hasVideo: false,
                ),
              ],
            ),
          ],
        ),

        const FooterSection(),
      ],
    );
  }

  Component _buildFilterDropdown(String label) {
    return div(
      attributes: {
        'style': 'display: flex; flex-direction: column; gap: 5px; cursor: pointer;'
      },
      [
        span(attributes: {'style': 'font-size: 12px; color: #9E9E9E;'}, [text(label)]),
        div(
          attributes: {'style': 'display: flex; align-items: center; gap: 10px;'},
          [
            span(
              attributes: {
                'style': 'font-size: 16px; color: #1B1D24;'
              },
              [text("All")],
            ),
            span(
              classes: 'material-icons-outlined',
              attributes: {'style': 'font-size: 18px; color: #757575;'},
              [text('expand_more')],
            ),
          ],
        ),
      ],
    );
  }
}

@client
class CaseStudyCard extends StatefulComponent {
  final String logoName;
  final String logoColor;
  final String title;
  final String imageUrl;
  final bool hasVideo;

  const CaseStudyCard({
    super.key,
    required this.logoName,
    required this.logoColor,
    required this.title,
    required this.imageUrl,
    required this.hasVideo,
  });

  @override
  State<CaseStudyCard> createState() => _CaseStudyCardState();
}

class _CaseStudyCardState extends State<CaseStudyCard> {
  bool isHovered = false;

  @override
  Component build(BuildContext context) {
    String logoUrl =
        'https://placehold.co/100x30/transparent/${component.logoColor}?text=${component.logoName}&font=Montserrat';

    return div(
      events: {
        'mouseenter': (e) => setState(() => isHovered = true),
        'mouseleave': (e) => setState(() => isHovered = false),
      },
      attributes: {
        'style':
        'display: flex; flex-direction: column; border: 1px solid #EAEAEA; border-radius: 8px; overflow: hidden; cursor: pointer; transition: transform 0.3s ease, box-shadow 0.3s ease; transform: ${isHovered ? "translateY(-5px)" : "translateY(0)"}; box-shadow: ${isHovered ? "0 15px 30px rgba(0,0,0,0.08)" : "none"};'
      },
      [
        div(
          attributes: {
            'style':
            'height: 220px; background-color: #F5F5F5; display: flex; align-items: center; justify-content: center; position: relative;'
          },
          [
            img(
              src: component.imageUrl,
              attributes: {'style': 'width: 100%; height: 100%; object-fit: cover;'},
            ),
            if (component.hasVideo)
              div(
                attributes: {
                  'style':
                  'position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 50px; height: 50px; background-color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 10px rgba(0,0,0,0.15);'
                },
                [
                  span(
                    classes: 'material-icons-outlined',
                    attributes: {'style': 'font-size: 24px; color: #1B1D24;'},
                    [text('play_arrow')],
                  ),
                ],
              ),
          ],
        ),

        div(
          attributes: {
            'style':
            'padding: 30px; display: flex; flex-direction: column; flex-grow: 1; background-color: white;'
          },
          [
            img(
              src: logoUrl,
              attributes: {
                'style':
                'height: 25px; object-fit: contain; margin-bottom: 25px; align-self: flex-start;'
              },
            ),
            h3(
              attributes: {
                'style':
                'font-size: 18px; font-weight: 500; color: #1B1D24; line-height: 1.5; margin: 0 0 30px 0;'
              },
              [text(component.title)],
            ),
            div(attributes: {'style': 'flex-grow: 1;'}, []),
            div(
              attributes: {'style': 'display: flex; align-items: center; gap: 5px;'},
              [
                span(
                  attributes: {
                    'style':
                    'font-size: 14px; font-weight: bold; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.3s ease;'
                  },
                  [text("View case study")],
                ),
                span(
                  classes: 'material-icons-outlined',
                  attributes: {
                    'style':
                    'font-size: 16px; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: all 0.3s ease; transform: ${isHovered ? "translateX(5px)" : "translateX(0)"};'
                  },
                  [text('arrow_forward')],
                ),
              ],
            ),
          ],
        ),

      ],
    );
  }
}