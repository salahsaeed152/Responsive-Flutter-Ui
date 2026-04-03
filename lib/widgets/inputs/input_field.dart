import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/helper/localization_helper.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/utils/functions/functions.dart';

import '../../core/theme/utils/app_colors.dart';
import '../../core/theme/utils/typography.dart';

class InputField extends StatefulWidget {
  const InputField({
    super.key,
    this.hint,
    this.validator,
    this.onChanged,
    this.controller,
    this.maxLines,
    required this.label,
    this.inputType = TextInputType.text,
    this.suffixIcon,
    this.onTap,
    this.enabled = true,
    this.prefixIcon,
    this.maxLength,
    this.inputAction,
    this.decoration,
    this.focusNode,
    this.textStyle,
    this.initialValue,
    this.inputFormatters,
    this.fillColor,
    this.textDirection,
    this.readOnly = false,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
  });

  final String? hint;

  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final int? maxLines;
  final int? maxLength;

  final Widget? suffixIcon;

  final Widget? prefixIcon;
  final bool enabled;
  final TextInputAction? inputAction;
  final InputDecoration? decoration;
  final FocusNode? focusNode;
  final TextStyle? textStyle; // Add this line
  final List<TextInputFormatter>? inputFormatters;

  final String label;
  final String? initialValue;
  final Color? fillColor;

  final TextInputType inputType;
  final void Function()? onTap;
  final TextDirection? textDirection;
  final bool readOnly;
  final AutovalidateMode autoValidateMode;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool filled = true;
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onTap,
      controller: widget.controller,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      autovalidateMode: widget.autoValidateMode,
      textInputAction: widget.inputAction ?? TextInputAction.next,
      textDirection:
          widget.textDirection ??
          (isRTL(context) ? TextDirection.rtl : TextDirection.ltr),
      keyboardType: widget.inputType,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      maxLength: widget.maxLength,
      style: AppTextStyle.bodyLarge.copyWith(
        fontSize: context.isTablet ? FontSizes.f10 : FontSizes.f14,
        fontWeight: FontWeight.w400,
      ),
      decoration: widget.decoration ?? getCustomInputField(),
      onTapOutside: (event) {
        /// To Hide Keyboard
        closeKeyboard();
      },
      validator: widget.validator,
      onChanged: (value) {
        if (widget.onChanged != null) {
          widget.onChanged!.call(value);
        }
      },
      maxLines: widget.maxLines ?? 1,
      obscureText: widget.inputType == TextInputType.visiblePassword
          ? obscureText
          : false,
      inputFormatters:
          widget.inputFormatters ?? getInputFormatters(widget.inputType),
    );
  }

  InputDecoration getCustomInputField() {
    // final isArabic = LanguageCubit.of(context).isArabic;
    return InputDecoration(
      enabled: widget.enabled,
      alignLabelWithHint: false,

      floatingLabelBehavior: FloatingLabelBehavior.always,
      labelStyle: AppTextStyle.bodyLarge.copyWith(
        fontSize: context.isTablet ? FontSizes.f10 : FontSizes.f14,
        fontWeight: FontWeight.w400,
      ),
      floatingLabelAlignment: FloatingLabelAlignment.start,
      floatingLabelStyle: AppTextStyle.bodyLarge.copyWith(
        fontSize: context.isTablet ? FontSizes.f10 : FontSizes.f14,
        fontWeight: FontWeight.w400,
      ),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: MyAppColors.grey),
      ),
      labelText: '${widget.label}*',
      suffixIconConstraints: const BoxConstraints(),
      fillColor: widget.enabled ? widget.fillColor : null,
      counterText: '', // hide max length counter from bottom of TextField
      contentPadding: EdgeInsetsDirectional.fromSTEB(
        Sizes.s10.w,
        Sizes.s14.h,
        Sizes.s36.w,
        Sizes.s14.h,
      ),
      hintText: widget.hint ?? widget.label.toLowerCase(),
      filled: true,
      suffixIcon: (widget.suffixIcon != null)
          ? Padding(
              padding: EdgeInsetsDirectional.only(end: Sizes.s12.w),
              child: widget.suffixIcon,
            )
          : eyeIconPassword(),
      prefixIcon: widget.prefixIcon,
      isDense: false,
    );
  }

  List<TextInputFormatter>? getInputFormatters(TextInputType type) {
    List<TextInputFormatter>? filtering;
    switch (type) {
      case TextInputType.name:
      case TextInputType.datetime:
      case TextInputType.emailAddress:
      case TextInputType.visiblePassword:
        filtering = [FilteringTextInputFormatter.singleLineFormatter];
        break;
      case TextInputType.number:
      case TextInputType.phone:
        filtering = [
          FilteringTextInputFormatter.singleLineFormatter,
          FilteringTextInputFormatter.digitsOnly,
        ];

      case TextInputType.text:
        filtering = [];
        break;
    }
    return filtering;
  }

  Widget? eyeIconPassword() {
    if (widget.inputType == TextInputType.visiblePassword) {
      return IconButton(
        onPressed: () {
          obscureText = !obscureText;
          setState(() {});
        },
        icon: Icon(
          obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          size: Sizes.icon,
          color: MyAppColors.diamond,
        ),
      );
    }
    return null;
  }
}

class DateTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Allow backspace or deletion
    if (oldValue.text.length >= newValue.text.length) {
      return newValue;
    }

    final formatted = _addSeparators(newValue.text, '/');
    return newValue.copyWith(
      text: formatted,
      selection: updateCursorPosition(formatted),
    );
  }

  String _addSeparators(String value, String separator) {
    value = value.replaceAll(separator, '');
    String newString = '';

    // Validate and append month
    if (value.isNotEmpty) {
      newString += value[0];
    }
    if (value.length >= 2) {
      final month = int.tryParse(value.substring(0, 2));
      if (month == null || month < 1 || month > 12) {
        return value.substring(0, 1); // Invalid month, block second digit
      }
      newString += value[1];
      newString += separator;
    }

    // Validate and append day
    if (value.length >= 3) {
      newString += value[2];
    }
    if (value.length >= 4) {
      final day = int.tryParse(value.substring(2, 4));
      if (day == null || day < 1 || day > 31) {
        return newString; // Stop here if invalid day
      }
      newString += value[3];
      newString += separator;
    }

    // Append year
    for (int i = 4; i < value.length && i < 8; i++) {
      newString += value[i];
    }

    return newString;
  }

  TextSelection updateCursorPosition(String text) {
    return TextSelection.fromPosition(TextPosition(offset: text.length));
  }
}
