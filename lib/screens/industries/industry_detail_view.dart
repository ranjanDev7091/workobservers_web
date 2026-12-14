// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class IndustryDetailView extends StatelessComponent {
//   final String industryId;
//
//   const IndustryDetailView({super.key, required this.industryId});
//
//   @override
//   Component build(BuildContext context) {
//     final formattedTitle = industryId.isEmpty
//         ? "Industry"
//         : industryId.substring(0, 1).toUpperCase() + industryId.substring(1).toLowerCase();
//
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
//                       span(attributes: {'style': 'color: #BDBDBD; font-size: 14px;'}, [text("Industries")]),
//                       div(attributes: {'style': 'height: 20px;'}, []),
//                       h1(
//                           attributes: {'style': 'font-size: 46px; margin-bottom: 20px; font-weight: 400;'},
//                           [text('$formattedTitle\nSoftware Development')]
//                       ),
//                       p(
//                           attributes: {'style': 'font-size: 18px; color: #E0E0E0; line-height: 1.6;'},
//                           [text("Empower your $formattedTitle business with our cutting-edge software solutions tailored to overcome industry-specific challenges and drive sustainable growth.")]
//                       )
//                     ]
//                 ),
//                 div(
//                     attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'},
//                     [
//                       div(attributes: {'style': 'width: 60px; height: 60px; border: 2px solid white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px;'}, [text("100")]),
//                       div(attributes: {'style': 'width: 60px; height: 60px; border: 2px solid white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px;'}, [text("ISO")]),
//                     ]
//                 )
//               ]
//           ),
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
//                       _sidebarLink("Overview", isActive: true),
//                       _sidebarLink("Our Expertise"),
//                       _sidebarLink("Key Benefits"),
//                       _sidebarLink("Success Stories"),
//                       _sidebarLink("Technologies"),
//                       _sidebarLink("Why Choose Us"),
//                       div(attributes: {'style': 'margin-top: 30px;'}, [
//                         div(attributes: {'style': 'width: 150px; height: 150px; background-color: #EEEEEE; border-radius: 8px; display: flex; align-items: center; justify-content: center; color: #999999; font-weight: bold; text-align: center;'}, [text("Get in\ntouch")])
//                       ])
//                     ]
//                 ),
//
//                 // RIGHT SCROLLING CONTENT
//                 div(
//                     attributes: {
//                       'style': 'flex: 1; display: flex; flex-direction: column; gap: 60px;'
//                     },
//                     [
//                       div([
//                         h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400;'}, [text("Transforming the $formattedTitle Landscape")]),
//                         p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
//                           text("We provide comprehensive software engineering services designed specifically for the $formattedTitle sector. Our team leverages advanced technologies to streamline operations, enhance user experiences, and ensure regulatory compliance, helping you stay ahead in a highly competitive market.")
//                         ])
//                       ]),
//
//                       div([
//                         span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("Key Benefits")]),
//                         h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 30px; font-weight: 400; margin-top: 10px;'}, [text("Why invest in custom $formattedTitle solutions?")]),
//                         div(
//                             attributes: {
//                               'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 20px;'
//                             },
//                             [
//                               _benefitCard("Optimize operational efficiency and reduce costs"),
//                               _benefitCard("Enhance data security and ensure industry compliance"),
//                               _benefitCard("Deliver exceptional customer experiences"),
//                               _benefitCard("Enable data-driven decision making"),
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

class IndustryDetailView extends StatelessComponent {
  final String industryId;

  const IndustryDetailView({super.key, required this.industryId});

  @override
  Component build(BuildContext context) {
    final formattedTitle = industryId.isEmpty
        ? "Industry"
        : industryId.substring(0, 1).toUpperCase() + industryId.substring(1).toLowerCase();

    return div(
        attributes: {
          'style': 'min-height: 100%; width: 100%; background-color: #ffffff; display: block; font-family: sans-serif; position: relative;'
        },
        [
          div(
              classes: 'industry-detail-hero',
              attributes: {
                'style': 'padding: 80px 10%; background-color: #12141A; color: white; display: flex; justify-content: space-between;'
              },
              [
                div(
                    classes: 'industry-detail-hero-left',
                    attributes: {'style': 'max-width: 60%;'},
                    [
                      span(attributes: {'style': 'color: #BDBDBD; font-size: 14px;'}, [text("Industries")]),
                      div(attributes: {'style': 'height: 20px;'}, []),
                      h1(
                          attributes: {'style': 'font-size: 46px; margin-bottom: 20px; font-weight: 400;'},
                          [text('$formattedTitle\nSoftware Development')]
                      ),
                      p(
                          attributes: {'style': 'font-size: 18px; color: #E0E0E0; line-height: 1.6;'},
                          [text("Empower your $formattedTitle business with our cutting-edge software solutions tailored to overcome industry-specific challenges and drive sustainable growth.")]
                      )
                    ]
                ),
                div(
                    classes: 'industry-detail-hero-right',
                    attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'},
                    [
                      div(attributes: {'style': 'width: 60px; height: 60px; border: 2px solid white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px;'}, [text("100")]),
                      div(attributes: {'style': 'width: 60px; height: 60px; border: 2px solid white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 16px;'}, [text("ISO")]),
                    ]
                )
              ]
          ),

          div(
              classes: 'industry-detail-body-wrapper',
              attributes: {
                'style': 'display: flex; padding: 60px 10%; gap: 60px; background-color: white;'
              },
              [
                div(
                    classes: 'industry-detail-sidebar',
                    attributes: {
                      'style': 'width: 200px; position: sticky; top: 100px; height: fit-content; display: flex; flex-direction: column; gap: 12px;'
                    },
                    [
                      _sidebarLink("Overview", isActive: true),
                      _sidebarLink("Our Expertise"),
                      _sidebarLink("Key Benefits"),
                      _sidebarLink("Success Stories"),
                      _sidebarLink("Technologies"),
                      _sidebarLink("Why Choose Us"),
                      div(attributes: {'style': 'margin-top: 30px;'}, [
                        div(attributes: {'style': 'width: 150px; height: 150px; background-color: #EEEEEE; border-radius: 8px; display: flex; align-items: center; justify-content: center; color: #999999; font-weight: bold; text-align: center;'}, [text("Get in\ntouch")])
                      ])
                    ]
                ),

                div(
                    attributes: {
                      'style': 'flex: 1; display: flex; flex-direction: column; gap: 60px;'
                    },
                    [
                      div([
                        h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 20px; font-weight: 400;'}, [text("Transforming the $formattedTitle Landscape")]),
                        p(attributes: {'style': 'font-size: 16px; color: #616161; line-height: 1.6;'}, [
                          text("We provide comprehensive software engineering services designed specifically for the $formattedTitle sector. Our team leverages advanced technologies to streamline operations, enhance user experiences, and ensure regulatory compliance, helping you stay ahead in a highly competitive market.")
                        ])
                      ]),

                      div([
                        span(attributes: {'style': 'color: #757575; font-size: 14px;'}, [text("Key Benefits")]),
                        h2(attributes: {'style': 'font-size: 32px; color: #1B1D24; margin-bottom: 30px; font-weight: 400; margin-top: 10px;'}, [text("Why invest in custom $formattedTitle solutions?")]),
                        div(
                            classes: 'industry-detail-benefits-grid',
                            attributes: {
                              'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 20px;'
                            },
                            [
                              _benefitCard("Optimize operational efficiency and reduce costs"),
                              _benefitCard("Enhance data security and ensure industry compliance"),
                              _benefitCard("Deliver exceptional customer experiences"),
                              _benefitCard("Enable data-driven decision making"),
                            ]
                        )
                      ]
                      )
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