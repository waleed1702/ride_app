import 'package:ride_app/core/app_colors.dart';
import 'package:flutter/material.dart';

class TextFieldSetting {
  final TextEditingController controller;
  final String hintText;
  final double fontSize;
  final IconData? icon;
  final double? iconSize;
  final bool readOnly;
  final VoidCallback? onTap;
  ValueChanged<String>? onTextChanged; // 👈 Added

  /// Internal reactive enable/disable state
  final ValueNotifier<bool> _isEnabled = ValueNotifier<bool>(true);

  TextFieldSetting({
    required this.controller,
    this.hintText = '',
    this.fontSize = 14,
    this.icon,
    this.iconSize,
    this.readOnly = false,
    this.onTap,
    this.onTextChanged, // 👈 Added
    bool enabled = true, // 👈 Initial enabled/disabled state
  }) {
    _isEnabled.value = enabled;
  }

  /// Public getter & setter for enabling/disabling
  ValueNotifier<bool> get isEnabled => _isEnabled;

  void enable() => _isEnabled.value = true;
  void disable() => _isEnabled.value = false;
  bool get enabled => _isEnabled.value;
}

class CustomTextField extends StatelessWidget {
  final TextFieldSetting setting;

  const CustomTextField({
    super.key,
    required this.setting,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: setting.isEnabled,
      builder: (context, enabled, _) {
        return Opacity(
          opacity: enabled ? 1.0 : 0.6,
          child: TextField(
            controller: setting.controller,
            enabled: enabled,
            readOnly: setting.readOnly || !enabled,
            onTap: setting.onTap,
            onChanged: setting.onTextChanged, // 👈 Added here
            style: TextStyle(
              fontSize: setting.fontSize,
              color: enabled ? AppColors.textPrimary : AppColors.textSecondary,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.card,
              hintText: setting.hintText,
              hintStyle: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.7),
                fontSize: setting.fontSize,
              ),
              prefixIcon: setting.icon != null
                  ? Icon(
                      setting.icon,
                      size: setting.iconSize ?? 20,
                      color: AppColors.icon,
                    )
                  : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 2),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}
