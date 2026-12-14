// import 'package:jaspr/dom.dart' hide Color, FontWeight;
// import 'package:jaspr/jaspr.dart';
//
//
// class ClientsController {
//   void Function()? onUpdate;
// }
//
//
// class ClientsMenuView extends StatefulComponent {
//   final ClientsController controller;
//
//   const ClientsMenuView({super.key, required this.controller});
//
//   @override
//   State<ClientsMenuView> createState() => _ClientsMenuViewState();
// }
//
// class _ClientsMenuViewState extends State<ClientsMenuView> {
//   bool isOurClientsHovered = false;
//   bool isCaseStudiesHovered = false;
//
//   @override
//   void initState() {
//     super.initState();
//     component.controller.onUpdate = () => setState(() {});
//   }
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//         attributes: {
//           'style': 'width: 100%; height: 450px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
//         },
//         [
//
//           div(
//               events: {
//                 'mouseenter': (e) => setState(() => isOurClientsHovered = true),
//                 'mouseleave': (e) => setState(() => isOurClientsHovered = false),
//               },
//               attributes: {
//                 'style': 'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
//               },
//               [
//                 a(
//                     href: '/our-clients',
//                     attributes: {'style': 'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'},
//                     [
//                       span(
//                           attributes: {'style': 'font-size: 20px; font-weight: 400; color: ${isOurClientsHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'},
//                           [text("Our clients")]
//                       ),
//                       span(
//                           classes: 'material-icons-outlined',
//                           attributes: {
//                             'style': 'color: #1A3BB2; font-size: 20px; margin-left: 8px; opacity: ${isOurClientsHovered ? "1" : "0"}; transform: ${isOurClientsHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
//                           },
//                           [text('arrow_forward')]
//                       )
//                     ]
//                 ),
//
//                 p(attributes: {'style': 'font-size: 14px; color: #757575; margin-top: 10px; margin-bottom: 25px; line-height: 1.5; max-width: 90%;'}, [
//                   text("We are proud of contributing to the success of the world's leading brands.")
//                 ]),
//
//                 div(
//                     attributes: {
//                       'style': 'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative;'
//                     },
//                     [
//                       div(
//                           attributes: {
//                             'style': 'height: 200%; display: flex; flex-direction: column; transition: transform 0.6s cubic-bezier(0.25, 1, 0.5, 1); transform: ${isOurClientsHovered ? "translateY(-50%)" : "translateY(0)"};'
//                           },
//                           [
//                             div(
//                                 attributes: {'style': 'height: 50%; padding: 20px 25px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center;'},
//                                 [
//                                   div(attributes: {'style': 'display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; align-items: center;'}, [
//                                     _buildLogo('dpd', 'D32F2F'),
//                                     _buildLogo('WELLAIR', '00BCD4'),
//                                     _buildLogo('BNY MELLON', '424242'),
//                                     _buildLogo('eset', '0277BD'),
//                                     _buildLogo('natran', 'F57C00'),
//                                     _buildLogo('acino', 'C2185B'),
//                                     _buildLogo('TAIT', '000000'),
//                                     _buildLogo('aramex', 'D32F2F'),
//                                     _buildLogo('IMERYS', '009688'),
//                                   ])
//                                 ]
//                             ),
//                             div(
//                                 attributes: {'style': 'height: 50%; padding: 20px 25px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center;'},
//                                 [
//                                   div(attributes: {'style': 'display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; align-items: center;'}, [
//                                     _buildLogo('Microsoft', '00A4EF'),
//                                     _buildLogo('Google', '4285F4'),
//                                     _buildLogo('Amazon', 'FF9900'),
//                                     _buildLogo('Tesla', 'CC0000'),
//                                     _buildLogo('Netflix', 'E50914'),
//                                     _buildLogo('Spotify', '1DB954'),
//                                     _buildLogo('Adobe', 'FF0000'),
//                                     _buildLogo('Oracle', 'F80000'),
//                                     _buildLogo('IBM', '0530AD'),
//                                   ])
//                                 ]
//                             )
//                           ]
//                       )
//                     ]
//                 )
//               ]
//           ),
//
//
//           div(
//               events: {
//                 'mouseenter': (e) => setState(() => isCaseStudiesHovered = true),
//                 'mouseleave': (e) => setState(() => isCaseStudiesHovered = false),
//               },
//               attributes: {
//                 'style': 'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
//               },
//               [
//                 a(
//                     href: '/case-studies',
//                     attributes: {'style': 'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'},
//                     [
//                       span(
//                           attributes: {'style': 'font-size: 20px; font-weight: 400; color: ${isCaseStudiesHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'},
//                           [text("Case studies")]
//                       ),
//                       span(
//                           classes: 'material-icons-outlined',
//                           attributes: {
//                             'style': 'color: #1A3BB2; font-size: 20px; margin-left: 8px; opacity: ${isCaseStudiesHovered ? "1" : "0"}; transform: ${isCaseStudiesHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
//                           },
//                           [text('arrow_forward')]
//                       )
//                     ]
//                 ),
//
//                 p(attributes: {'style': 'font-size: 14px; color: #757575; margin-top: 10px; margin-bottom: 25px; line-height: 1.5; max-width: 90%;'}, [
//                   text("See how ReoSpark has helped its clients achieve their vision of digital innovation.")
//                 ]),
//
//                 div(
//                     attributes: {
//                       'style': 'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative;'
//                     },
//                     [
//                       div(
//                           attributes: {
//                             'style': 'height: 200%; display: flex; flex-direction: column; transition: transform 0.6s cubic-bezier(0.25, 1, 0.5, 1); transform: ${isCaseStudiesHovered ? "translateY(-50%)" : "translateY(0)"};'
//                           },
//                           [
//                             img(
//                                 src: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?q=80&w=600&auto=format&fit=crop',
//                                 attributes: {'style': 'flex: 1; width: 100%; object-fit: cover;'}
//                             ),
//                             img(
//                                 src: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=600&auto=format&fit=crop',
//                                 attributes: {'style': 'flex: 1; width: 100%; object-fit: cover;'}
//                             )
//                           ]
//                       ),
//                       div(attributes: {'style': 'position: absolute; top: 0; left: 0; right: 0; bottom: 0; background-color: rgba(0,0,0,0.03); pointer-events: none;'}, []),
//                     ]
//                 )
//               ]
//           ),
//
//           div(
//               attributes: {
//                 'style': 'flex: 1; padding: 40px 30px; display: flex; flex-direction: column; justify-content: center; gap: 40px;'
//               },
//               [
//                 _buildStat("20+", "years of partnership with clients"),
//                 _buildStat("120+", "active client accounts"),
//                 _buildStat("1000+", "end-to-end projects"),
//               ]
//           )
//         ]
//     );
//   }
//
//   Component _buildLogo(String name, String colorHex) {
//     String logoUrl = 'https://placehold.co/120x40/ffffff/$colorHex?text=$name&font=Montserrat';
//     return div(
//         attributes: {'style': 'height: 40px; display: flex; align-items: center; justify-content: center; cursor: pointer;'},
//         [
//           img(
//               src: logoUrl,
//               attributes: {'style': 'max-height: 30px; max-width: 100%; object-fit: contain;'}
//           )
//         ]
//     );
//   }
//
//   Component _buildStat(String number, String label) {
//     return div(
//         attributes: {'style': 'display: flex; flex-direction: column; gap: 5px;'},
//         [
//           span(attributes: {'style': 'font-size: 36px; font-weight: 300; color: #1B1D24;'}, [text(number)]),
//           span(attributes: {'style': 'font-size: 13px; color: #757575; line-height: 1.4; max-width: 80%;'}, [text(label)]),
//         ]
//     );
//   }
// }


import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart';

class ClientsController {
  void Function()? onUpdate;
}

class ClientsMenuView extends StatefulComponent {
  final ClientsController controller;

  const ClientsMenuView({super.key, required this.controller});

  @override
  State<ClientsMenuView> createState() => _ClientsMenuViewState();
}

class _ClientsMenuViewState extends State<ClientsMenuView> {
  bool isOurClientsHovered = false;
  bool isCaseStudiesHovered = false;

  @override
  void initState() {
    super.initState();
    component.controller.onUpdate = () => setState(() {});
  }

  @override
  Component build(BuildContext context) {
    return div(
        attributes: {
          'style':
          'width: 100%; height: 450px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
        },
        [

          div(
              events: {
                'mouseenter': (e) => setState(() => isOurClientsHovered = true),
                'mouseleave': (e) => setState(() => isOurClientsHovered = false),
              },
              attributes: {
                'style':
                'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                a(
                    href: '/our-clients',
                    attributes: {
                      'style':
                      'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'
                    },
                    [
                      span(
                          attributes: {
                            'style':
                            'font-size: 20px; font-weight: 400; color: ${isOurClientsHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'
                          },
                          [text("Our clients")]
                      ),
                      span(
                          classes: 'material-icons-outlined',
                          attributes: {
                            'style':
                            'color: #1A3BB2; font-size: 20px; margin-left: 8px; opacity: ${isOurClientsHovered ? "1" : "0"}; transform: ${isOurClientsHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
                          },
                          [text('arrow_forward')]
                      )
                    ]
                ),

                p(
                    attributes: {
                      'style':
                      'font-size: 14px; color: #757575; margin-top: 10px; margin-bottom: 25px; line-height: 1.5; max-width: 90%;'
                    },
                    [
                      text(
                          "We are proud of contributing to the success of the world's leading brands.")
                    ]
                ),

                div(
                    attributes: {
                      'style':
                      'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative;'
                    },
                    [
                      div(
                          attributes: {
                            'style':
                            'height: 200%; display: flex; flex-direction: column; transition: transform 0.6s cubic-bezier(0.25, 1, 0.5, 1); transform: ${isOurClientsHovered ? "translateY(-50%)" : "translateY(0)"};'
                          },
                          [
                            div(
                                attributes: {
                                  'style':
                                  'height: 50%; padding: 20px 25px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center;'
                                },
                                [
                                  div(
                                      attributes: {
                                        'style':
                                        'display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; align-items: center;'
                                      },
                                      [
                                        _buildLogo('Student Advisor', '044B75',imageSrc:'logos/advisorConnect.PNG'),
                                        _buildLogo('V5 GLOBAL', '00529B', imageSrc: 'logos/v5.png'),
                                        _buildLogo('SAMSUNG', '034EA2', imageSrc: 'logos/samsung.png'),
                                        _buildLogo('Deepu Prakashan', 'C62828', imageSrc: 'logos/deepu prakshan.png'),
                                        _buildLogo('RELAXO', '1565C0'),
                                        _buildLogo('Gyan Tantra', 'EF6C00', imageSrc: 'logos/gyan.png'),
                                        _buildLogo('Anand Publication', 'B78103', imageSrc: 'logos/anand.png'),
                                        _buildLogo('Maruti Suzuki', '002F6C'),
                                        _buildLogo('Doordarshi News', 'D32F2F'),
                                      ]
                                  )
                                ]
                            ),

                            div(
                                attributes: {
                                  'style':
                                  'height: 50%; padding: 20px 25px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: center;'
                                },
                                [
                                  div(
                                      attributes: {
                                        'style':
                                        'display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; align-items: center;'
                                      },
                                      [
                                        _buildLogo('Miracle Drinks', '0E4D3C'),
                                        _buildLogo('O2 Infosystems', '0288D1'),
                                        _buildLogo('Literacy India', 'E65100'),
                                        _buildLogo('Wisdom Solution', 'D4AF37'),
                                        _buildLogo('FABER', '1B5E20'),
                                        _buildLogo('SONA Journey', 'C62828'),
                                        _buildLogo('EBC', '212121'),
                                        _buildLogo('Educomp', '2E7D32'),
                                        _buildLogo('YATRA India', '00897B'),
                                      ]
                                  )
                                ]
                            )
                          ]
                      )
                    ]
                )
              ]
          ),

          div(
              events: {
                'mouseenter': (e) => setState(() => isCaseStudiesHovered = true),
                'mouseleave': (e) => setState(() => isCaseStudiesHovered = false),
              },
              attributes: {
                'style':
                'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                a(
                    href: '/case-studies',
                    attributes: {
                      'style':
                      'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'
                    },
                    [
                      span(
                          attributes: {
                            'style':
                            'font-size: 20px; font-weight: 400; color: ${isCaseStudiesHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'
                          },
                          [text("Case studies")]
                      ),
                      span(
                          classes: 'material-icons-outlined',
                          attributes: {
                            'style':
                            'color: #1A3BB2; font-size: 20px; margin-left: 8px; opacity: ${isCaseStudiesHovered ? "1" : "0"}; transform: ${isCaseStudiesHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
                          },
                          [text('arrow_forward')]
                      )
                    ]
                ),

                p(
                    attributes: {
                      'style':
                      'font-size: 14px; color: #757575; margin-top: 10px; margin-bottom: 25px; line-height: 1.5; max-width: 90%;'
                    },
                    [
                      text(
                          "See how ReoSpark has helped its clients achieve their vision of digital innovation.")
                    ]
                ),

                div(
                    attributes: {
                      'style':
                      'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative;'
                    },
                    [
                      div(
                          attributes: {
                            'style':
                            'height: 200%; display: flex; flex-direction: column; transition: transform 0.6s cubic-bezier(0.25, 1, 0.5, 1); transform: ${isCaseStudiesHovered ? "translateY(-50%)" : "translateY(0)"};'
                          },
                          [
                            img(
                                src:
                                'https://images.unsplash.com/photo-1460925895917-afdab827c52f?q=80&w=600&auto=format&fit=crop',
                                attributes: {
                                  'style': 'flex: 1; width: 100%; object-fit: cover;'
                                }),
                            img(
                                src:
                                'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=600&auto=format&fit=crop',
                                attributes: {
                                  'style': 'flex: 1; width: 100%; object-fit: cover;'
                                })
                          ]
                      ),
                      div(
                          attributes: {
                            'style':
                            'position: absolute; top: 0; left: 0; right: 0; bottom: 0; background-color: rgba(0,0,0,0.03); pointer-events: none;'
                          },
                          []),
                    ]
                )
              ]
          ),

          div(
              attributes: {
                'style':
                'flex: 1; padding: 40px 30px; display: flex; flex-direction: column; justify-content: center; gap: 40px;'
              },
              [
                _buildStat("20+", "years of partnership with clients"),
                _buildStat("120+", "active client accounts"),
                _buildStat("1000+", "end-to-end projects"),
              ]
          )
        ]
    );
  }

  Component _buildLogo(String name, String colorHex, {String? imageSrc}) {
    String fallbackUrl =
        'https://placehold.co/120x40/ffffff/$colorHex?text=${Uri.encodeComponent(name)}&font=Montserrat';

    return div(
        attributes: {
          'style':
          'height: 42px; display: flex; align-items: center; justify-content: center; cursor: pointer; padding: 2px 4px; box-sizing: border-box;'
        },
        [
          img(
              src: imageSrc ?? fallbackUrl,
              attributes: {
                'style':
                'max-height: 32px; max-width: 100%; object-fit: contain; transition: transform 0.2s ease;',
                'alt': name
              })
        ]
    );
  }

  Component _buildStat(String number, String label) {
    return div(
        attributes: {
          'style': 'display: flex; flex-direction: column; gap: 5px;'
        },
        [
          span(
              attributes: {
                'style': 'font-size: 36px; font-weight: 300; color: #1B1D24;'
              },
              [text(number)]),
          span(
              attributes: {
                'style':
                'font-size: 13px; color: #757575; line-height: 1.4; max-width: 80%;'
              },
              [text(label)]),
        ]
    );
  }
}