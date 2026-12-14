// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class ServiceDetailView extends StatelessComponent {
//   final String serviceId;
//
//   const ServiceDetailView({super.key, required this.serviceId});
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
//                 'style': 'padding: 80px 10%; background-color: #12141A; color: white; display: flex; justify-content: space-between;'
//               },
//               [
//                 div(
//                     attributes: {'style': 'max-width: 60%'},
//                     [
//                       span(attributes: {'style': 'color: #BDBDBD; font-size: 14px;'}, [text("Engineering")]),
//                       div(attributes: {'style': 'height: 20px;'}, []),
//                       h1(
//                           attributes: {'style': 'font-size: 46px; margin-bottom: 20px; font-weight: 400;'},
//                           [text('Custom Application\nDevelopment Services')]
//                       ),
//                       p(
//                           attributes: {'style': 'font-size: 18px; color: #E0E0E0; line-height: 1.6;'},
//                           [text("We'll help you bring your most complex software vision to life with our leading full-cycle custom application development service. So you can focus on delivering an incredible user experience that sets you apart from the competition.")]
//                       )
//                     ]
//                 ),
//                 div(
//                     attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'},
//                     [
//                       img(src: 'https://placehold.co/60x60/transparent/white?text=100', attributes: {'style': 'height: 60px;'}),
//                       img(src: 'https://placehold.co/60x60/transparent/white?text=ISO', attributes: {'style': 'height: 60px;'}),
//                     ]
//                 )
//               ]
//           ),
//
//
//           div(
//               attributes: {
//                 'style': 'display: flex; padding: 60px 10%; gap: 60px; background-color: white;'
//               },
//               [
//                 div(
//                     attributes: {
//                       'style': 'width: 200px; position: sticky; top: 100px; height: fit-content; display: flex; flex-direction: column; gap: 12px;'
//                     },
//                     [
//                       _sidebarLink("What we do", isActive: true),
//                       _sidebarLink("Service benefits"),
//                       _sidebarLink("Project visibility"),
//                       _sidebarLink("Outcome-oriented cooperation"),
//                       _sidebarLink("AI in SDLC"),
//                       _sidebarLink("How we work"),
//                       _sidebarLink("Industries"),
//                       _sidebarLink("Technologies"),
//                       _sidebarLink("Why ReoSpark"),
//                       div(attributes: {'style': 'margin-top: 30px;'}, [
//                         img(src: 'https://placehold.co/150x150/EEEEEE/999999?text=Get+in+touch', attributes: {'style': 'border-radius: 8px;'}),
//                       ])
//                     ]
//                 ),
//
//                 div(
//                     attributes: {
//                       'style': 'flex: 1; display: flex; flex-direction: column; gap: 60px;'
//                     },
//                     [
//                       div([
//                         h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400;'}, [text("Accelerating your vision and roadmap to MVP in under 6 months")]),
//                         p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
//                           text("At ReoSpark, we specialize in full-cycle custom software development, taking concepts from idea to production release within 3-6 months and evolving them further. Our product management and architecture expertise ensure scalable, reliable solutions that drive business impact. Having developed successful proprietary digital solutions, we bring proven knowledge to every client project.")
//                         ])
//                       ]),
//
//                       div([
//                         span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("What we do")]),
//                         h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400; margin-top: 10px;'}, [text("End-to-end application development services")]),
//                         p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
//                           text("We deliver a range of custom software products and enterprise solutions for desktop, web and mobile. With a team of more than 2000 software engineering experts, we have you covered - from idea validation to product and service design, custom app development, testing, governance and support.")
//                         ])
//                       ]),
//
//                       div([
//                         span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("Service benefits")]),
//                         h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 30px; font-weight: 400; margin-top: 10px;'}, [text("What you can achieve with ReoSpark' custom application development services")]),
//                         div(
//                             attributes: {
//                               'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 20px;'
//                             },
//                             [
//                               _benefitCard("Track product performance with data-driven insights"),
//                               _benefitCard("Benefit from our commitment, ownership, and product mindset"),
//                               _benefitCard("Minimize time to launch with AI"),
//                               _benefitCard("Mitigate risks across product, delivery, and partnership"),
//                               _benefitCard("Access enterprise-scale expertise and certified specialists"),
//                             ]
//                         )
//                       ])
//                     ]
//                 )
//               ]
//           )
//         ]
//     );
//   }
//
//   Component _sidebarLink(String textVal, {bool isActive = false}) {
//     return span(
//         attributes: {
//           'style': 'font-size: 14px; cursor: pointer; color: ${isActive ? "#1B1D24" : "#757575"}; font-weight: ${isActive ? "bold" : "normal"};'
//         },
//         [text(textVal)]
//     );
//   }
//
//   Component _benefitCard(String title) {
//     return div(
//         attributes: {
//           'style': 'padding: 30px; border: 1px solid #EAEAEA; border-radius: 8px; display: flex; flex-direction: column; justify-content: space-between; min-height: 120px; background-color: #FAFAFA;'
//         },
//         [
//           p(attributes: {'style': 'font-size: 16px; font-weight: 500; color: #1B1D24; margin: 0;'}, [text(title)]),
//           div(
//               attributes: {'style': 'margin-top: 20px; display: flex; align-items: center; justify-content: flex-start;'},
//               [
//                 span(attributes: {'style': 'width: 30px; height: 30px; border-radius: 50%; border: 1px solid #CCCCCC; display: flex; align-items: center; justify-content: center; font-size: 18px; color: #757575; cursor: pointer;'}, [text("+")])
//               ]
//           )
//         ]
//     );
//   }
// }

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../footer_section.dart';

class ServiceDetailView extends StatelessComponent {
  final String serviceId;

  const ServiceDetailView({super.key, required this.serviceId});

  @override
  Component build(BuildContext context) {
    return div(
        attributes: {
          'style': 'min-height: 100%; width: 100%; background-color: #ffffff; display: block; font-family: sans-serif; position: relative;'
        },
        [
          // Hero Banner
          div(
              classes: 'service-detail-hero',
              attributes: {
                'style': 'padding: 80px 10%; background-color: #12141A; color: white; display: flex; justify-content: space-between;'
              },
              [
                div(
                    classes: 'service-detail-hero-left',
                    attributes: {'style': 'max-width: 60%;'},
                    [
                      span(attributes: {'style': 'color: #BDBDBD; font-size: 14px;'}, [text("Engineering")]),
                      div(attributes: {'style': 'height: 20px;'}, []),
                      h1(
                          attributes: {'style': 'font-size: 46px; margin-bottom: 20px; font-weight: 400;'},
                          [text('Custom Application\nDevelopment Services')]
                      ),
                      p(
                          attributes: {'style': 'font-size: 18px; color: #E0E0E0; line-height: 1.6;'},
                          [text("We'll help you bring your most complex software vision to life with our leading full-cycle custom application development service. So you can focus on delivering an incredible user experience that sets you apart from the competition.")]
                      )
                    ]
                ),
                div(
                    classes: 'service-detail-hero-right',
                    attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'},
                    [
                      img(src: 'https://placehold.co/60x60/transparent/white?text=100', attributes: {'style': 'height: 60px;'}),
                      img(src: 'https://placehold.co/60x60/transparent/white?text=ISO', attributes: {'style': 'height: 60px;'}),
                    ]
                )
              ]
          ),

          div(
              classes: 'service-detail-body-wrapper',
              attributes: {
                'style': 'display: flex; padding: 60px 10%; gap: 60px; background-color: white;'
              },
              [
                div(
                    classes: 'service-detail-sidebar',
                    attributes: {
                      'style': 'width: 200px; position: sticky; top: 100px; height: fit-content; display: flex; flex-direction: column; gap: 12px;'
                    },
                    [
                      _sidebarLink("What we do", isActive: true),
                      _sidebarLink("Service benefits"),
                      _sidebarLink("Project visibility"),
                      _sidebarLink("Outcome-oriented cooperation"),
                      _sidebarLink("AI in SDLC"),
                      _sidebarLink("How we work"),
                      _sidebarLink("Industries"),
                      _sidebarLink("Technologies"),
                      _sidebarLink("Why ReoSpark"),
                      div(attributes: {'style': 'margin-top: 30px;'}, [
                        img(src: 'https://placehold.co/150x150/EEEEEE/999999?text=Get+in+touch', attributes: {'style': 'border-radius: 8px;'}),
                      ]),
                    ]
                ),

                div(
                    attributes: {
                      'style': 'flex: 1; display: flex; flex-direction: column; gap: 60px;'
                    },
                    [
                      div([
                        h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400;'}, [text("Accelerating your vision and roadmap to MVP in under 6 months")]),
                        p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
                          text("At ReoSpark, we specialize in full-cycle custom software development, taking concepts from idea to production release within 3-6 months and evolving them further. Our product management and architecture expertise ensure scalable, reliable solutions that drive business impact. Having developed successful proprietary digital solutions, we bring proven knowledge to every client project.")
                        ])
                      ]),

                      div([
                        span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("What we do")]),
                        h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400; margin-top: 10px;'}, [text("End-to-end application development services")]),
                        p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
                          text("We deliver a range of custom software products and enterprise solutions for desktop, web and mobile. With a team of more than 2000 software engineering experts, we have you covered - from idea validation to product and service design, custom app development, testing, governance and support.")
                        ])
                      ]),

                      div([
                        span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("Service benefits")]),
                        h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 30px; font-weight: 400; margin-top: 10px;'}, [text("What you can achieve with ReoSpark' custom application development services")]),
                        div(
                            classes: 'service-detail-benefits-grid',
                            attributes: {
                              'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 20px;'
                            },
                            [
                              _benefitCard("Track product performance with data-driven insights"),
                              _benefitCard("Benefit from our commitment, ownership, and product mindset"),
                              _benefitCard("Minimize time to launch with AI"),
                              _benefitCard("Mitigate risks across product, delivery, and partnership"),
                              _benefitCard("Access enterprise-scale expertise and certified specialists"),
                            ]
                        )
                      ])
                    ]
                )
              ]
          ),
          const FooterSection(),
        ]
    );
  }

  Component _sidebarLink(String textVal, {bool isActive = false}) {
    return span(
        attributes: {
          'style': 'font-size: 14px; cursor: pointer; color: ${isActive ? "#1B1D24" : "#757575"}; font-weight: ${isActive ? "bold" : "normal"};'
        },
        [text(textVal)]
    );
  }

  Component _benefitCard(String title) {
    return div(
        attributes: {
          'style': 'padding: 30px; border: 1px solid #EAEAEA; border-radius: 8px; display: flex; flex-direction: column; justify-content: space-between; min-height: 120px; background-color: #FAFAFA;'
        },
        [
          p(attributes: {'style': 'font-size: 16px; font-weight: 500; color: #1B1D24; margin: 0;'}, [text(title)]),
          div(
              attributes: {'style': 'margin-top: 20px; display: flex; align-items: center; justify-content: flex-start;'},
              [
                span(attributes: {'style': 'width: 30px; height: 30px; border-radius: 50%; border: 1px solid #CCCCCC; display: flex; align-items: center; justify-content: center; font-size: 18px; color: #757575; cursor: pointer;'}, [text("+")])
              ]
          )
        ]
    );
  }

}