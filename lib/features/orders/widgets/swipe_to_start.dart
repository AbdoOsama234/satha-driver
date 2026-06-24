import 'package:flutter/material.dart';

class SwipeToStart extends StatefulWidget {
  final VoidCallback onComplete;
  final String text;

  const SwipeToStart({
    super.key,
    required this.onComplete,
    required this.text,
  });

  @override
  State<SwipeToStart> createState() => _SwipeToStartState();
}

class _SwipeToStartState extends State<SwipeToStart> {
  double progress = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (d) {
        setState(() {
          progress += d.delta.dx / 260;
          progress = progress.clamp(0, 1);
        });

        if (progress == 1) widget.onComplete();
      },
      onHorizontalDragEnd: (_) {
        if (progress < 1) setState(() => progress = 0);
      },
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: Colors.white.withOpacity(0.08),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
              ),
            ),
            Center(
              child: Text(
                widget.text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
