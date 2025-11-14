import 'package:flutter/material.dart';

// Create a route observer that we'll use to detect navigation events
class AppRouteObserver extends NavigatorObserver {
  final Function onPop;
  
  AppRouteObserver(this.onPop);
  
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    onPop();
    super.didPop(route, previousRoute);
  }
}