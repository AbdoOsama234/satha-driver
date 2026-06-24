import 'package:flutter/material.dart';

import '../custom_txtfield.dart';

@Deprecated('Use CustomTextField from lib/custom_txtfield.dart')
class CustomTxtfield extends CustomTextField {
  const CustomTxtfield({
    super.key,
    required String hint,
    required bool isPassword,
    required TextEditingController controller,
  }) : super(
          controller: controller,
          hintText: hint,
          isPassword: isPassword,
        );
}
