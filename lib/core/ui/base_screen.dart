import 'package:flutter/material.dart';
import '../controllers/base_controller.dart';
import '../ui/base_ui_logic.dart';

abstract class BaseScreen extends StatefulWidget {
  final BaseController controller;
  final BaseUILogic uiLogic;

  const BaseScreen({
    super.key,
    required this.controller,
    required this.uiLogic,
  });

  @override
  State<BaseScreen> createState() => BaseScreenState();

  /// Initialize screen properties - override in child classes
  void initIt(BaseScreenState state) {
    // Override this method to set scaffold properties
  }

  /// Override this method to build your screen body
  Widget buildBody(BuildContext context);
}

class BaseScreenState extends State<BaseScreen> {
  // Scaffold properties
  String? _appBarTitle;
  Color? _backgroundColor;
  Color? _appBarBackgroundColor;
  Color? _appBarForegroundColor;
  List<Widget>? _appBarActions;
  Widget? _floatingActionButton;
  Widget? _bottomNavigationBar;
  bool _showAppBar = true;
  bool _centerTitle = true;

  @override
  void initState() {
    super.initState();
    // Initialize screen properties
    widget.initIt(this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _showAppBar ? _buildAppBar() : null,
      backgroundColor: _backgroundColor,
      body: widget.buildBody(context),
      floatingActionButton: _floatingActionButton,
      bottomNavigationBar: _bottomNavigationBar,
    );
  }

  /// Build the app bar
  PreferredSizeWidget? _buildAppBar() {
    if (!_showAppBar) return null;

    return AppBar(
      title: _appBarTitle != null ? Text(_appBarTitle!) : null,
      backgroundColor: _appBarBackgroundColor,
      foregroundColor: _appBarForegroundColor,
      centerTitle: _centerTitle,
      actions: _appBarActions,
    );
  }

  // Helper methods to configure scaffold properties
  void setAppBarTitle(String title) {
    setState(() {
      _appBarTitle = title;
    });
  }

  void setBackgroundColor(Color color) {
    setState(() {
      _backgroundColor = color;
    });
  }

  void setAppBarBackgroundColor(Color color) {
    setState(() {
      _appBarBackgroundColor = color;
    });
  }

  void setAppBarForegroundColor(Color color) {
    setState(() {
      _appBarForegroundColor = color;
    });
  }

  void setAppBarActions(List<Widget> actions) {
    setState(() {
      _appBarActions = actions;
    });
  }

  void setFloatingActionButton(Widget fab) {
    setState(() {
      _floatingActionButton = fab;
    });
  }

  void setBottomNavigationBar(Widget bottomNav) {
    setState(() {
      _bottomNavigationBar = bottomNav;
    });
  }

  void setShowAppBar(bool show) {
    setState(() {
      _showAppBar = show;
    });
  }

  void setCenterTitle(bool center) {
    setState(() {
      _centerTitle = center;
    });
  }
}
