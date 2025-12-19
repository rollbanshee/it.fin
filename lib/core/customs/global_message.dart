import 'package:flutter/material.dart';
import '../router/go_router.dart';

class GlobalMessage {
  static OverlayEntry? _entry;

  static void success(
    String text, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _show(
      text,
      Colors.green,
      Icons.check_circle,
      duration,
    );
  }

  static void error(
    String text, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _show(
      text,
      Colors.red,
      Icons.error,
      duration,
    );
  }

  static void _show(
    String text,
    Color color,
    IconData icon,
    Duration duration,
  ) {
    _remove();

    final overlay = rootNavigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 60,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(blurRadius: 10, color: Colors.black26),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(_entry!);
    Future.delayed(duration, _remove);
  }

  static void _remove() {
    _entry?.remove();
    _entry = null;
  }
}
