import 'package:flutter/material.dart';

class LedIndicator extends StatelessWidget {
  const LedIndicator({
    required this.isOn,
    super.key,
  });

  final bool isOn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration:
              const Duration(milliseconds: 300),
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOn
                ? Colors.amber
                : Colors.grey.shade300,
            boxShadow: isOn
                ? [
                    BoxShadow(
                      color: Colors.amber.withValues(
                        alpha: 0.5,
                      ),
                      blurRadius: 35,
                      spreadRadius: 10,
                    ),
                  ]
                : null,
          ),
          child: Icon(
            isOn
                ? Icons.lightbulb
                : Icons.lightbulb_outline,
            size: 75,
            color: isOn
                ? Colors.white
                : Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          isOn
              ? 'اللمبة تعمل'
              : 'اللمبة متوقفة',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}