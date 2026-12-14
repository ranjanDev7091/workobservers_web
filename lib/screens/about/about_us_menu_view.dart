import 'package:jaspr/dom.dart' hide Color, FontWeight;
import 'package:jaspr/jaspr.dart';

class AboutUsController {
  void Function()? onUpdate;
}

class AboutUsMenuView extends StatefulComponent {
  final AboutUsController controller;

  const AboutUsMenuView({super.key, required this.controller});

  @override
  State<AboutUsMenuView> createState() => _AboutUsMenuViewState();
}

class _AboutUsMenuViewState extends State<AboutUsMenuView> {
  bool isAboutUsHovered = false;
  bool isHowWeWorkHovered = false;

  bool isAwardsHovered = false;
  bool isLeadershipHovered = false;
  bool isTrustHovered = false;
  bool isProductsHovered = false;

  bool isCsrHovered = false;
  bool isCareersHovered = false;
  bool isPressKitHovered = false;

  @override
  void initState() {
    super.initState();
    component.controller.onUpdate = () => setState(() {});
  }

  @override
  Component build(BuildContext context) {
    return div(
        attributes: {
          'style': 'width: 100%; height: 450px; background-color: white; border-top: 1.5px solid #044B75; display: flex; overflow: hidden; pointer-events: auto; box-shadow: 0px 5px 35px rgba(0, 0, 0, 0.15); border-bottom-left-radius: 12px; border-bottom-right-radius: 12px;'
        },
        [
          div(
              attributes: {
                'style': 'flex: 1.5; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                _buildAnimatedHeader("About us", "/about-us", isAboutUsHovered, (v) => setState(() => isAboutUsHovered = v)),
                p(attributes: {'style': 'font-size: 14px; color: #757575; margin-top: 10px; line-height: 1.6; max-width: 90%;'}, [
                  text("Meet ReoSpark, a trusted partner for software engineering and technology consulting services.")
                ]),
              ]
          ),

          div(
              attributes: {
                'style': 'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                _buildAnimatedHeader("How we work", "/how-we-work", isHowWeWorkHovered, (v) => setState(() => isHowWeWorkHovered = v)),
                p(attributes: {'style': 'font-size: 14px; color: #757575; margin-top: 10px; margin-bottom: 25px; line-height: 1.6; max-width: 90%;'}, [
                  text("See how our clients address complex business problems with technology solutions.")
                ]),

                div(
                    attributes: {
                      'style': 'flex-grow: 1; background-color: #F8F9FA; border-radius: 8px; overflow: hidden; position: relative; transition: transform 0.4s cubic-bezier(0.165, 0.84, 0.44, 1), box-shadow 0.4s ease; transform: ${isHowWeWorkHovered ? "translateY(-6px)" : "translateY(0)"}; box-shadow: ${isHowWeWorkHovered ? "0 8px 15px rgba(0,0,0,0.04)" : "none"};'
                    },
                    [
                      img(
                          src: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?q=80&w=600&auto=format&fit=crop',
                          attributes: {'style': 'width: 100%; height: 100%; object-fit: cover;'}
                      )
                    ]
                )
              ]
          ),

          div(
              attributes: {
                'style': 'flex: 2; padding: 40px; border-right: 1px solid #EAEAEA; display: flex; flex-direction: column;'
              },
              [
                div(
                    attributes: {'style': 'display: grid; grid-template-columns: 1fr 1fr; gap: 40px 30px; margin-top: 10px;'},
                    [
                      _buildGridLink("Awards and partners", "/awards", isAwardsHovered, (v) => setState(() => isAwardsHovered = v)),
                      _buildGridLink("Leadership team", "/leadership", isLeadershipHovered, (v) => setState(() => isLeadershipHovered = v)),
                      _buildGridLink("ReoSpark' Trust Centre", "/trust-centre", isTrustHovered, (v) => setState(() => isTrustHovered = v)),
                      _buildGridLink("Our products", "/products", isProductsHovered, (v) => setState(() => isProductsHovered = v)),
                    ]
                )
              ]
          ),

          div(
              attributes: {
                'style': 'flex: 1; padding: 40px 30px; display: flex; flex-direction: column; gap: 25px; margin-top: 10px;'
              },
              [
                _buildSimpleLink("CSR", "/csr", isCsrHovered, (v) => setState(() => isCsrHovered = v)),
                _buildSimpleLink("Careers", "/careers", isCareersHovered, (v) => setState(() => isCareersHovered = v)),
                _buildSimpleLink("Press kit", "/press-kit", isPressKitHovered, (v) => setState(() => isPressKitHovered = v)),
              ]
          )
        ]
    );
  }


  Component _buildAnimatedHeader(String title, String link, bool isHovered, void Function(bool) onHover) {
    return a(
        href: link,
        events: {
          'mouseenter': (e) => onHover(true),
          'mouseleave': (e) => onHover(false),
        },
        attributes: {
          'style': 'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'
        },
        [
          span(
              attributes: {'style': 'font-size: 20px; font-weight: 400; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'},
              [text(title)]
          ),
          span(
              classes: 'material-icons-outlined',
              attributes: {
                'style': 'color: #1A3BB2; font-size: 20px; margin-left: 8px; opacity: ${isHovered ? "1" : "0"}; transform: ${isHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
              },
              [text('arrow_forward')]
          )
        ]
    );
  }

  Component _buildGridLink(String title, String link, bool isHovered, void Function(bool) onHover) {
    return a(
        href: link,
        events: {
          'mouseenter': (e) => onHover(true),
          'mouseleave': (e) => onHover(false),
        },
        attributes: {
          'style': 'display: flex; align-items: center; text-decoration: none; cursor: pointer; width: fit-content;'
        },
        [
          span(
              attributes: {'style': 'font-size: 17px; font-weight: 400; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease;'},
              [text(title)]
          ),
          span(
              classes: 'material-icons-outlined',
              attributes: {
                'style': 'color: #1A3BB2; font-size: 18px; margin-left: 8px; opacity: ${isHovered ? "1" : "0"}; transform: ${isHovered ? "translateX(0)" : "translateX(-10px)"}; transition: all 0.3s ease;'
              },
              [text('arrow_forward')]
          )
        ]
    );
  }

  Component _buildSimpleLink(String title, String link, bool isHovered, void Function(bool) onHover) {
    return a(
        href: link,
        events: {
          'mouseenter': (e) => onHover(true),
          'mouseleave': (e) => onHover(false),
        },
        attributes: {
          'style': 'font-size: 16px; text-decoration: none; font-weight: 400; color: ${isHovered ? "#1A3BB2" : "#1B1D24"}; transition: color 0.2s ease; cursor: pointer; width: fit-content;'
        },
        [text(title)]
    );
  }
}