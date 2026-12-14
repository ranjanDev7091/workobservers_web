
//
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class OurClientsView extends StatelessComponent {
//   const OurClientsView({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//         attributes: {
//           'style': 'min-height: 100%; width: 100%; background-color: #ffffff; display: block; font-family: sans-serif; position: relative;'
//         },
//         [
//           // Top Header Section
//           div(
//               classes: 'clients-header-section',
//               attributes: {
//                 'style': 'padding: 80px 10% 40px 10%; background-color: #F8F9FA; display: flex; flex-direction: column; align-items: flex-start;'
//               },
//               [
//                 h1(
//                     attributes: {'style': 'font-size: 56px; margin-bottom: 20px; font-weight: 300; color: #1B1D24;'},
//                     [text('Our Clients')]
//                 ),
//                 p(
//                     attributes: {'style': 'font-size: 18px; color: #757575; line-height: 1.6; max-width: 600px;'},
//                     [text("We are proud of contributing to the success of the world's leading brands.")]
//                 ),
//
//                 div(
//                     classes: 'clients-filters-row',
//                     attributes: {'style': 'display: flex; gap: 40px; margin-top: 40px; width: 100%; border-top: 1px solid #EAEAEA; padding-top: 20px;'},
//                     [
//                       _buildFilterDropdown("Industries"),
//                       _buildFilterDropdown("Services"),
//                     ]
//                 )
//               ]
//           ),
//
//           // Clients Grid Wrapper
//           div(
//               classes: 'clients-grid-container',
//               attributes: {
//                 'style': 'padding: 0 10% 80px 10%; background-color: white;'
//               },
//               [
//                 div(
//                     classes: 'clients-grid',
//                     attributes: {
//                       'style': 'display: grid; grid-template-columns: repeat(4, 1fr); border-top: 1px solid #EAEAEA; border-left: 1px solid #EAEAEA;'
//                     },
//                     [
//                       ClientGridItem(industry: 'Fintech', logoName: 'BNY MELLON', logoColor: '424242', title: 'Building an Enterprise Suite for the Financial Services Industry'),
//                       ClientGridItem(industry: 'Logistics', logoName: 'dpd', logoColor: 'D32F2F', title: 'Re-engineering the entire IT infrastructure in the cloud'),
//                       ClientGridItem(industry: 'Oil & gas', logoName: 'natran', logoColor: 'F57C00', title: 'How European Gas Market Data Went Digital for the First Time'),
//                       ClientGridItem(industry: 'IT and software', logoName: 'eset', logoColor: '0277BD', title: 'ESET Benefits from Hiring a Flexible QA Team and Assessing IT Security Risks'),
//                       ClientGridItem(industry: 'Healthcare & pharma', logoName: 'acino', logoColor: 'C2185B', title: 'Streamlining operations and digital compliance in Pharma'),
//                       ClientGridItem(industry: 'Logistics', logoName: 'aramex', logoColor: 'D32F2F', title: 'Optimising a Logistics Enterprise’s Digital Ecosystem'),
//                       ClientGridItem(industry: 'Media & entertainment', logoName: 'TAIT', logoColor: '000000', title: 'Building TAIT Navigator, the World’s Leading Entertainment Automation Platform'),
//                       ClientGridItem(industry: 'Retail', logoName: 'IMERYS', logoColor: '009688', title: 'Commodity trading platform modernisation and workflow automation'),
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
// class ClientGridItem extends StatefulComponent {
//   final String industry;
//   final String logoName;
//   final String logoColor;
//   final String title;
//
//   const ClientGridItem({super.key, required this.industry, required this.logoName, required this.logoColor, required this.title});
//
//   @override
//   State<ClientGridItem> createState() => _ClientGridItemState();
// }
//
// class _ClientGridItemState extends State<ClientGridItem> {
//   bool isHovered = false;
//
//   @override
//   Component build(BuildContext context) {
//     String logoUrl = 'https://placehold.co/120x40/transparent/${component.logoColor}?text=${component.logoName}&font=Montserrat';
//
//     return div(
//         events: {
//           'mouseenter': (e) => setState(() => isHovered = true),
//           'mouseleave': (e) => setState(() => isHovered = false),
//         },
//         attributes: {
//           'style': 'height: 220px; border-right: 1px solid #EAEAEA; border-bottom: 1px solid #EAEAEA; padding: 25px; display: flex; flex-direction: column; cursor: pointer; transition: background-color 0.3s ease; background-color: ${isHovered ? "#1A1C23" : "transparent"}; position: relative; overflow: hidden;'
//         },
//         [
//           div(
//               attributes: {'style': 'display: flex; align-items: center; gap: 8px;'},
//               [
//                 span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 14px; color: ${isHovered ? "#FFFFFF" : "#9E9E9E"};'}, [text('radio_button_unchecked')]),
//                 span(attributes: {'style': 'font-size: 13px; color: ${isHovered ? "#FFFFFF" : "#616161"};'}, [text(component.industry)])
//               ]
//           ),
//
//           div(
//               attributes: {'style': 'flex-grow: 1; display: flex; align-items: center; justify-content: flex-start; margin-top: 20px;'},
//               [
//                 if (!isHovered)
//                   img(src: logoUrl, attributes: {'style': 'max-width: 80%; max-height: 50px; object-fit: contain; opacity: 0.9;'})
//                 else
//                   p(attributes: {'style': 'font-size: 15px; color: white; line-height: 1.5; margin: 0; font-weight: 400;'}, [text(component.title)])
//               ]
//           ),
//
//           if (isHovered)
//             div(
//                 attributes: {'style': 'display: flex; align-items: center; gap: 5px; margin-top: 15px;'},
//                 [
//                   span(attributes: {'style': 'font-size: 13px; font-weight: bold; color: white;'}, [text("View case study")]),
//                   span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 15px; color: white; margin-left: 2px;'}, [text('arrow_outward')])
//                 ]
//             )
//         ]
//     );
//   }
// }


import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../footer_section.dart';


class OurClientsView extends StatelessComponent {
  const OurClientsView({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      attributes: {
        'style':
        'min-height: 100%; width: 100%; background-color: #FFFFFF; display: block; font-family: sans-serif; position: relative;'
      },
      [
        div(
          classes: 'clients-header-section',
          attributes: {
            'style':
            'padding: 80px 10% 40px 10%; background-color: #F8F9FA; display: flex; flex-direction: column; align-items: flex-start;'
          },
          [
            h1(
              attributes: {
                'style':
                'font-size: 52px; margin-bottom: 16px; font-weight: 700; color: #044B75; line-height: 1.2;'
              },
              [text('Our Clients & Impact')],
            ),
            p(
              attributes: {
                'style':
                'font-size: 17px; color: #5A6578; line-height: 1.6; max-width: 650px; margin: 0;'
              },
              [
                text(
                  "Empowering industry leaders and high-growth platforms with custom enterprise software, scalable cloud architecture, and mission-critical digital solutions.",
                ),
              ],
            ),

            div(
              classes: 'clients-filters-row',
              attributes: {
                'style':
                'display: flex; gap: 40px; margin-top: 40px; width: 100%; border-top: 1px solid #EAEAEA; padding-top: 20px;'
              },
              [
                _buildFilterDropdown("Industries"),
                _buildFilterDropdown("Services"),
              ],
            ),
          ],
        ),


        div(
          classes: 'clients-grid-container',
          attributes: {
            'style': 'padding: 0 10% 80px 10%; background-color: #FFFFFF;'
          },
          [
            div(
              classes: 'clients-grid',
              attributes: {
                'style':
                'display: grid; grid-template-columns: repeat(4, 1fr); border-top: 1px solid #EAEAEA; border-left: 1px solid #EAEAEA;'
              },
              [
                const ClientGridItem(
                  industry: 'Education & Career',
                  logoName: 'Student Advisor',
                  logoColor: 'D32F2F',
                  // imageSrc: 'images/student_advisor.png',
                  title: 'Comprehensive digital advisory, career mapping & student guidance platform',
                  caseStudyUrl: '/case-studies/student-advisor',
                ),
                const ClientGridItem(
                  industry: 'Consumer Electronics',
                  logoName: 'SAMSUNG',
                  logoColor: '000000',
                  // imageSrc: 'images/samsung.png',
                  title: 'Enterprise mobility solutions, automated QA pipelines & deployment compliance',
                  caseStudyUrl: '/case-studies/samsung',
                ),


                const ClientGridItem(
                  industry: 'Publication & Print',
                  logoName: 'Deepu Prakashan',
                  logoColor: '0288D1',
                  // imageSrc: 'images/deepu_prakashan.png',
                  title: 'Editorial workflow digitisation, print catalog CMS & secure book distribution',
                  caseStudyUrl: '/case-studies/deepu-prakashan',
                ),

                const ClientGridItem(
                  industry: 'Manufacturing & Retail',
                  logoName: 'RELAXO',
                  logoColor: '0D47A1',
                  // imageSrc: 'images/relaxo.png',
                  title: 'Supply chain visibility, multi-tier dealer networks & stock tracking portal',
                  caseStudyUrl: '/case-studies/relaxo',
                ),

                const ClientGridItem(
                  industry: 'Digital Learning',
                  logoName: 'GyanTantra',
                  logoColor: 'E65100',
                  // imageSrc: 'images/gyantantra.png',
                  title: 'Smart classroom suite, offline video playback & student analytics tracking',
                  caseStudyUrl: '/case-studies/gyantantra',
                ),

                const ClientGridItem(
                  industry: 'Media & Literature',
                  logoName: 'Golden Emblem',
                  logoColor: 'C59B27',
                  // imageSrc: 'images/golden_emblem.png',
                  title: 'Digital archives preservation, rights management & high-value media portals',
                  caseStudyUrl: '/case-studies/literature',
                ),


                const ClientGridItem(
                  industry: 'Automotive & Mobility',
                  logoName: 'Maruti Suzuki',
                  logoColor: '002B49',
                  // imageSrc: 'images/maruti_suzuki.png',
                  title: 'Dealership service automation, customer experience portal & logistics tracking',
                  caseStudyUrl: '/case-studies/maruti-suzuki',
                ),

                const ClientGridItem(
                  industry: 'Media & Broadcasting',
                  logoName: 'Doordarshi News',
                  logoColor: 'B71C1C',
                  // imageSrc: 'images/doordarshi_news.png',
                  title: 'High-throughput regional news distribution, live video streaming & digital CMS',
                  caseStudyUrl: '/case-studies/doordarshi-news',
                ),
                const ClientGridItem(
                  industry: 'Education & EdTech',
                  logoName: 'GyanTantra',
                  logoColor: '044B75',
                  title:
                  'Smart classroom LMS, offline content playback & student analytics ecosystem',
                  caseStudyUrl: '/case-studies/gyantantra',
                ),

                const ClientGridItem(
                  industry: 'Enterprise HR',
                  logoName: 'Work Observers',
                  logoColor: '209A47',
                  title:
                  'Centralised biometric attendance, payroll automation & multi-center reporting portal',
                  caseStudyUrl: '/products/work-observers',
                ),

                const ClientGridItem(
                  industry: 'Assessment & CBT',
                  logoName: 'Rank Crackers',
                  logoColor: '0288D1',
                  title:
                  'High-concurrency CBT examination portal with real-time proctoring and result engines',
                  caseStudyUrl: '/products/rank-crackers',
                ),

                const ClientGridItem(
                  industry: 'Media & Publication',
                  logoName: 'Rachit Chetna',
                  logoColor: 'E65100',
                  title:
                  'Digital editorial workflow, DRM protection & multi-format content distribution',
                  caseStudyUrl: '/products/rachit-chetna',
                ),

                const ClientGridItem(
                  industry: 'BFSI & Fintech',
                  logoName: 'Apex Capital',
                  logoColor: '1565C0',
                  title:
                  'Modernising core banking settlement microservices and auditor-aligned data vaults',
                  caseStudyUrl: '/industries/bfsi',
                ),

                const ClientGridItem(
                  industry: 'NBFC',
                  logoName: 'QuickCredit',
                  logoColor: '00897B',
                  title:
                  'Automated instant loan underwriting pipeline, CIBIL sync & RBI compliance engine',
                  caseStudyUrl: '/industries/nbfc',
                ),

                // Item 7: Healthcare & Telemedicine
                const ClientGridItem(
                  industry: 'Healthcare',
                  logoName: 'MediSync',
                  logoColor: 'C2185B',
                  title:
                  'HIPAA-grade electronic health records (EHR) & doctor consultation workflow',
                  caseStudyUrl: '/industries/healthcare',
                ),

                const ClientGridItem(
                  industry: 'Logistics',
                  logoName: 'SwiftRoute',
                  logoColor: 'D32F2F',
                  title:
                  'End-to-end fleet dispatching, IoT geo-fencing & real-time delivery milestone tracking',
                  caseStudyUrl: '/case-studies/logistics',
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
              attributes: {'style': 'font-size: 15px; font-weight: 600; color: #1B1D24;'},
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
class ClientGridItem extends StatefulComponent {
  final String industry;
  final String logoName;
  final String logoColor;
  final String title;
  final String caseStudyUrl;

  const ClientGridItem({
    super.key,
    required this.industry,
    required this.logoName,
    required this.logoColor,
    required this.title,
    required this.caseStudyUrl,
  });

  @override
  State<ClientGridItem> createState() => _ClientGridItemState();
}

class _ClientGridItemState extends State<ClientGridItem> {
  bool isHovered = false;

  @override
  Component build(BuildContext context) {
    String logoUrl =
        'https://placehold.co/150x45/transparent/${component.logoColor}?text=${Uri.encodeComponent(component.logoName)}&font=Montserrat';

    return a(
      href: component.caseStudyUrl,
      events: {
        'mouseenter': (e) => setState(() => isHovered = true),
        'mouseleave': (e) => setState(() => isHovered = false),
      },
      attributes: {
        'style':
        'height: 230px; border-right: 1px solid #EAEAEA; border-bottom: 1px solid #EAEAEA; padding: 26px; display: flex; flex-direction: column; text-decoration: none; cursor: pointer; transition: all 0.3s cubic-bezier(0.165, 0.84, 0.44, 1); background-color: ${isHovered ? "#044B75" : "transparent"}; position: relative; overflow: hidden; box-sizing: border-box;'
      },
      [
        div(
          attributes: {'style': 'display: flex; align-items: center; gap: 8px;'},
          [
            span(
              classes: 'material-icons-outlined',
              attributes: {
                'style':
                'font-size: 14px; color: ${isHovered ? "#48BB78" : "#9E9E9E"};'
              },
              [text('radio_button_checked')],
            ),
            span(
              attributes: {
                'style':
                'font-size: 12px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; color: ${isHovered ? "#E2E8F0" : "#616161"};'
              },
              [text(component.industry)],
            ),
          ],
        ),

        div(
          attributes: {
            'style':
            'flex-grow: 1; display: flex; align-items: center; justify-content: flex-start; margin-top: 14px;'
          },
          [
            if (!isHovered)
              img(
                src: logoUrl,
                attributes: {
                  'style':
                  'max-width: 85%; max-height: 48px; object-fit: contain; opacity: 0.95;'
                },
              )
            else
              p(
                attributes: {
                  'style':
                  'font-size: 14px; color: #FFFFFF; line-height: 1.55; margin: 0; font-weight: 400;'
                },
                [text(component.title)],
              ),
          ],
        ),

        // Bottom Action Indicator on Hover
        if (isHovered)
          div(
            attributes: {
              'style':
              'display: flex; align-items: center; gap: 6px; margin-top: 12px;'
            },
            [
              span(
                attributes: {
                  'style': 'font-size: 12.5px; font-weight: 700; color: #48BB78;'
                },
                [text("Explore case study")],
              ),
              span(
                classes: 'material-icons-outlined',
                attributes: {
                  'style': 'font-size: 15px; color: #48BB78; margin-top: 1px;'
                },
                [text('arrow_outward')],
              ),
            ],
          ),
      ],
    );
  }
}