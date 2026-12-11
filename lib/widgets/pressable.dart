import 'package:flutter/material.dart';

/// غلاف يمنح إحساسًا لمسيًا راقيًا: تصغير طفيف للعنصر أثناء الضغط ثم عودته
/// بسلاسة عند الإفلات. يُستخدم حول البطاقات القابلة للنقر لإضافة "حياة" خفيفة
/// دون تغيير أي لون أو تخطيط.
///
/// يعتمد على [Listener] (أحداث المؤشر الخام) بدل [GestureDetector] حتى لا
/// يتنازع مع أي [InkWell] داخلي على التعرّف على النقرة — فيبقى التموّج
/// والتنقل الأصليان كما هما، ونضيف فقط تأثير التصغير البصري.
class Pressable extends StatefulWidget {
  final Widget child;

  /// مقدار التصغير عند الضغط (0.97 = تصغير 3%).
  final double pressedScale;
  final Duration duration;

  const Pressable({
    super.key,
    required this.child,
    this.pressedScale = 0.97,
    this.duration = const Duration(milliseconds: 110),
  });

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value && mounted) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: widget.duration,
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
