import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart' hide Color;
import '../constants/rs_color.dart';
import '../widgets/style/rs_style.dart';
import '../widgets/style/rs_t_i_b.dart';
import 'footer_section.dart';

class ContactView extends StatelessComponent {
  const ContactView({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'contact-page-wrapper',
      attributes: {
        'style':
        'width: 100%; min-height: 100%; background-color: #F8FAFC; display: block; font-family: sans-serif; position: relative;',
      },
      [
        div(
          classes: 'contact-hero',
          attributes: {
            'style':
            'padding: 70px 20px 40px 20px; text-align: center; display: flex; flex-direction: column; align-items: center;',
          },
          [
            div(
              attributes: {
                'style':
                'display: flex; align-items: center; justify-content: center; gap: 8px; margin-bottom: 12px;'
              },
              [
                RSText(
                  'Get in ',
                  style: TStyle.f36_B.styleWith(color: const Color(0xFF1B1D24)),
                ),
                RSText(
                  'Touch',
                  style: TStyle.f36_B.styleWith(color: const Color(0xFF209A47)),
                ),
              ],
            ),
            div(
              attributes: {'style': 'max-width: 580px; margin: 0 auto;'},
              [
                RSText(
                  'Have a project in mind? Let\'s discuss how we can help bring your vision to life.',
                  style: TStyle.f16_R.styleWith(color: const Color(0xFF64748B)),
                  maxLine: 2,
                ),
              ],
            ),
          ],
        ),

        div(
          classes: 'contact-info-grid',
          attributes: {
            'style':
            'max-width: 1200px; margin: 0 auto 50px auto; padding: 0 24px; display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; box-sizing: border-box;',
          },
          [
            _buildInfoCard(
              icon: 'mail_outline',
              title: 'Email Us',
              line1: 'info@reospark.com',
              line2: 'We\'ll respond within 24 hours',
              isLink: true,
              linkHref: 'mailto:info@reospark.com',
            ),
            _buildInfoCard(
              icon: 'phone',
              title: 'Call Us',
              line1: '+91 9211238008',
              line2: 'Mon - Fri, 9AM - 6PM IST',
              isLink: true,
              linkHref: 'tel:+919211238008',
            ),
            _buildInfoCard(
              icon: 'location_on',
              title: 'Visit Us',
              line1: 'Ground Floor, A150, Pulse Park, Sector 63, Noida',
              line2: 'Uttar Pradesh 201301',
            ),
          ],
        ),

        div(
          classes: 'contact-content-grid',
          attributes: {
            'style':
            'max-width: 1200px; margin: 0 auto 90px auto; padding: 0 24px; display: grid; grid-template-columns: 1fr 1.2fr; gap: 40px; align-items: start; box-sizing: border-box;',
          },
          [
            div(
              classes: 'contact-form-card',
              attributes: {
                'style':
                'background: #FFFFFF; border: 1px solid #E2E8F0; border-radius: 16px; padding: 36px; box-shadow: 0 4px 20px rgba(0,0,0,0.03); display: flex; flex-direction: column; gap: 20px;',
              },
              [
                RSText(
                  'Send Us a Message',
                  style: TStyle.f20_B.styleWith(color: const Color(0xFF1B1D24)),
                ),

                div(
                  classes: 'contact-form-row',
                  attributes: {
                    'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 16px;'
                  },
                  [
                    _buildInputGroup('Name', 'Your name'),
                    _buildInputGroup('Email', 'Your email', inputType: 'email'),
                  ],
                ),

                div(
                  attributes: {'style': 'display: flex; flex-direction: column; gap: 8px;'},
                  [
                    RSText(
                      'Message',
                      style: TStyle.f14_M.styleWith(color: const Color(0xFF475569)),
                    ),
                    textarea(
                      classes: 'contact-input',
                      attributes: {
                        'placeholder': 'Tell us about your project...',
                        'rows': '4',
                        'style':
                        'width: 100%; padding: 12px 14px; border-radius: 8px; border: 1px solid #CBD5E1; font-family: inherit; font-size: 14px; box-sizing: border-box; resize: vertical; outline: none;',
                      },
                      [],
                    ),
                  ],
                ),

                button(
                  classes: 'contact-submit-btn',
                  attributes: {
                    'type': 'button',
                    'style':
                    'height: 48px; border-radius: 8px; background: linear-gradient(90deg, #044B75, #209A47); color: white; border: none; font-size: 15px; font-weight: 600; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 10px; margin-top: 10px; transition: opacity 0.2s ease;',
                  },
                  [
                    span(
                      classes: 'material-icons-outlined',
                      attributes: {'style': 'font-size: 18px;'},
                      [Component.text('send')],
                    ),
                    text('Send Message'),
                  ],
                ),
              ],
            ),

            div(
              classes: 'contact-faq-wrapper',
              attributes: {
                'style': 'display: flex; flex-direction: column; gap: 14px;'
              },
              [
                div(
                  attributes: {
                    'style': 'display: flex; align-items: center; gap: 10px; margin-bottom: 8px;'
                  },
                  [
                    span(
                      classes: 'material-icons-outlined',
                      attributes: {'style': 'font-size: 24px; color: #209A47;'},
                      [Component.text('help_outline')],
                    ),
                    RSText(
                      'FAQs',
                      style: TStyle.f24_B.styleWith(color: const Color(0xFF1B1D24)),
                    ),
                  ],
                ),

                _buildFaqCard(
                  'What is your typical project timeline?',
                  'Project timelines vary based on complexity, but most projects take 4-12 weeks.',
                ),
                _buildFaqCard(
                  'Do you offer ongoing support?',
                  'Yes! We provide maintenance and support packages to keep your software running smoothly.',
                ),
                _buildFaqCard(
                  'What industries do you serve?',
                  'We work with clients across education, e-commerce, healthcare, and manufacturing.',
                ),
                _buildFaqCard(
                  'Can you work with our existing systems?',
                  'Absolutely! We specialize in integrations and can work with your current tech stack.',
                ),
                _buildFaqCard(
                  'What is your pricing structure?',
                  'Pricing varies by project scope. Contact us for a custom quote tailored to your needs.',
                ),
              ],
            ),
          ],
        ),

        const FooterSection(),
      ],
    );
  }

  Component _buildInfoCard({
    required String icon,
    required String title,
    required String line1,
    required String line2,
    bool isLink = false,
    String linkHref = '',
  }) {
    return div(
      classes: 'contact-info-card',
      attributes: {
        'style':
        'background: #FFFFFF; border: 1px solid #E2E8F0; border-radius: 16px; padding: 26px 22px; box-shadow: 0 4px 15px rgba(0,0,0,0.02); display: flex; flex-direction: column; gap: 8px;',
      },
      [
        div(
          attributes: {
            'style':
            'width: 44px; height: 44px; border-radius: 10px; background-color: #EBF7EE; display: flex; align-items: center; justify-content: center; margin-bottom: 6px;',
          },
          [
            span(
              classes: 'material-icons-outlined',
              attributes: {'style': 'color: #209A47; font-size: 22px;'},
              [Component.text(icon)],
            ),
          ],
        ),
        RSText(
          title,
          style: TStyle.f16_B.styleWith(color: const Color(0xFF1B1D24)),
        ),
        if (isLink)
          a(
            href: linkHref,
            attributes: {
              'style':
              'text-decoration: none; font-size: 14px; font-weight: 500; color: #044B75;',
            },
            [text(line1)],
          )
        else
          RSText(
            line1,
            style: TStyle.f14_M.styleWith(color: const Color(0xFF334155)),
          ),
        RSText(
          line2,
          style: TStyle.f14_R.styleWith(color: const Color(0xFF64748B)),
        ),
      ],
    );
  }

  Component _buildInputGroup(String label, String placeholder, {String inputType = 'text'}) {
    return div(
      attributes: {'style': 'display: flex; flex-direction: column; gap: 8px;'},
      [
        RSText(
          label,
          style: TStyle.f14_M.styleWith(color: const Color(0xFF475569)),
        ),
        input(
          classes: 'contact-input',
          attributes: {
            'type': inputType,
            'placeholder': placeholder,
            'style':
            'width: 100%; height: 44px; padding: 0 14px; border-radius: 8px; border: 1px solid #CBD5E1; font-family: inherit; font-size: 14px; box-sizing: border-box; outline: none;',
          },
        ),
      ],
    );
  }

  Component _buildFaqCard(String question, String answer) {
    return div(
      classes: 'contact-faq-card',
      attributes: {
        'style':
        'background: #FFFFFF; border: 1px solid #E2E8F0; border-radius: 12px; padding: 20px 24px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); display: flex; flex-direction: column; gap: 8px;',
      },
      [
        RSText(
          question,
          style: TStyle.f16_B.styleWith(color: const Color(0xFF1B1D24)),
        ),
        RSText(
          answer,
          style: TStyle.f14_R.styleWith(color: const Color(0xFF64748B)),
          maxLine: 3,
        ),
      ],
    );
  }
}