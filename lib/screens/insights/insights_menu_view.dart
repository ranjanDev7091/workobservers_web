// import 'package:jaspr/dom.dart' hide Color, FontWeight;
// import 'package:jaspr/jaspr.dart';
//
//
// class InsightsController {
//   void Function()? onUpdate;
// }
// class InsightsMenuView extends StatefulComponent {
//   final InsightsController controller;
//
//   const InsightsMenuView({super.key, required this.controller});
//
//   @override
//   State<InsightsMenuView> createState() => _InsightsMenuViewState();
// }
//
// class _InsightsMenuViewState extends State<InsightsMenuView> {
//   bool isBlogHovered = false;
//   bool isEventsHovered = false;
//   bool isRdHovered = false;
//   bool isNewsHovered = false;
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
//           'style': 'width: 100%; height: 420px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
//         },
//         [
//           div(
//               attributes: {
//                 'style': 'flex: 1; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
//               },
//               [
//                 _buildInsightBlock(
//                   title: "Blog",
//                   link: "/insights/blog",
//                   icon: "edit_document",
//                   description: "Insights, opinions, and practical guidance from ReoSpark experts on software engineering, AI, and enterprise technology.",
//                   isHovered: isBlogHovered,
//                   onHover: (v) => setState(() => isBlogHovered = v),
//                   imageUrl: 'https://images.unsplash.com/photo-1503694978374-8a2fa686963a?q=80&w=600&auto=format&fit=crop',
//                 )
//               ]
//           ),
//           div(
//               attributes: {
//                 'style': 'flex: 1; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
//               },
//               [
//                 _buildInsightBlock(
//                   title: "Events",
//                   link: "/insights/events",
//                   icon: "event_note",
//                   description: "Meetups, conferences, and roundtables where ReoSpark experts speak, exhibit, and connect with the global technology community.",
//                   isHovered: isEventsHovered,
//                   onHover: (v) => setState(() => isEventsHovered = v),
//                   imageUrl: 'https://images.unsplash.com/photo-1541888086225-ee825c34c892?q=80&w=600&auto=format&fit=crop',
//                 )
//               ]
//           ),
//           div(
//               attributes: {
//                 'style': 'flex: 1; display: flex; flex-direction: column;'
//               },
//               [
//                 div(
//                     attributes: {'style': 'flex: 1; border-bottom: 1px solid #EAEAEA; display: flex; flex-direction: column;'},
//                     [
//                       _buildInsightBlock(
//                         title: "R&D",
//                         link: "/insights/rnd",
//                         icon: "lightbulb_outline",
//                         description: "Hands-on findings from our engineers exploring emerging technologies through real-world experiments and proof-of-concepts.",
//                         isHovered: isRdHovered,
//                         onHover: (v) => setState(() => isRdHovered = v),
//                         imageUrl: null,
//                       )
//                     ]
//                 ),
//
//                 div(
//                     attributes: {'style': 'flex: 1; display: flex; flex-direction: column;'},
//                     [
//                       _buildInsightBlock(
//                         title: "News",
//                         link: "/insights/news",
//                         icon: "newspaper",
//                         description: "The latest announcements, press releases, and updates from across the ReoSpark organisation.",
//                         isHovered: isNewsHovered,
//                         onHover: (v) => setState(() => isNewsHovered = v),
//                         imageUrl: null,
//                       )
//                     ]
//                 )
//               ]
//           )
//         ]
//     );
//   }
//
//   Component _buildInsightBlock({
//     required String title,
//     required String description,
//     required String icon,
//     required String link,
//     required bool isHovered,
//     required void Function(bool) onHover,
//     String? imageUrl,
//   }) {
//     return div(
//         events: {
//           'mouseenter': (e) => onHover(true),
//           'mouseleave': (e) => onHover(false),
//         },
//         attributes: {
//           'style': 'padding: 30px; display: flex; flex-direction: column; flex-grow: 1; cursor: pointer;'
//         },
//         [
//           div(
//               attributes: {'style': 'display: flex; align-items: center; gap: 15px; margin-bottom: 15px;'},
//               [
//                 div(
//                     attributes: {
//                       'style': 'width: 48px; height: 48px; background-color: #E8F0FE; border-radius: 10px; display: flex; align-items: center; justify-content: center; transition: background-color 0.3s ease; box-shadow: ${isHovered ? "0 4px 10px rgba(26, 59, 178, 0.15)" : "none"};'
//                     },
//                     [
//                       span(classes: 'material-icons-outlined', attributes: {'style': 'color: #1A3BB2; font-size: 24px;'}, [text(icon)])
//                     ]
//                 ),
//
//                 a(
//                     href: link,
//                     attributes: {'style': 'display: flex; align-items: center; text-decoration: none;'},
//                     [
//                       span(
//                           attributes: {'style': 'font-size: 18px; font-weight: 500; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'},
//                           [text(title)]
//                       ),
//                       span(
//                           classes: 'material-icons-outlined',
//                           attributes: {
//                             'style': 'color: #1A3BB2; font-size: 20px; margin-left: 6px; opacity: ${isHovered ? "1" : "0"}; transform: ${isHovered ? "translateX(0)" : "translateX(-8px)"}; transition: all 0.3s ease;'
//                           },
//                           [text('arrow_forward')]
//                       )
//                     ]
//                 )
//               ]
//           ),
//
//           p(
//               attributes: {'style': 'font-size: 13px; color: #757575; line-height: 1.5; margin: 0; max-width: 100%;'},
//               [text(description)]
//           ),
//
//           if (imageUrl != null) ...[
//             div(attributes: {'style': 'height: 20px;'}, []),
//             div(
//                 attributes: {
//                   'style': 'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative; transition: transform 0.4s cubic-bezier(0.165, 0.84, 0.44, 1), box-shadow 0.4s ease; transform: ${isHovered ? "translateY(-4px)" : "translateY(0)"}; box-shadow: ${isHovered ? "0 8px 15px rgba(0,0,0,0.06)" : "none"};'
//                 },
//                 [
//                   img(
//                       src: imageUrl,
//                       attributes: {'style': 'width: 100%; height: 100%; object-fit: contain; object-position: center; opacity: 0.9;'}
//                   )
//                 ]
//             )
//           ]
//         ]
//     );
//   }
// }

import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart';

class InsightsController {
  void Function()? onUpdate;
}

class InsightsMenuView extends StatefulComponent {
  final InsightsController controller;

  const InsightsMenuView({super.key, required this.controller});

  @override
  State<InsightsMenuView> createState() => _InsightsMenuViewState();
}

class _InsightsMenuViewState extends State<InsightsMenuView> {
  bool isBlogHovered = false;
  bool isEventsHovered = false;
  bool isRdHovered = false;
  bool isNewsHovered = false;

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
        'width: 100%; height: 430px; background-color: #FFFFFF; border-top: 2px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 10px 40px rgba(4, 75, 117, 0.12); border-bottom-left-radius: 14px; border-bottom-right-radius: 14px;'
      },
      [
        div(
          attributes: {
            'style':
            'flex: 1; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
          },
          [
            _buildInsightBlock(
              title: "Blog",
              link: "/insights/blog",
              icon: "article",
              description:
              "Insights, opinions, and practical guidance from ReoSpark experts on software engineering, AI, and enterprise technology.",
              isHovered: isBlogHovered,
              onHover: (v) => setState(() => isBlogHovered = v),
              imageUrl:
              'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=700&auto=format&fit=crop',
            ),
          ],
        ),

        div(
          attributes: {
            'style':
            'flex: 1; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
          },
          [
            _buildInsightBlock(
              title: "Events",
              link: "/insights/events",
              icon: "event",
              description:
              "Meetups, conferences, and roundtables where ReoSpark experts speak, exhibit, and connect with the global technology community.",
              isHovered: isEventsHovered,
              onHover: (v) => setState(() => isEventsHovered = v),
              // 👇 Working Live Unsplash Tech Conference Image
              imageUrl:
              'https://images.unsplash.com/photo-1540575467063-178a50c2df87?q=80&w=700&auto=format&fit=crop',
            ),
          ],
        ),

        div(
          attributes: {
            'style': 'flex: 1; display: flex; flex-direction: column;'
          },
          [
            div(
              attributes: {
                'style':
                'flex: 1; border-bottom: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                _buildInsightBlock(
                  title: "R&D",
                  link: "/insights/rnd",
                  icon: "science",
                  description:
                  "Hands-on findings from our engineers exploring emerging technologies through real-world experiments and proof-of-concepts.",
                  isHovered: isRdHovered,
                  onHover: (v) => setState(() => isRdHovered = v),
                  imageUrl: null,
                ),
              ],
            ),

            div(
              attributes: {
                'style': 'flex: 1; display: flex; flex-direction: column;'
              },
              [
                _buildInsightBlock(
                  title: "News",
                  link: "/insights/news",
                  icon: "newspaper",
                  description:
                  "The latest announcements, press releases, and updates from across the ReoSpark organisation.",
                  isHovered: isNewsHovered,
                  onHover: (v) => setState(() => isNewsHovered = v),
                  imageUrl: null,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildInsightBlock({
    required String title,
    required String description,
    required String icon,
    required String link,
    required bool isHovered,
    required void Function(bool) onHover,
    String? imageUrl,
  }) {
    return div(
      events: {
        'mouseenter': (e) => onHover(true),
        'mouseleave': (e) => onHover(false),
      },
      attributes: {
        'style':
        'padding: 26px; display: flex; flex-direction: column; flex-grow: 1; cursor: pointer; transition: background-color 0.25s ease; background-color: ${isHovered ? "rgba(4, 75, 117, 0.02)" : "transparent"};'
      },
      [
        div(
          attributes: {
            'style':
            'display: flex; align-items: center; gap: 14px; margin-bottom: 12px;'
          },
          [
            div(
              attributes: {
                'style':
                'width: 44px; height: 44px; background-color: ${isHovered ? "rgba(32, 154, 71, 0.12)" : "rgba(4, 75, 117, 0.08)"}; border-radius: 10px; display: flex; align-items: center; justify-content: center; transition: all 0.3s ease;'
              },
              [
                span(
                  classes: 'material-icons-outlined',
                  attributes: {
                    'style':
                    'color: ${isHovered ? "#209A47" : "#044B75"}; font-size: 22px; transition: color 0.25s;'
                  },
                  [text(icon)],
                ),
              ],
            ),
            a(
              href: link,
              attributes: {
                'style':
                'display: flex; align-items: center; text-decoration: none;'
              },
              [
                span(
                  attributes: {
                    'style':
                    'font-size: 17px; font-weight: 700; color: ${isHovered ? "#044B75" : "#1B1D24"}; transition: color 0.2s ease;'
                  },
                  [text(title)],
                ),
                span(
                  classes: 'material-icons-outlined',
                  attributes: {
                    'style':
                    'color: #209A47; font-size: 18px; margin-left: 6px; opacity: ${isHovered ? "1" : "0"}; transform: ${isHovered ? "translateX(0)" : "translateX(-6px)"}; transition: all 0.25s ease;'
                  },
                  [text('arrow_forward')],
                ),
              ],
            ),
          ],
        ),

        p(
          attributes: {
            'style':
            'font-size: 13px; color: #64748B; line-height: 1.55; margin: 0; max-width: 100%;'
          },
          [text(description)],
        ),

        if (imageUrl != null) ...[
          div(attributes: {'style': 'height: 16px;'}, []),
          div(
            attributes: {
              'style':
              'flex-grow: 1; border-radius: 8px; overflow: hidden; position: relative; max-height: 180px; box-shadow: ${isHovered ? "0 8px 20px rgba(4, 75, 117, 0.14)" : "0 2px 8px rgba(0,0,0,0.06)"}; transform: ${isHovered ? "translateY(-3px)" : "translateY(0)"}; transition: all 0.35s ease;'
            },
            [
              img(
                src: imageUrl,
                attributes: {
                  'style':
                  'width: 100%; height: 100%; object-fit: cover; object-position: center; display: block;'
                },
              ),
            ],
          ),
        ],
      ],
    );
  }
}