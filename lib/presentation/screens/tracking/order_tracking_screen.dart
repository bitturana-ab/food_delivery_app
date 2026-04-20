// lib/presentation/screens/tracking/order_tracking_screen.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/app_router.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen>
    with TickerProviderStateMixin {
  int _currentStep = 0;
  late Timer _timer;
  late AnimationController _pulseController;
  late AnimationController _riderController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _riderAnimation;

  final List<_TrackingStep> _steps = [
    _TrackingStep(
      icon: Icons.check_circle_rounded,
      title: 'Order Confirmed',
      subtitle: 'Your order has been confirmed',
      color: AppColors.secondary,
    ),
    _TrackingStep(
      icon: Icons.delivery_dining_rounded,
      title: 'Food is on the Way',
      subtitle: 'Our rider is on the way to you',
      color: AppColors.accent,
    ),
    _TrackingStep(
      icon: Icons.home_rounded,
      title: 'Delivered',
      subtitle: 'Enjoy your meal!',
      color: AppColors.secondary,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startTracking();
  }

  void _setupAnimations() {
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _riderController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _riderAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _riderController, curve: Curves.linear),
    );
  }

  void _startTracking() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentStep < 2) {
        setState(() => _currentStep++);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pulseController.dispose();
    _riderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
        title: const Text('Order Tracking'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Map Placeholder (replace with Google Maps in production)
            _buildMapSection(),
            const SizedBox(height: 16),
            // Delivery Partner Card
            _buildDeliveryPartnerCard(),
            const SizedBox(height: 16),
            // Tracking Steps
            _buildTrackingSteps(),
            const SizedBox(height: 16),
            // Order Details
            _buildOrderDetails(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMapSection() {
    return Container(
      height: 280,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Map background (placeholder - replace with GoogleMap widget)
            Container(
              color: const Color(0xFFE8F0E9),
              child: CustomPaint(
                painter: _MapPainter(),
                child: Container(),
              ),
            ),
            // Rider marker animated
            AnimatedBuilder(
              animation: _riderAnimation,
              builder: (context, child) {
                final progress = _riderAnimation.value;
                final x = 80 + (MediaQuery.of(context).size.width - 160) * progress * 0.5;
                final y = 140 - 40 * progress;
                return Positioned(
                  left: x,
                  top: y,
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, _) => Transform.scale(
                          scale: _pulseAnimation.value,
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.4),
                                  blurRadius: 12,
                                  spreadRadius: 4,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.delivery_dining_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            // Destination marker
            Positioned(
              right: 60,
              top: 80,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.home_rounded,
                            color: AppColors.primary, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Your Home',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 12,
                    color: AppColors.primary,
                  ),
                  const Icon(Icons.location_on,
                      color: AppColors.primary, size: 28),
                ],
              ),
            ),
            // ETA chip
            Positioned(
              top: 16,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Text(
                    _currentStep == 2
                        ? '🎉 Order Delivered!'
                        : '🕐 Arriving in ${8 - _currentStep * 3} mins',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryPartnerCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rider avatar
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: const NetworkImage(
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
                ),
                backgroundColor: AppColors.primary.withOpacity(0.1),
                onBackgroundImageError: (_, __) {},
                child: const Icon(Icons.person, color: AppColors.primary),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                    border: Border.fromBorderSide(
                      BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('John Kumar', style: AppTextStyles.subtitle),
                const Text('Delivery Partner',
                    style: AppTextStyles.caption),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: AppColors.star, size: 14),
                    const SizedBox(width: 2),
                    const Text('4.9 · ',
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          color: AppColors.textSecondary,
                        )),
                    Text(
                      _currentStep == 2
                          ? 'Delivered!'
                          : 'Arriving in ${8 - _currentStep * 3} mins',
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        color: _currentStep == 2
                            ? AppColors.secondary
                            : AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Contact buttons
          Row(
            children: [
              _ContactButton(
                icon: Icons.message_rounded,
                onTap: () {},
              ),
              const SizedBox(width: 8),
              _ContactButton(
                icon: Icons.phone_rounded,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingSteps() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Status', style: AppTextStyles.heading3),
          const SizedBox(height: 20),
          ...List.generate(_steps.length, (index) {
            final step = _steps[index];
            final isDone = index <= _currentStep;
            final isActive = index == _currentStep;
            return _TrackingStepWidget(
              step: step,
              isDone: isDone,
              isActive: isActive,
              isLast: index == _steps.length - 1,
              pulseController: isActive ? _pulseController : null,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildOrderDetails() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Details', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _DetailRow(label: 'Order ID', value: '#FD2024001'),
          _DetailRow(label: 'Restaurant', value: 'Spice Villa'),
          _DetailRow(label: 'Payment', value: 'Cash on Delivery'),
          _DetailRow(label: 'Total', value: '\$17.49'),
          if (_currentStep == 2) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            const Text('Rate Your Experience',
                style: AppTextStyles.subtitle),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => GestureDetector(
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      Icons.star_rounded,
                      color: AppColors.star,
                      size: 36,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Rate & Go Home',
                    style: AppTextStyles.button),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TrackingStep {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _TrackingStep({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });
}

class _TrackingStepWidget extends StatelessWidget {
  final _TrackingStep step;
  final bool isDone;
  final bool isActive;
  final bool isLast;
  final AnimationController? pulseController;

  const _TrackingStepWidget({
    required this.step,
    required this.isDone,
    required this.isActive,
    required this.isLast,
    this.pulseController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            AnimatedBuilder(
              animation: pulseController ?? const AlwaysStoppedAnimation(0),
              builder: (context, child) {
                final scale = pulseController != null
                    ? 0.9 +
                        0.1 *
                            (pulseController!.value)
                    : 1.0;
                return Transform.scale(
                  scale: isActive ? scale : 1.0,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isDone ? step.color : AppColors.divider,
                      shape: BoxShape.circle,
                      boxShadow: isDone
                          ? [
                              BoxShadow(
                                color: step.color.withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ]
                          : null,
                    ),
                    child: Icon(
                      step.icon,
                      color: isDone ? Colors.white : AppColors.textHint,
                      size: 22,
                    ),
                  ),
                );
              },
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  gradient: isDone
                      ? LinearGradient(
                          colors: [step.color, step.color.withOpacity(0.3)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        )
                      : null,
                  color: isDone ? null : AppColors.divider,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight:
                        isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isDone ? AppColors.textPrimary : AppColors.textHint,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDone
                        ? AppColors.textSecondary
                        : AppColors.textHint,
                    fontFamily: 'Poppins',
                  ),
                ),
                if (!isLast) const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ContactButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// Simple map painter for demo
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke;

    // Draw road network
    paint
      ..color = Colors.white
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    // Horizontal roads
    canvas.drawLine(Offset(0, size.height * 0.3),
        Offset(size.width, size.height * 0.3), paint);
    canvas.drawLine(Offset(0, size.height * 0.6),
        Offset(size.width, size.height * 0.6), paint);
    canvas.drawLine(Offset(0, size.height * 0.85),
        Offset(size.width, size.height * 0.85), paint);

    // Vertical roads
    canvas.drawLine(Offset(size.width * 0.2, 0),
        Offset(size.width * 0.2, size.height), paint);
    canvas.drawLine(Offset(size.width * 0.5, 0),
        Offset(size.width * 0.5, size.height), paint);
    canvas.drawLine(Offset(size.width * 0.8, 0),
        Offset(size.width * 0.8, size.height), paint);

    // Draw buildings
    paint
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFD4E8D5);

    final buildings = [
      Rect.fromLTWH(size.width * 0.22, size.height * 0.05, 80, 60),
      Rect.fromLTWH(size.width * 0.52, size.height * 0.05, 100, 50),
      Rect.fromLTWH(size.width * 0.05, size.height * 0.32, 70, 55),
      Rect.fromLTWH(size.width * 0.22, size.height * 0.32, 90, 55),
      Rect.fromLTWH(size.width * 0.52, size.height * 0.32, 85, 55),
      Rect.fromLTWH(size.width * 0.82, size.height * 0.32, 70, 55),
      Rect.fromLTWH(size.width * 0.05, size.height * 0.62, 75, 50),
      Rect.fromLTWH(size.width * 0.52, size.height * 0.62, 95, 50),
    ];

    for (final rect in buildings) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(4)),
        paint,
      );
    }

    // Delivery route
    paint
      ..style = PaintingStyle.stroke
      ..color = AppColors.primary.withOpacity(0.7)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.6);
    path.lineTo(size.width * 0.2, size.height * 0.6);
    path.lineTo(size.width * 0.2, size.height * 0.3);
    path.lineTo(size.width * 0.8, size.height * 0.3);
    path.lineTo(size.width * 0.8, size.height * 0.15);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
