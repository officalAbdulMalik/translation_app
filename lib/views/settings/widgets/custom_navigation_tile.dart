import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/styles.dart';

class CustomNavigationTile extends StatelessWidget {
  final String title;
  final String iconAsset;
  final VoidCallback onTap;
  final Color? textColor;
  final String icon;

  const CustomNavigationTile({
    Key? key,
    required this.title,
    required this.iconAsset,
    required this.textColor,
    required this.onTap,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: size.height * 0.08,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onPrimary, // Use theme colors
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Image.asset(
              iconAsset,
              height: 40,
              width: 60,
            ),
            Text(
              title,
              style: titleMedium(context).copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
            const Spacer(),
            Image.asset(
              icon,
              height: 50,
              width: 60,
            ),
          ],
        ),
      ),
    );
  }
}
