import 'dart:ui';
import 'package:flutter/material.dart';

class GlassDropdown<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final String? hintText;
  final IconData? prefixIcon;
  final void Function(T?)? onChanged;
  final String Function(T) itemLabel;

  const GlassDropdown({
    super.key,
    this.value,
    required this.items,
    this.hintText,
    this.prefixIcon,
    this.onChanged,
    required this.itemLabel,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              hint: Row(
                children: [
                  if (prefixIcon != null) ...[
                    Icon(
                      prefixIcon,
                      color: Colors.white.withValues(alpha: 0.7),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Text(
                    hintText ?? 'Select',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.white.withValues(alpha: 0.7),
              ),
              dropdownColor: const Color(0xFF1a1a2e),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              items: items.map((item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Row(
                    children: [
                      if (prefixIcon != null) ...[
                        Icon(
                          prefixIcon,
                          color: Colors.white.withValues(alpha: 0.7),
                          size: 22,
                        ),
                        const SizedBox(width: 12),
                      ],
                      Text(itemLabel(item)),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ),
    );
  }
}
