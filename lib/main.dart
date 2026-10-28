import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'models/order.dart';
import 'providers/app_state.dart';
import 'screens/about_screen.dart';
import 'screens/branches_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/catalog_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/faq_screen.dart';
import 'screens/gallery_screen.dart';
import 'screens/home_screen.dart';
import 'screens/legal_screen.dart';
import 'screens/privacy_screen.dart';
import 'screens/manage_screen.dart';
import 'screens/not_found_screen.dart';
import 'screens/order_confirmation_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/quote_screen.dart';
import 'widgets/floating_whatsapp_button.dart';
import 'widgets/mobile_app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const EthioPremiumTradingApp(),
    ),
  );
}

class EthioPremiumTradingApp extends StatelessWidget {
  const EthioPremiumTradingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp(
      title: appState.isAmharic ? 'ኢትዮ ፕሪሚየም ትሬዲንግ' : 'Ethio Premium Trading',
      debugShowCheckedModeBanner: false,
      themeMode: appState.themeMode,
      theme: AppTheme.lightTheme(appState.isAmharic),
      darkTheme: AppTheme.darkTheme(appState.isAmharic),
      builder: (context, child) {
        return Stack(
          children: [
            ?child,
            const FloatingWhatsAppButton(),
          ],
        );
      },
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              settings: settings,
              builder: (ctx) {
                final isApp = ctx.watch<AppState>().isMobileAppMode;
                return isApp ? const MobileAppShell() : const HomeScreen();
              },
            );
          case '/products':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const CatalogScreen(),
            );
          case '/product-detail':
            final productId = settings.arguments as String? ?? 'p-cement-dangote';
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => ProductDetailScreen(productId: productId),
            );
          case '/cart':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const CartScreen(),
            );
          case '/checkout':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const CheckoutScreen(),
            );
          case '/order-confirmation':
            final order = settings.arguments as Order?;
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => OrderConfirmationScreen(order: order),
            );
          case '/quote':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const QuoteScreen(),
            );
          case '/gallery':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const GalleryScreen(),
            );
          case '/about':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const AboutScreen(),
            );
          case '/branches':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const BranchesScreen(),
            );
          case '/contact':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const ContactScreen(),
            );
          case '/faq':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const FaqScreen(),
            );
          case '/legal':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const LegalScreen(),
            );
          case '/privacy':
          case '/privacy-policy':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const PrivacyScreen(),
            );
          case '/manage':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const ManageScreen(),
            );
          case '/404':
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => NotFoundScreen(routePath: settings.name),
            );
          default:
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => NotFoundScreen(routePath: settings.name),
            );
        }
      },
      onUnknownRoute: (settings) => MaterialPageRoute(
        settings: settings,
        builder: (_) => NotFoundScreen(routePath: settings.name),
      ),
    );
  }
}
