// import 'package:jaspr/dom.dart' hide Color;
// import 'package:jaspr/jaspr.dart';
//
// class FooterSection extends StatelessComponent {
//   const FooterSection({super.key});
//
//   // @override
//   // Component build(BuildContext context) {
//   //   return div(
//   //     classes: 'footer-main-wrapper',
//   //     attributes: {
//   //       'style':
//   //       'width: 100%; background-color: #0D0F17; color: white; padding: 80px 8% 40px 8%; border-top: 1px solid #1F2430; box-sizing: border-box; font-family: sans-serif;'
//   //     },
//   //     [
//   //       div(
//   //         classes: 'footer-columns-grid',
//   //         attributes: {
//   //           'style':
//   //           'display: grid; grid-template-columns: 2fr 1fr 1fr 1fr 1.2fr; gap: 40px; margin-bottom: 60px;'
//   //         },
//   //         [
//   //           // Col 1: Brand & Newsletter
//   //           div(attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'}, [
//   //             a(href: '/', attributes: {'style': 'display: flex; align-items: center; text-decoration: none;'}, [
//   //               img(src: 'images/reospark_logo_transparent.png', attributes: {'style': 'height: 48px; object-fit: contain;'}),
//   //             ]),
//   //             p(attributes: {'style': 'color: #9CA3AF; font-size: 14px; line-height: 1.6; margin: 0; max-width: 320px;'}, [
//   //               text('Empowering businesses with cutting-edge IT solutions, custom development, and strategic digital growth.'),
//   //             ]),
//   //             div(attributes: {'style': 'display: flex; flex-direction: column; gap: 10px; margin-top: 5px;'}, [
//   //               span(attributes: {'style': 'color: #FFFFFF; font-size: 14px; font-weight: 600;'}, [text('Subscribe to our newsletter')]),
//   //               div(attributes: {'style': 'display: flex; align-items: center; max-width: 340px;'}, [
//   //                 input(
//   //                   classes: 'newsletter-input',
//   //                   attributes: {
//   //                     'type': 'email',
//   //                     'placeholder': 'Enter your email',
//   //                     'style': 'flex: 1; height: 42px; background-color: #161923; border: 1px solid #282F40; border-right: none; border-radius: 6px 0 0 6px; padding: 0 14px; color: white; font-size: 13px;'
//   //                   },
//   //
//   //                 ),
//   //                 button(
//   //                   attributes: {
//   //                     'type': 'button',
//   //                     'style': 'height: 42px; padding: 0 20px; background: linear-gradient(90deg, #044B75, #209A47); color: white; border: none; border-radius: 0 6px 6px 0; font-weight: 600; font-size: 13px; cursor: pointer;'
//   //                   },
//   //                   [text('Join')],
//   //                 ),
//   //               ]),
//   //             ]),
//   //           ]),
//   //
//   //           // Col 2: Company
//   //           _buildNavCol('COMPANY', [
//   //             ('About Us', '/about-us'),
//   //             ('Careers', '/careers'),
//   //             ('Partners', '/partners'),
//   //             ('Contact', '/contact'),
//   //             ('Faqs', '/faqs'),
//   //           ]),
//   //
//   //           // Col 3: Services
//   //           _buildNavCol('SERVICES', [
//   //             ('Development', '/services/application-development'),
//   //             ('E-Commerce', '/services/e-commerce'),
//   //             ('CRM Solutions', '/services/crm-solutions'),
//   //             ('IT Support', '/services/support'),
//   //           ]),
//   //
//   //           // Col 4: Products
//   //           _buildNavCol('PRODUCTS', [
//   //             ('Work Observers', '/products/work-observers'),
//   //             ('Rank Crackers', '/products/rank-crackers'),
//   //             ('Rachit Chetna', '/products/rachit-chetna'),
//   //           ]),
//   //
//   //           // Col 5: Support
//   //           div(attributes: {'style': 'display: flex; flex-direction: column; gap: 16px;'}, [
//   //             span(attributes: {'style': 'font-size: 13px; font-weight: 700; color: #FFFFFF; letter-spacing: 1px;'}, [text('SUPPORT')]),
//   //             a(href: 'mailto:info@reospark.com', classes: 'footer-link', attributes: {'style': 'display: flex; align-items: center; gap: 10px;'}, [
//   //               span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px; color: #209A47;'}, [Component.text('mail_outline')]),
//   //               text('info@reospark.com'),
//   //             ]),
//   //             a(href: 'tel:+919211238008', classes: 'footer-link', attributes: {'style': 'display: flex; align-items: center; gap: 10px;'}, [
//   //               span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px; color: #209A47;'}, [Component.text('phone')]),
//   //               text('+91 9211238008'),
//   //             ]),
//   //             div(attributes: {'style': 'display: flex; align-items: flex-start; gap: 10px; color: #9CA3AF; font-size: 14px; line-height: 1.5;'}, [
//   //               span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px; color: #209A47; margin-top: 2px;'}, [Component.text('location_on')]),
//   //               span([text('Sector 63, Noida, UP\n201301')]),
//   //             ]),
//   //           ]),
//   //         ],
//   //       ),
//   //
//   //       // Bottom Divider
//   //       div(attributes: {'style': 'height: 1px; width: 100%; background-color: #1F2430; margin-bottom: 30px;'}, []),
//   //
//   //       // Bottom Bar
//   //       div(classes: 'footer-bottom-bar', attributes: {'style': 'display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 20px;'}, [
//   //         span(attributes: {'style': 'color: #6B7280; font-size: 13px;'}, [text('© 2026 Reospark. All rights reserved.')]),
//   //         div(attributes: {'style': 'display: flex; align-items: center; gap: 12px;'}, [
//   //           _buildSocial('facebook', 'https://facebook.com'),
//   //           _buildSocial('code', 'https://twitter.com'),
//   //           _buildSocial('work', 'https://linkedin.com'),
//   //           _buildSocial('photo_camera', 'https://instagram.com'),
//   //         ]),
//   //         div(classes: 'footer-legal-links', attributes: {'style': 'display: flex; align-items: center; gap: 24px;'}, [
//   //           a(href: '/privacy-policy', classes: 'footer-link', attributes: {'style': 'font-size: 13px;'}, [text('Privacy Policy')]),
//   //           a(href: '/terms-conditions', classes: 'footer-link', attributes: {'style': 'font-size: 13px;'}, [text('Terms & Conditions')]),
//   //         ]),
//   //       ]),
//   //     ],
//   //   );
//   // }
//
//   @override
//   Component build(BuildContext context) {
//     return div(
//       classes: 'footer-main-wrapper',
//       [
//         div(
//           classes: 'footer-columns-grid',
//           [
//             // Col 1: Brand & Newsletter
//             div(
//               attributes: {'style': 'display: flex; flex-direction: column; gap: 20px;'},
//               [
//                 a(
//                   href: '/',
//                   attributes: {'style': 'display: flex; align-items: center; text-decoration: none;'},
//                   [
//                     img(
//                       src: 'images/reospark_logo_transparent.png',
//                       attributes: {'style': 'height: 48px; object-fit: contain;'},
//                     ),
//                   ],
//                 ),
//                 p(
//                   classes: 'footer-description',
//                   [
//                     text('Empowering businesses with cutting-edge IT solutions, custom development, and strategic digital growth.'),
//                   ],
//                 ),
//                 div(
//                   attributes: {'style': 'display: flex; flex-direction: column; gap: 10px; margin-top: 5px;'},
//                   [
//                     span(
//                       classes: 'footer-newsletter-title',
//                       [text('Subscribe to our newsletter')],
//                     ),
//                     div(
//                       attributes: {'style': 'display: flex; align-items: center; max-width: 340px;'},
//                       [
//                         input(
//                           classes: 'newsletter-input',
//                           attributes: {
//                             'type': 'email',
//                             'placeholder': 'Enter your email',
//                           },
//                         ),
//                         button(
//                           classes: 'newsletter-btn',
//                           attributes: {'type': 'button'},
//                           [text('Join')],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//
//             // Col 2: Company
//             _buildNavCol('COMPANY', [
//               ('About Us', '/about-us'),
//               ('Careers', '/careers'),
//               ('Partners', '/partners'),
//               ('Contact', '/contact'),
//               ('Faqs', '/faqs'),
//             ]),
//
//             // Col 3: Services
//             _buildNavCol('SERVICES', [
//               ('Development', '/services/application-development'),
//               ('E-Commerce', '/services/e-commerce'),
//               ('CRM Solutions', '/services/crm-solutions'),
//               ('IT Support', '/services/support'),
//             ]),
//
//             // Col 4: Products
//             _buildNavCol('PRODUCTS', [
//               ('Work Observers', '/products/work-observers'),
//               ('Rank Crackers', '/products/rank-crackers'),
//               ('Rachit Chetna', '/products/rachit-chetna'),
//             ]),
//
//             // Col 5: Support
//             div(
//               attributes: {'style': 'display: flex; flex-direction: column; gap: 16px;'},
//               [
//                 span(classes: 'footer-heading', [text('SUPPORT')]),
//                 a(
//                   href: 'mailto:info@reospark.com',
//                   classes: 'footer-link',
//                   attributes: {'style': 'display: flex; align-items: center; gap: 10px;'},
//                   [
//                     span(
//                       classes: 'material-icons-outlined',
//                       attributes: {'style': 'font-size: 18px; color: #209A47;'},
//                       [Component.text('mail_outline')],
//                     ),
//                     text('info@reospark.com'),
//                   ],
//                 ),
//                 a(
//                   href: 'tel:+919211238008',
//                   classes: 'footer-link',
//                   attributes: {'style': 'display: flex; align-items: center; gap: 10px;'},
//                   [
//                     span(
//                       classes: 'material-icons-outlined',
//                       attributes: {'style': 'font-size: 18px; color: #209A47;'},
//                       [Component.text('phone')],
//                     ),
//                     text('+91 9211238008'),
//                   ],
//                 ),
//                 div(
//                   classes: 'footer-support-text',
//                   attributes: {'style': 'display: flex; align-items: flex-start; gap: 10px;'},
//                   [
//                     span(
//                       classes: 'material-icons-outlined',
//                       attributes: {'style': 'font-size: 18px; color: #209A47; margin-top: 2px;'},
//                       [Component.text('location_on')],
//                     ),
//                     span([text('Sector 63, Noida, UP\n201301')]),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//
//         // Bottom Divider
//         div(classes: 'footer-divider', []),
//
//         // Bottom Bar
//         div(
//           classes: 'footer-bottom-bar',
//           [
//             span(classes: 'footer-copyright', [text('© 2026 Reospark. All rights reserved.')]),
//             div(
//               attributes: {'style': 'display: flex; align-items: center; gap: 12px;'},
//               [
//                 _buildSocial('facebook', 'https://facebook.com'),
//                 _buildSocial('code', 'https://twitter.com'),
//                 _buildSocial('work', 'https://linkedin.com'),
//                 _buildSocial('photo_camera', 'https://instagram.com'),
//               ],
//             ),
//             div(
//               classes: 'footer-legal-links',
//               [
//                 a(href: '/privacy-policy', classes: 'footer-link', attributes: {'style': 'font-size: 13px;'}, [text('Privacy Policy')]),
//                 a(href: '/terms-conditions', classes: 'footer-link', attributes: {'style': 'font-size: 13px;'}, [text('Terms & Conditions')]),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Component _buildNavCol(String title, List<(String, String)> links) {
//     return div(attributes: {'style': 'display: flex; flex-direction: column; gap: 14px;'}, [
//       span(attributes: {'style': 'font-size: 13px; font-weight: 700; color: #FFFFFF; letter-spacing: 1px;'}, [text(title)]),
//       ...links.map((link) => a(href: link.$2, classes: 'footer-link', [text(link.$1)])),
//     ]);
//   }
//
//   Component _buildSocial(String icon, String url) {
//     return a(href: url, classes: 'footer-social-icon', [
//       span(classes: 'material-icons-outlined', attributes: {'style': 'font-size: 18px;'}, [Component.text(icon)]),
//     ]);
//   }
// }

import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

class FooterSection extends StatelessComponent {
  const FooterSection({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'footer-main-wrapper',
      [
        div(
          classes: 'footer-container',
          [
            div(
              classes: 'footer-columns-grid',
              [
                div(
                  classes: 'footer-brand-col',
                  [
                    a(
                      href: '/',
                      attributes: {'style': 'display: flex; align-items: center; text-decoration: none;'},
                      [
                        img(
                          src: 'images/reospark_logo_transparent.png',
                          attributes: {'style': 'height: 48px; object-fit: contain; cursor: pointer;'},
                        ),
                      ],
                    ),
                    p(
                      classes: 'footer-description',
                      [
                        text('Empowering businesses with cutting-edge IT solutions, custom development, and strategic digital growth.'),
                      ],
                    ),
                    div(
                      classes: 'footer-newsletter-title',
                      [text('Subscribe to our newsletter')],
                    ),
                    div(
                      classes: 'newsletter-form',
                      [
                        input(
                          classes: 'newsletter-input',
                          attributes: {
                            'type': 'email',
                            'placeholder': 'Enter your email',
                          },
                        ),
                        button(
                          classes: 'newsletter-btn',
                          attributes: {'type': 'button'},
                          [text('Join')],
                        ),
                      ],
                    ),
                  ],
                ),

                _buildNavCol('COMPANY', [
                  ('About Us', '/about-us'),
                  ('Careers', '/careers'),
                  ('Partners', '/partners'),
                  ('Contact', '/contact'),
                  ('Faqs', '/faqs'),
                ]),

                _buildNavCol('SERVICES', [
                  ('Development', '/services/application-development'),
                  ('E-Commerce', '/services/e-commerce'),
                  ('CRM Solutions', '/services/crm-solutions'),
                  ('IT Support', '/services/support'),
                ]),

                _buildNavCol('PRODUCTS', [
                  ('Work Observers', '/products/work-observers'),
                  ('Rank Crackers', '/products/rank-crackers'),
                  ('Rachit Chetna', '/products/rachit-chetna'),
                ]),

                div(
                  classes: 'footer-support-col',
                  [
                    span(classes: 'footer-heading', [text('SUPPORT')]),
                    a(
                      href: 'mailto:info@reospark.com',
                      classes: 'footer-contact-item',
                      [
                        span(
                          classes: 'material-icons-outlined footer-contact-icon',
                          [Component.text('mail_outline')],
                        ),
                        text('info@reospark.com'),
                      ],
                    ),
                    a(
                      href: 'tel:+919211238008',
                      classes: 'footer-contact-item',
                      [
                        span(
                          classes: 'material-icons-outlined footer-contact-icon',
                          [Component.text('phone')],
                        ),
                        text('+91 9211238008'),
                      ],
                    ),
                    div(
                      classes: 'footer-contact-item',
                      [
                        span(
                          classes: 'material-icons-outlined footer-contact-icon',
                          [Component.text('location_on')],
                        ),
                        span([text('Ground Floor, A150, Pulse Park, Sector 63, Noida UP201301')]),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            div(classes: 'footer-divider', []),

            div(
              classes: 'footer-bottom-bar',
              [
                span(
                  classes: 'footer-copyright',
                  [text('© 2026 Reospark. All rights reserved.')],
                ),
                div(
                  classes: 'footer-social-row',
                  [
                    _buildSocial('facebook', 'https://facebook.com'),
                    _buildSocial('code', 'https://twitter.com'),
                    _buildSocial('work', 'https://linkedin.com'),
                    _buildSocial('photo_camera', 'https://instagram.com'),
                  ],
                ),
                div(
                  classes: 'footer-legal-links',
                  [
                    a(href: '/privacy-policy', classes: 'footer-legal-link', [text('Privacy Policy')]),
                    a(href: '/terms-conditions', classes: 'footer-legal-link', [text('Terms & Conditions')]),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildNavCol(String title, List<(String, String)> links) {
    return div(
      classes: 'footer-nav-col',
      [
        span(classes: 'footer-heading', [text(title)]),
        ...links.map(
              (link) => a(
            href: link.$2,
            classes: 'footer-link',
            [text(link.$1)],
          ),
        ),
      ],
    );
  }

  Component _buildSocial(String icon, String url) {
    return a(
      href: url,
      classes: 'footer-social-icon',
      [
        span(
          classes: 'material-icons-outlined',
          attributes: {'style': 'font-size: 18px;'},
          [Component.text(icon)],
        ),
      ],
    );
  }
}