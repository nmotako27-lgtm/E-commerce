import 'package:flutter/material.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  int _currentPage = 0;
  final PageController _controller = PageController();

  final List<_BannerData> _banners = [
    _BannerData(
      title: 'Get Winter Discount',
      discount: '20% Off',
      subtitle: 'For Children',
      color: Color(0xFF6C5CE7),
      imagePath: 'assets/winter_kid.png', // replace with your asset
    ),
    _BannerData(
      title: 'Summer Sale',
      discount: '30% Off',
      subtitle: 'For Everyone',
      color: Color(0xFF00B894),
      imagePath: 'assets/summer_kid.png',
    ),
    _BannerData(
      title: 'Flash Deal',
      discount: '15% Off',
      subtitle: 'Limited Time',
      color: Color(0xFFE17055),
      imagePath: 'assets/flash_kid.png',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) => _BannerCard(data: _banners[index]),
          ),
        ),
        const SizedBox(height: 10),
        _PageIndicator(count: _banners.length, current: _currentPage),
      ],
    );
  }
}

// ── Banner Card ──────────────────────────────────────────────────────────────

class _BannerCard extends StatelessWidget {
  final _BannerData data;
  const _BannerCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: data.color,
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // ── Decorative circles ──
            Positioned(
              right: -20,
              top: -20,
              child: _Circle(size: 120, color: Colors.white),
            ),
            Positioned(
              right: 40,
              bottom: -30,
              child: _Circle(size: 90, color: Colors.white),
            ),

            // ── Text content ──
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    data.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.discount,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    data.subtitle,
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ],
              ),
            ),

            // ── Character image ──
            Positioned(
              right: 12,
              bottom: 0,
              child: SizedBox(
                height: 130,
                child: Image.asset(
                  data.imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox(width: 100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _PageIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF6C5CE7) : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;
  const _Circle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _BannerData {
  final String title, discount, subtitle, imagePath;
  final Color color;
  const _BannerData({
    required this.title,
    required this.discount,
    required this.subtitle,
    required this.color,
    required this.imagePath,
  });
}
