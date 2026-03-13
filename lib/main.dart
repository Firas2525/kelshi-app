import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_navi_bottom.dart';
import 'package:super_app/features/booked_appointments/presentation/screens/book_info_success_scr.dart';
import 'package:super_app/features/cars/presentation/screens/cars_detail_scr.dart';
import 'package:super_app/features/cars/presentation/screens/cars_scr.dart';
import 'package:super_app/features/entertainment/presentation/screens/entain_categories_scr.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/features/home_service/presentation/screens/hs_book_scr.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/salon/presentation/screens/salon_detail_scr.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';
import 'package:super_app/features/trip/presentation/controller/trip_bloc.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';
import 'package:super_app/features/user/presentation/screens/splash_scr.dart';
import 'configs/app_locale.dart';
import 'core/general_widgets/g_widget_restart.dart';
import 'core/services/services_locator.dart';
import 'features/cars/presentation/screens/cars_search_scr.dart';
import 'features/cart/presentation/controller/cart_bloc.dart';
import 'features/healthcare/presentation/controller/healthcare_bloc.dart';
import 'features/home_service/presentation/screens/hs_confirm_book_scr.dart';
import 'features/home_service/presentation/screens/hs_providers_scr.dart';
import 'features/notifications/screens/noti_screen.dart';
import 'features/notifications/screens/tech_screen.dart';
import 'features/order/screens/cart_screen.dart';
import 'features/products/presentation/screens/object_detail_screen.dart';
import 'features/profile/presentation/screens/faq_screen.dart';
import 'features/profile/presentation/screens/help_scr.dart';
import 'features/profile/presentation/screens/settings_screen.dart';
import 'features/profile/presentation/screens/logs_screen.dart';
import 'features/profile/presentation/screens/personal_info_scr.dart';
import 'features/property/presentation/screens/agent_detail_scr.dart';
import 'features/property/presentation/screens/company_scr.dart';
import 'features/search/presentation/screens/search_scr.dart';
import 'features/start/presentation/controller/start_bloc.dart';
import 'features/user/presentation/screens/login_scr.dart';
import 'features/user/presentation/screens/new_pass_scr.dart';
import 'features/user/presentation/screens/onboard_scr.dart';
import 'features/user/presentation/screens/sign_up_scr.dart';
import 'features/user/presentation/screens/ver_scr.dart';
import 'features/user/presentation/screens/welcome_scr.dart';

// ===================== Main =====================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ServicesLocator().init();
  App.prefs = await SharedPreferences.getInstance();

  final themeController = await ThemeController.load();
  final localeController = await LocaleController.load();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(
    ThemeControllerProvider(
      controller: themeController,
      child: LocaleControllerProvider(
          controller: localeController,
          child: RestartWidget(
              child: ThemeControllerProvider(
            controller: themeController,
            child: LocaleControllerProvider(
              controller: localeController,
              child: SuperApp(
                  controller: themeController,
                  localeController: localeController),
            ),
          ))),
    ),
  );
}

// ===================== SuperApp =====================
class SuperApp extends StatelessWidget {
  const SuperApp(
      {super.key, required this.controller, required this.localeController});

  final ThemeController controller;
  final LocaleController localeController;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(
          [controller, localeController]), // <-- هنا تم التعديل
      builder: (_, __) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => sl<HomeBloc>()),
            BlocProvider(create: (context) => sl<FiltersBloc>()),
            BlocProvider(create: (context) => sl<ProfileBloc>()),
            BlocProvider(create: (context) => sl<TripsBloc>()),
            BlocProvider(create: (context) => sl<SaveBloc>()),
            BlocProvider(create: (context) => sl<HealthcareBloc>()),
            BlocProvider(create: (context) => sl<CartBloc>()),
            BlocProvider(create: (context) => sl<CompanyBloc>()),
            BlocProvider(create: (context) => sl<StartBloc>()),
            BlocProvider(create: (context) => sl<UserBloc>()),
          ],
          child: MaterialApp(
            locale: localeController.locale,
            // اللغة الحالية
            supportedLocales: SHelpers.supportedLocales,
            localizationsDelegates: SHelpers.localizationsDelegates,
            themeMode: controller.mode,
            title: 'Super App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              brightness: Brightness.light,
              colorScheme:
                  ColorScheme.fromSeed(seedColor: const Color(0xFFeb5632)),
              scaffoldBackgroundColor: const Color(0xFFF3F3F3),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFFeb5632),
                brightness: Brightness.dark,
              ),
              scaffoldBackgroundColor: const Color(0xFF1A1B20),
            ),
            initialRoute: '/',
            navigatorKey: App.scaffoldMessengerKey,
            navigatorObservers: [App.routeObserver],
            routes: {
              '/': (context) => const SplashScr(),
              SplashScr.route: (context) => const SplashScr(),
              OnboardScr.route: (context) => const OnboardScr(),
              WelcomeScr.route: (context) => const WelcomeScr(),
              LoginScr.route: (context) => const LoginScr(),
              SignUpScr.route: (context) => const SignUpScr(),
              NewPassScr.route: (context) => const NewPassScr(),
              VerScr.route: (context) => const VerScr(),
              GWidgetNaviBottom.route: (context) => const GWidgetNaviBottom(),
              ObjectDetailScreen.route: (context) => const ObjectDetailScreen(),
              LogsScreen.route: (context) => const LogsScreen(),
              PersonalInfoScr.route: (context) => const PersonalInfoScr(),
              CartScreen.route: (context) => const CartScreen(),
              TechScreen.route: (context) => const TechScreen(),
              FaqScreen.route: (context) => const FaqScreen(),
              NotiScreen.route: (context) => const NotiScreen(),
              AgentDetailScr.route: (context) => const AgentDetailScr(),
              CompanyScr.route: (context) => const CompanyScr(),
              HelpScr.route: (context) => const HelpScr(),
              SearchScr.route: (context) => const SearchScr(),
              SettingsScr.route: (context) => const SettingsScr(),
              SalonDetailScr.route: (context) => const SalonDetailScr(),
              BookInfoSuccessScr.route: (context) => const BookInfoSuccessScr(),
              CarsDetailScr.route: (context) => const CarsDetailScr(),
              CarsScr.route: (context) => const CarsScr(),
              CarsSearchScr.route: (context) => const CarsSearchScr(),
              HsProvidersScr.route: (context) => const HsProvidersScr(),
              HsBookScr.route: (context) => const HsBookScr(),
              HsConfirmBookScr.route: (context) => const HsConfirmBookScr(),
            },
          ),
        );
      },
    ); 
  }
}


//flutter pub run intl_utils:generate