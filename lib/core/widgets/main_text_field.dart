import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/my_color.dart';
import '../extensions/context_extensions.dart';
import '../extensions/widget_extensions.dart';

class MainTextField extends StatefulWidget {
  const MainTextField({
    super.key,
    this.hintTextStyle,
    this.borderColor,
    this.onChanged,
    this.prefixIcon,
    this.inputFormatter,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.isPassword = false,
    this.enabled = true,
    this.autoFocus = false,
    this.error = false,
    this.smallSuffixIcon = false,
    this.borderRadius,
    this.maxLines = 1,
    this.hintColor,
    this.width,
    this.height,
    this.label,
    this.fillColor,
    this.hint,
    this.onSubmitted,
    this.controller,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.contentPadding,
    this.textAlign = TextAlign.start,
    this.hasDropDown = false,
    this.hintSize,
    this.readOnly = false,
    this.text,
    this.hasPoint = false,
    this.code,
    this.countryCode,
  });

  final ValueNotifier<String>? code;
  final ValueNotifier<String>? countryCode;
  final bool? hasDropDown;
  final String? text;
  final TextInputFormatter? inputFormatter;
  final TextInputAction textInputAction;
  final Color? borderColor;
  final Function(String)? onSubmitted;
  final double? width;
  final double? height;
  final String? hint;
  final Color? hintColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool isPassword;
  final bool enabled, readOnly;
  final bool autoFocus;
  final bool smallSuffixIcon;
  final bool error;
  final int? maxLines;
  final BorderRadius? borderRadius;
  final Color? fillColor;
  final Function(String)? onChanged;
  final String? label;
  final AutovalidateMode? autovalidateMode;
  final EdgeInsetsGeometry? contentPadding;
  final TextAlign textAlign;
  final TextStyle? hintTextStyle;
  final double? hintSize;
  final bool hasPoint;

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField>
    with WidgetsBindingObserver {
  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addObserver(this);
    super.didChangeDependencies();
  }

  final ValueNotifier<bool> _obscure = ValueNotifier(false);

  @override
  void initState() {
    _obscure.value = widget.isPassword;
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final defaultFillColor = Theme.of(context).inputDecorationTheme.fillColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1E293B)
            : MyColor.inputFill);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.text != null)
          Text(
            widget.text!,
            style: context.textTheme.bodyLarge?.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: onSurface,
            ),
          ),
        if (widget.text != null) 7.verticalSpace,
        ValueListenableBuilder(
          valueListenable: _obscure,
          builder: (context, obsecureValue, _) {
            return TextFormField(
              onTapOutside: (s) {
                FocusScope.of(context).unfocus();
              },
              style: TextStyle(
                color: widget.enabled
                    ? onSurface
                    : onSurface.withValues(alpha: 0.5),
                fontWeight: FontWeight.w500,
                fontSize: 15.sp,
              ),
              controller: widget.controller,
              validator: widget.validator,
              onFieldSubmitted: widget.onSubmitted,
              textInputAction: widget.textInputAction,
              cursorColor: MyColor.accentBlue,
              enabled: widget.enabled,
              readOnly: widget.readOnly,
              inputFormatters: widget.inputFormatter != null
                  ? [widget.inputFormatter!]
                  : widget.keyboardType == TextInputType.number
                      ? !widget.hasPoint
                          ? [FilteringTextInputFormatter.digitsOnly]
                          : [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d+\.?\d{0,2}'),
                              ),
                            ]
                      : null,
              keyboardType: widget.keyboardType,
              maxLines: widget.maxLines,
              onChanged: widget.onChanged,
              autofocus: widget.autoFocus,
              obscureText: widget.isPassword && obsecureValue,
              enableSuggestions: !widget.isPassword,
              autocorrect: !widget.isPassword,
              autovalidateMode: widget.autovalidateMode,
              textAlign: widget.textAlign,
              obscuringCharacter: '*',
              decoration: InputDecoration(
                contentPadding: widget.contentPadding ??
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: widget.label == null
                    ? null
                    : Text(
                        widget.label!,
                        style: TextStyle(
                          color: MyColor.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                filled: true,
                hintText: widget.hint,
                labelStyle: widget.hintTextStyle ??
                    TextStyle(
                      color: MyColor.textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                fillColor: widget.fillColor ?? defaultFillColor,
                hintStyle: widget.hintTextStyle ??
                    TextStyle(
                      color: MyColor.textSecondary,
                      fontWeight: FontWeight.w400,
                      fontSize: widget.hintSize ?? 14.sp,
                    ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? BorderRadius.circular(14.r),
                  borderSide: BorderSide(
                    color: widget.borderColor ??
                        Theme.of(context).dividerColor.withValues(alpha: 0.2),
                  ),
                ),
                errorStyle: context.textTheme.labelSmall
                    ?.copyWith(color: context.theme.colorScheme.error),
                disabledBorder: OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? BorderRadius.circular(14.r),
                  borderSide: BorderSide(
                    color: widget.error
                        ? context.theme.colorScheme.error
                        : widget.borderColor ??
                            Theme.of(context).dividerColor.withValues(alpha: 0.2),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? BorderRadius.circular(14.r),
                  borderSide: BorderSide(
                    color: widget.borderColor ?? MyColor.accentBlue,
                    width: 1.5,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? BorderRadius.circular(14.r),
                  borderSide: BorderSide(
                    color: widget.borderColor ?? Theme.of(context).dividerColor,
                  ),
                ),
                prefixIcon: widget.prefixIcon,
                prefixIconConstraints: widget.smallSuffixIcon
                    ? BoxConstraints(maxWidth: .15.sw)
                    : null,
                suffixIcon: widget.isPassword
                    ? Icon(
                        !obsecureValue
                            ? Icons.visibility_rounded
                            : Icons.visibility_off_rounded,
                        color: onSurface.withValues(alpha: 0.6),
                      )
                        .animate(key: UniqueKey())
                        .animationSwitch()
                        .onTap(() {
                        _obscure.value = !obsecureValue;
                      })
                    : widget.suffixIcon,
                suffixIconConstraints: widget.smallSuffixIcon
                    ? BoxConstraints(maxWidth: .15.sw)
                    : null,
              ),
            );
          },
        ),
      ],
    );
  }
}
