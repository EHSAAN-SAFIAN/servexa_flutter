import 'package:get/get.dart';
import '../modules/profile/profile_view.dart';
import '../modules/profile/profile_controller.dart';
import '../modules/admin/admin_dashboard_view.dart';
import '../modules/worker_profile_setup/worker_profile_setup_view.dart';
import '../modules/worker_profile_setup/worker_profile_setup_controller.dart';
import '../modules/worker_settings/worker_settings_view.dart';
import '../modules/worker_settings/worker_settings_controller.dart';
import '../modules/worker_orders/worker_orders_view.dart';
import '../modules/worker_orders/worker_orders_controller.dart';
import '../modules/worker_dashboard/worker_dashboard_view.dart';
import '../modules/worker_dashboard/worker_dashboard_controller.dart';
import '../modules/worker/worker_profile_view.dart';
import '../modules/worker/client_worker_profile_view.dart';
import '../modules/review/review_view.dart';
import '../modules/payment/payment_view.dart';
import '../modules/chat/chat_view.dart';
import '../modules/chat/chat_controller.dart';
import '../modules/tracking/tracking_view.dart';
import '../modules/booking/booking_view.dart';
import '../modules/booking/booking_controller.dart';
import '../modules/services/service_listing_view.dart';
import '../modules/services/services_controller.dart';
import '../modules/onboarding/onboarding_view.dart';
import '../modules/login/login_view.dart';
import '../modules/login/login_controller.dart';
import '../modules/home/home_view.dart';
import '../modules/home/home_controller.dart' as home_ctrl;
import '../modules/landing/landing_view.dart';
import '../modules/auth/role_selection/role_selection_view.dart';
import '../modules/auth/role_selection/role_selection_controller.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.LANDING;

  static final routes = [
    GetPage(
      name: Routes.LANDING,
      page: () => const LandingView(),
    ),
    GetPage(
      name: Routes.ROLE_SELECTION,
      page: () => const RoleSelectionView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => RoleSelectionController())),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: Routes.SIGNUP,
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: Routes.ONBOARDING,
      page: () => const OnboardingView(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => home_ctrl.HomeController())),
    ),
    GetPage(
      name: Routes.WORKER_DASHBOARD,
      page: () => const WorkerDashboardView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => WorkerDashboardController())),
    ),
    GetPage(
      name: Routes.WORKER_ORDERS,
      page: () => const WorkerOrdersView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => WorkerOrdersController())),
    ),
    GetPage(
      name: Routes.WORKER_SETTINGS,
      page: () => const WorkerSettingsView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => WorkerSettingsController())),
    ),
    GetPage(
      name: Routes.WORKER_PROFILE_SETUP,
      page: () => const WorkerProfileSetupView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => WorkerProfileSetupController())),
    ),
    GetPage(
      name: Routes.ADMIN_DASHBOARD,
      page: () => const AdminDashboardView(),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileController())),
    ),
    GetPage(
      name: Routes.SETTINGS,
      page: () => const ProfileView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ProfileController())),
    ),
    GetPage(
      name: Routes.SERVICES,
      page: () => const ServiceListingView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ServicesController())),
    ),
    GetPage(
      name: Routes.WORKER_PROFILE,
      page: () => const WorkerProfileView(),
    ),
    GetPage(
      name: Routes.CLIENT_WORKER_PROFILE,
      page: () => const ClientWorkerProfileView(),
    ),
    GetPage(
      name: Routes.BOOKING,
      page: () => const BookingView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => BookingController())),
    ),
    GetPage(
      name: Routes.TRACKING,
      page: () => const TrackingView(),
    ),
    GetPage(
      name: Routes.CHAT,
      page: () => const ChatView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ChatController())),
    ),
    GetPage(
      name: Routes.PAYMENT,
      page: () => const PaymentView(),
    ),
    GetPage(
      name: Routes.REVIEW,
      page: () => const ReviewView(),
    ),
  ];
}
