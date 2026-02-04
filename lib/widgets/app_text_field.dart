import 'package:contact/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextField{
  String errorMessage;
  final String hintText;
  final TextEditingController control;
  final ValueChanged<String> onchanged;

  AppTextField({
    required this.hintText,
    required this.control,
    required this.onchanged,
    this.errorMessage = "",
  });

  TextField createTextField() {
    return TextField(
      controller: control,
      cursorColor: AppColors.gold,
      style: TextStyle(fontSize: 16, color: AppColors.lightBlue),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: AppColors.lightBlue, fontSize: 16),
        contentPadding: EdgeInsets.all(16),
        filled: true,
        fillColor: AppColors.darkBlue,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        errorText: errorMessage.isNotEmpty? errorMessage : null,
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.red, width: 2),
        )
      ),
      onChanged: onchanged,
    );
  }
}