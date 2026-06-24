import 'package:flutter/material.dart';
import '../../auth/views/driver_login_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const Color _accent = Color(0xFFEF5A28);

  final List<_OnboardData> _pages = const [
    _OnboardData(
      image: 'assets/onboarding/IMP.jpeg',
      alignment: Alignment.center,
      title: 'طلبات منتقاة \nبعناية',
      subtitle: 'تصل إليك عندما تكون جاهزًا للتنفيذ.',
    ),
    _OnboardData(
      image: 'assets/onboarding/IMP4.jpeg',
      alignment: Alignment.centerLeft,
      title: 'منصة تشغيل \nلا مجرد تطبيق',
      subtitle: 'نظام ذكي يربطك بطلبات موثوقة ضمن بيئة منظمة.',
    ),
  ];

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DriverLoginView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.ltr, // السوايب بس
        child: PageView.builder(
          controller: _controller,
          itemCount: _pages.length,
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemBuilder: (_, index) {
            final page = _pages[index];

            return Stack(
              children: [
                /// ================= IMAGE =================
                Positioned.fill(
                  child: Image.asset(
                    page.image,
                    fit: BoxFit.cover,
                    alignment: page.alignment,
                  ),
                ),

                /// ================= DARK OVERLAY =================
                Container(
                  color: Colors.black.withOpacity(0.1),
                ),

                /// ================= CONTENT =================
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Spacer(),

                        /// ===== TITLE =====
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: Text(
                            page.title,
                            key: ValueKey(page.title),
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              height: 1.1,
                              fontFamily: 'Cairo',
                              shadows: [
                                Shadow(
                                  blurRadius: 12,
                                  color: Colors.black54,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// ===== SUBTITLE =====
                        Text(
                          page.subtitle,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            height: 1.7,
                            fontFamily: 'Cairo',
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.black45,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 48),

                        /// ===== BUTTONS =====
                        Row(
                          children: [
                            /// SKIP
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 12),
                                backgroundColor:
                                Colors.white.withOpacity(0.08),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: BorderSide(
                                    color: Colors.white.withOpacity(0.4),
                                  ),
                                ),
                              ),
                              onPressed: _finish,
                              child: const Text(
                                'تخطي',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),

                            const Spacer(),

                            /// NEXT / START
                            GestureDetector(
                              onTap: _next,
                              child: AnimatedContainer(
                                duration:
                                const Duration(milliseconds: 250),
                                height: 50,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 28),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black38,
                                      blurRadius: 16,
                                      offset: Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    _currentPage ==
                                        _pages.length - 1
                                        ? 'ابدأ الآن'
                                        : 'التالي',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 26),

                        /// ===== DOTS =====
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _pages.length,
                                (i) => AnimatedContainer(
                              duration:
                              const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentPage == i ? 22 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _currentPage == i
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.35),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// ================= MODEL =================
class _OnboardData {
  final String image;
  final Alignment alignment;
  final String title;
  final String subtitle;

  const _OnboardData({
    required this.image,
    required this.alignment,
    required this.title,
    required this.subtitle,
  });
}
