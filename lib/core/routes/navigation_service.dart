import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'route_guard.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // Get current context
  static BuildContext? get currentContext => navigatorKey.currentContext;

  // Get current route
  static String? get currentRoute {
    final context = currentContext;
    if (context == null) return null;
    
    final route = ModalRoute.of(context);
    return route?.settings.name;
  }

  // Basic navigation methods
  static Future<T?> push<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      AppRoutes.logRouteChange(routeName, parameters: arguments as Map<String, dynamic>?);
      return await AppRoutes.push<T>(context, routeName, arguments: arguments);
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      AppRoutes.logRouteChange(routeName, parameters: arguments as Map<String, dynamic>?);
      return await AppRoutes.pushReplacement<T, TO>(
        context,
        routeName,
        arguments: arguments,
        result: result,
      );
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      AppRoutes.logRouteChange(routeName, parameters: arguments as Map<String, dynamic>?);
      return await AppRoutes.pushAndRemoveUntil<T>(
        context,
        routeName,
        arguments: arguments,
        predicate: predicate,
      );
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static void pop<T extends Object?>([T? result]) {
    final context = currentContext;
    if (context == null) return;

    try {
      AppRoutes.pop<T>(context, result);
    } catch (e) {
      _handleNavigationError(e, 'pop');
    }
  }

  static bool canPop() {
    final context = currentContext;
    if (context == null) return false;

    return AppRoutes.canPop(context);
  }

  // Guarded navigation methods
  static Future<T?> pushWithGuard<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      await RouteGuard.navigateWithGuard(
        context,
        routeName,
        arguments: arguments,
      );
      return null; // Return type for consistency
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static Future<T?> pushReplacementWithGuard<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      await RouteGuard.navigateWithGuard(
        context,
        routeName,
        arguments: arguments,
        replace: true,
      );
      return null; // Return type for consistency
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static Future<T?> pushAndRemoveUntilWithGuard<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      await RouteGuard.navigateWithGuard(
        context,
        routeName,
        arguments: arguments,
        clearStack: true,
      );
      return null; // Return type for consistency
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  // Specific navigation methods
  static Future<T?> pushChat<T extends Object?>({
    required String chatId,
    required String chatName,
    bool isGroup = false,
  }) async {
    return push<T>(
      AppRoutes.chat,
      arguments: {
        'chatId': chatId,
        'chatName': chatName,
        'isGroup': isGroup,
      },
    );
  }

  static Future<T?> pushProfile<T extends Object?>({
    String? userId,
  }) async {
    return push<T>(
      AppRoutes.profile,
      arguments: {
        'userId': userId,
      },
    );
  }

  static Future<T?> pushSettings<T extends Object?>() async {
    return push<T>(AppRoutes.settings);
  }

  static Future<T?> pushEditProfile<T extends Object?>() async {
    return push<T>(AppRoutes.editProfile);
  }

  static Future<T?> pushCreateChat<T extends Object?>() async {
    return push<T>(AppRoutes.createChat);
  }

  // Authentication navigation
  static Future<T?> pushLogin<T extends Object?>() async {
    return pushReplacement<T, T>(AppRoutes.login);
  }

  static Future<T?> pushRegister<T extends Object?>() async {
    return push<T>(AppRoutes.register);
  }

  static Future<T?> pushForgotPassword<T extends Object?>() async {
    return push<T>(AppRoutes.forgotPassword);
  }

  static Future<T?> pushOnboarding<T extends Object?>() async {
    return pushReplacement<T, T>(AppRoutes.onboarding);
  }

  // Main app navigation
  static Future<T?> pushChatList<T extends Object?>() async {
    return pushAndRemoveUntil<T>(
      AppRoutes.chatList,
      predicate: (route) => false,
    );
  }

  // Navigation with custom animations
  static Future<T?> pushWithFade<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      AppRoutes.logRouteChange(routeName, parameters: arguments as Map<String, dynamic>?);
      
      final route = AppRoutes.createFadeRoute(
        _getPageForRoute(routeName, arguments),
        RouteSettings(name: routeName, arguments: arguments),
      );
      
      return await Navigator.of(context).push<T>(route as Route<T>);
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  static Future<T?> pushWithSlide<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    final context = currentContext;
    if (context == null) return null;

    try {
      AppRoutes.logRouteChange(routeName, parameters: arguments as Map<String, dynamic>?);
      
      final route = AppRoutes.createSlideRoute(
        _getPageForRoute(routeName, arguments),
        RouteSettings(name: routeName, arguments: arguments),
      );
      
      return await Navigator.of(context).push<T>(route as Route<T>);
    } catch (e) {
      _handleNavigationError(e, routeName);
      return null;
    }
  }

  // Helper method to get page widget for route
  static Widget _getPageForRoute(String routeName, Object? arguments) {
    // This is a placeholder - in a real app, you'd have a proper mapping
    return Scaffold(
      body: Center(
        child: Text('Page for route: $routeName'),
      ),
    );
  }

  // Error handling
  static void _handleNavigationError(dynamic error, String routeName) {
    print('Navigation error for route $routeName: $error');
    
    // TODO: Implement proper error logging/analytics
    // TODO: Show user-friendly error message if needed
  }

  // Navigation state management
  static void clearNavigationStack() {
    final context = currentContext;
    if (context == null) return;

    try {
      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      _handleNavigationError(e, 'clearStack');
    }
  }

  static int getNavigationStackLength() {
    final context = currentContext;
    if (context == null) return 0;

    try {
      return Navigator.of(context).widget.observers.length;
    } catch (e) {
      return 0;
    }
  }

  // Check if user can navigate back
  static bool canGoBack() {
    return canPop();
  }

  // Go back with result
  static void goBack<T extends Object?>([T? result]) {
    pop<T>(result);
  }

  // Navigate to home
  static Future<T?> goHome<T extends Object?>() async {
    return pushAndRemoveUntil<T>(
      AppRoutes.chatList,
      predicate: (route) => false,
    );
  }

  // Navigate to login and clear stack
  static Future<T?> goToLogin<T extends Object?>() async {
    return pushAndRemoveUntil<T>(
      AppRoutes.login,
      predicate: (route) => false,
    );
  }
}
