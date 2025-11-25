import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:big_mat_dispatch/src/core/widgets/app_background.dart';
import 'package:big_mat_dispatch/src/core/widgets/app_frame.dart';
import 'package:big_mat_dispatch/src/features/chat/chat_list_screen.dart';
import 'package:big_mat_dispatch/src/features/dashboard/dashboard_screen.dart';
import 'package:big_mat_dispatch/src/features/dispatch/dispatch_board_screen.dart';
import 'package:big_mat_dispatch/src/features/fleet/fleet_overview_screen.dart';
import 'package:big_mat_dispatch/src/features/settings/settings_screen.dart';
import 'package:flutter/material.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _pages = const [
    DashboardScreen(),
    DispatchBoardScreen(),
    FleetOverviewScreen(),
    ChatListScreen(),
    SettingsScreen(),
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            AppFrame(
              child: IndexedStack(
                index: _index,
                children: _pages,
              ),
            ),
            Positioned(
              bottom: 0,
              child: _BottomNavBar(
                index: _index,
                onChanged: (value) => setState(() => _index = value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({
    required this.index,
    required this.onChanged,
  });

  final int index;
  final ValueChanged<int> onChanged;

  static const _items = [
    _NavItem(Icons.show_chart_rounded, 'Dashboard'),
    _NavItem(Icons.inventory_2_rounded, 'Dispatch'),
    _NavItem(Icons.local_shipping_rounded, 'Fleet'),
    _NavItem(Icons.chat_bubble_rounded, 'Chat'),
    _NavItem(Icons.widgets_rounded, 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 430,
      constraints: const BoxConstraints(maxWidth: 430),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.darkBorder),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.5),
            blurRadius: 30,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          _items.length,
          (i) {
            final active = i == index;
            final item = _items[i];
            return GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: active
                      ? AppColors.mutedOrange
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.icon,
                      color: active ? AppColors.orange : AppColors.textSecondary,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? AppColors.orange
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

