import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextfilled extends StatefulWidget {
  const CustomTextfilled({
    this.hintText,
    this.title,
    this.prefixIconPath,
    this.controller,
    this.validator,
    super.key,
    this.isPassword = false,
    this.borderColor,
    this.iconColor,
    this.textStyle,
    this.maxLines = 1,
  });
  final String? title;
  final String? hintText;
  final String? prefixIconPath;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final Color? borderColor;
  final Color? iconColor;
  final TextStyle? textStyle;
  final int? maxLines;
  @override
  State<CustomTextfilled> createState() => _CustomTextfilledState();
}

class _CustomTextfilledState extends State<CustomTextfilled> {
  late bool isPassword = widget.isPassword;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Text(widget.title!, style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 8),
        TextFormField(
          maxLines: widget.maxLines,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: isPassword,
          controller: widget.controller,
          validator: widget.validator,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle:
                widget.textStyle ?? Theme.of(context).textTheme.titleMedium,
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                    icon: Icon(
                      isPassword ? Icons.visibility_off : Icons.remove_red_eye,
                    ),
                  )
                : null,
            prefixIcon: widget.prefixIconPath != null
                ? Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SvgPicture.asset(
                      widget.prefixIconPath!,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        widget.iconColor ?? Theme.of(context).hintColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : null,
            border: _getBorderStyle(),
            enabledBorder: _getBorderStyle(),
            errorBorder: _getBorderStyle().copyWith(
              borderSide: const BorderSide(color: AppColors.errorColor),
            ),
            focusedBorder: _getBorderStyle(),
            disabledBorder: _getBorderStyle(),
            focusedErrorBorder: _getBorderStyle(),
          ),
        ),
      ],
    );
  }

  InputBorder _getBorderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: widget.borderColor ?? Theme.of(context).shadowColor,
      ),
    );
  }
}
