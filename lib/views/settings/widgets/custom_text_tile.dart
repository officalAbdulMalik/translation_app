import 'package:flutter/material.dart';
import 'package:norsk_tolk/utils/colors.dart';
import 'package:norsk_tolk/utils/styles.dart';

class CustomTextTile extends StatelessWidget {
  final String title;
  final String trailingImageAsset;
  final VoidCallback? onTap;

  const CustomTextTile({
    Key? key,
    required this.title,
    required this.trailingImageAsset,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size.height * 0.1,
        width: size.width * 0.865,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onPrimary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: titleSmall(context).copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColorLight,
                ),
              ),
            ),
            Image.asset(
              trailingImageAsset,
              height: 50,
              width: 20,
            ),
          ],
        ),
      ),
    );
  }
}
