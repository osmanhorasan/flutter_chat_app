import 'package:flutter/material.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String chatList = '/chat-list';
  static const String chat = '/chat';
  static const String createChat = '/create-chat';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';

    // Route generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final routeName = settings.name;
    
    if (routeName == splash) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Splash Page'),
        settings: settings,
      );
    } else if (routeName == onboarding) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Onboarding Page'),
        settings: settings,
      );
    } else if (routeName == login) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Login Page'),
        settings: settings,
      );
    } else if (routeName == register) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Register Page'),
        settings: settings,
      );
    } else if (routeName == forgotPassword) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Forgot Password Page'),
        settings: settings,
      );
    } else if (routeName == chatList) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Chat List Page'),
        settings: settings,
      );
    } else if (routeName == chat) {
      final args = settings.arguments as Map<String, dynamic>?;
      final chatId = args?['chatId'] as String?;
      final chatName = args?['chatName'] as String?;
      final isGroup = args?['isGroup'] as bool? ?? false;
      
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Chat Page - $chatName (${isGroup ? 'Group' : 'Private'})'),
        settings: settings,
      );
    } else if (routeName == createChat) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Create Chat Page'),
        settings: settings,
      );
    } else if (routeName == profile) {
      final args = settings.arguments as Map<String, dynamic>?;
      final userId = args?['userId'] as String?;
      
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Profile Page - $userId'),
        settings: settings,
      );
    } else if (routeName == editProfile) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Edit Profile Page'),
        settings: settings,
      );
    } else if (routeName == settings) {
      return MaterialPageRoute(
        builder: (_) => _buildPlaceholderPage('Settings Page'),
        settings: settings,
      );
    } else {
      return MaterialPageRoute(
        builder: (context) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  'Sayfa bulunamadı',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  '404 - ${settings.name}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Geri Dön'),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  // Navigation methods
  static Future<T?> push<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.of(context).pushNamed<T>(
      routeName,
      arguments: arguments,
    );
  }

  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
    TO? result,
  }) {
    return Navigator.of(context).pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) {
    return Navigator.of(context).pushNamedAndRemoveUntil<T>(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  static void pop<T extends Object?>(
    BuildContext context, [
    T? result,
  ]) {
    Navigator.of(context).pop<T>(result);
  }

  static bool canPop(BuildContext context) {
    return Navigator.of(context).canPop();
  }

  // Specific navigation methods
  static Future<T?> pushChat<T extends Object?>(
    BuildContext context, {
    required String chatId,
    required String chatName,
    bool isGroup = false,
  }) {
    return push<T>(
      context,
      chat,
      arguments: {
        'chatId': chatId,
        'chatName': chatName,
        'isGroup': isGroup,
      },
    );
  }

  static Future<T?> pushProfile<T extends Object?>(
    BuildContext context, {
    String? userId,
  }) {
    return push<T>(
      context,
      profile,
      arguments: {
        'userId': userId,
      },
    );
  }

  // Navigation with animation
  static Route<dynamic> createFadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  static Route<dynamic> createSlideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  // Route guards
  static bool requiresAuth(String routeName) {
    final protectedRoutes = [
      chatList,
      chat,
      createChat,
      profile,
      editProfile,
      settings,
    ];
    return protectedRoutes.contains(routeName);
  }

  static bool isAuthRoute(String routeName) {
    final authRoutes = [
      login,
      register,
      forgotPassword,
    ];
    return authRoutes.contains(routeName);
  }

  // Route analytics
  static void logRouteChange(String routeName, {Map<String, dynamic>? parameters}) {
    // TODO: Implement analytics tracking
    print('Route changed to: $routeName');
    if (parameters != null) {
      print('Parameters: $parameters');
    }
  }

  // Helper method to build placeholder pages
  static Widget _buildPlaceholderPage(String pageName) {
    return Builder(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: Text(pageName),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.construction,
                size: 64,
                color: Colors.orange,
              ),
              SizedBox(height: 16),
              Text(
                pageName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Bu sayfa henüz oluşturulmadı',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Geri Dön'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
