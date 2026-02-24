import 'package:flutter/material.dart';

class PriceText extends StatelessWidget {
  final int price;
  final TextStyle? style;

  const PriceText({
    super.key,
    required this.price,
    this.style,
  });

  String _formatRupiah(int value) {
    final s = value.toString();
    final buffer = StringBuffer();
    int count = 0;

    for (int i = s.length - 1; i >= 0; i--) {
      buffer.write(s[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write('.');
      }
    }

    return buffer.toString().split('').reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      "Rp ${_formatRupiah(price)}",
      style: style ??
          theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w900,
            color: theme.colorScheme.primary,
          ),
    );
  }
}
