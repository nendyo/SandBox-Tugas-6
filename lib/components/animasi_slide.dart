import 'package:material_ui/material_ui.dart';

/// Rute transisi Slide (geser dari kanan ke posisi normal).
Route<T> routeAnimasiSlide<T>(
  Widget halamanTujuan, {
  Duration duration = const Duration(milliseconds: 500),
  Offset begin = const Offset(1.0, 0.0),
  Curve curve = Curves.easeInOutCubic,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    pageBuilder: (context, animation, secondaryAnimation) => halamanTujuan,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const end = Offset.zero;
      final tween = Tween<Offset>(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

/// Rute transisi Slide (geser dari kiri ke kanan / posisi normal).
Route<T> routeAnimasiSlideDariKiri<T>(
  Widget halamanTujuan, {
  Duration duration = const Duration(milliseconds: 500),
  Curve curve = Curves.easeInOutCubic,
}) {
  return routeAnimasiSlide<T>(
    halamanTujuan,
    duration: duration,
    begin: const Offset(-1.0, 0.0),
    curve: curve,
  );
}

/// Rute transisi Fade + Scale (muncul transparan sambil membesar halus).
Route<T> routeAnimasiFadeScale<T>(
  Widget halamanTujuan, {
  Duration duration = const Duration(milliseconds: 450),
  double beginScale = 0.85,
  Curve curve = Curves.easeOutBack,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    pageBuilder: (context, animation, secondaryAnimation) => halamanTujuan,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);
      final scaleAnimation = Tween<double>(
        begin: beginScale,
        end: 1.0,
      ).animate(curvedAnimation);

      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: scaleAnimation, child: child),
      );
    },
  );
}
