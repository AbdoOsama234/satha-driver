import 'package:flutter/material.dart';
import 'custom_text.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    required this.text,
    this.onTap,
    this.size,
    required this.width,
    this.height = 55,
    this.iconImage,
    this.color,
    this.textAlignment = TextAlign.center,
    this.isLoading = false,
  });

  final String text;
  final Function()? onTap;
  final double? size;
  final double width;
  final double height;
  final String? iconImage;
  final Color? color;
  final TextAlign textAlignment;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onTap == null || isLoading;

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: isDisabled
            ? Colors.grey.shade700
            : color ?? Colors.red.shade900,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: isDisabled ? null : onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Stack(
              alignment: Alignment.center,
              children: [

                /// TEXT
                if (!isLoading)
                  Align(
                    alignment: textAlignment == TextAlign.left
                        ? Alignment.centerLeft
                        : textAlignment == TextAlign.right
                        ? Alignment.centerRight
                        : Alignment.center,
                    child: CustomText(
                      text: text,
                      color: Colors.white,
                      weight: FontWeight.bold,
                      size: size ?? 16,
                    ),
                  ),

                /// LOADING
                if (isLoading)
                  const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  ),

                /// ICON
                if (iconImage != null && !isLoading)
                  Positioned(
                    right: 0,
                    child: Image.asset(
                      iconImage!,
                      width: 18,
                      height: 18,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}