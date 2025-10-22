import 'package:flutter/material.dart';
import '../controllers/base_controller.dart';

abstract class BaseUILogic {
  final BaseController controller;

  BaseUILogic({required this.controller});

  /// Initialize UI Logic
  void init();

  /// Get the screen widget
  Widget getScreen();

  /// Handle UI-specific logic
  void handleUIAction(String action, {dynamic data});

  /// Update UI state
  void updateUI();

  /// Get UI-specific data
  Map<String, dynamic> getUIData();

  /// Set UI-specific data
  void setUIData(String key, dynamic value);

  /// Dispose UI Logic
  void dispose();
}
