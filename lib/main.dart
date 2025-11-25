import 'package:flutter/material.dart';
import 'package:big_mat_dispatch/src/core/theme/app_theme.dart';
import 'package:big_mat_dispatch/src/core/constants/app_routes.dart';

// Auth screens
import 'package:big_mat_dispatch/src/features/auth/splash_screen.dart';
import 'package:big_mat_dispatch/src/features/auth/login_screen.dart';
import 'package:big_mat_dispatch/src/features/auth/signup_screen.dart';
import 'package:big_mat_dispatch/src/features/auth/forget_screen.dart';

// Dashboard
import 'package:big_mat_dispatch/src/features/dashboard/dashboard.dart';

// Dispatch screens
import 'package:big_mat_dispatch/src/features/dispatch/dispatch_board_screen.dart';
import 'package:big_mat_dispatch/src/features/dispatch/create_dispatch_screen.dart';
import 'package:big_mat_dispatch/src/features/dispatch/dispatch_details_screen.dart';
import 'package:big_mat_dispatch/src/features/dispatch/load_assignment_screen.dart';

// Fleet screens
import 'package:big_mat_dispatch/src/features/fleet/fleet_overview_screen.dart';
import 'package:big_mat_dispatch/src/features/fleet/truck_profile_screen.dart';
import 'package:big_mat_dispatch/src/features/fleet/driver_profile_screen.dart';
import 'package:big_mat_dispatch/src/features/fleet/create_maintenance_screen.dart';

// Chat screens
import 'package:big_mat_dispatch/src/features/chat/chat_list_screen.dart';
import 'package:big_mat_dispatch/src/features/chat/chat_detail_screen.dart';
import 'package:big_mat_dispatch/src/features/chat/fleet_broadcast_screen.dart';

// Finance screens
import 'package:big_mat_dispatch/src/features/finance/financial_dashboard_screen.dart';
import 'package:big_mat_dispatch/src/features/finance/revenue_report_screen.dart';
import 'package:big_mat_dispatch/src/features/finance/expense_logging_screen.dart';

// Other screens
import 'package:big_mat_dispatch/src/features/map/live_map_screen.dart';
import 'package:big_mat_dispatch/src/features/settings/settings_screen.dart';
import 'package:big_mat_dispatch/src/features/notifications/notifications_screen.dart';
import 'package:big_mat_dispatch/src/features/documents/document_hub_screen.dart';
import 'package:big_mat_dispatch/src/features/lessee/lessee_profile_screen.dart';
import 'package:big_mat_dispatch/src/features/lessee/create_lessee_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Big Mat Dispatch Operations',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: AppRoutes.splash,
      routes: {
        // Auth routes
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignUpScreen(),
        AppRoutes.forget: (context) => const ForgetScreen(),
        
        // Main routes
        AppRoutes.dashboard: (context) => const DashboardScreen(),
        
        // Dispatch routes
        AppRoutes.dispatchBoard: (context) => const DispatchBoardScreen(),
        AppRoutes.createDispatch: (context) => const CreateDispatchScreen(),
        AppRoutes.dispatchDetails: (context) {
          final load = ModalRoute.of(context)?.settings.arguments;
          return DispatchDetailsScreen(load: load);
        },
        AppRoutes.loadAssignment: (context) => const LoadAssignmentScreen(),
        
        // Fleet routes
        AppRoutes.fleetOverview: (context) => const FleetOverviewScreen(),
        AppRoutes.truckProfile: (context) {
          final truck = ModalRoute.of(context)?.settings.arguments;
          return TruckProfileScreen(profile: truck);
        },
        AppRoutes.driverProfile: (context) {
          final driver = ModalRoute.of(context)?.settings.arguments;
          return DriverProfileScreen(profile: driver);
        },
        AppRoutes.createMaintenance: (context) => const CreateMaintenanceScreen(),
        
        // Chat routes
        AppRoutes.chatList: (context) => const ChatListScreen(),
        AppRoutes.chatDetail: (context) {
          final conversation = ModalRoute.of(context)?.settings.arguments;
          return ChatDetailScreen(conversation: conversation);
        },
        AppRoutes.fleetBroadcast: (context) => const FleetBroadcastScreen(),
        
        // Finance routes
        AppRoutes.financialDashboard: (context) => const FinancialDashboardScreen(),
        AppRoutes.revenueReport: (context) => const RevenueReportScreen(),
        AppRoutes.expenseLogging: (context) => const ExpenseLoggingScreen(),
        
        // Other routes
        AppRoutes.liveMap: (context) => const LiveMapScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
        AppRoutes.notifications: (context) => const NotificationsScreen(),
        AppRoutes.documentHub: (context) => const DocumentHubScreen(),
        AppRoutes.lesseeProfile: (context) {
          final lessee = ModalRoute.of(context)?.settings.arguments;
          return LesseeProfileScreen(profile: lessee);
        },
        AppRoutes.createLessee: (context) => const CreateLesseeScreen(),
      },
    );
  }
}
