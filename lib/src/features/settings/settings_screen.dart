import 'package:big_mat_dispatch/src/core/constants/app_routes.dart';
import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 42, 20, 28),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.purple, AppColors.purple],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'More',
                style: TextStyle(
                  color: AppColors.darkCard,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child:
                          const Icon(Icons.person_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dispatch Manager',
                            style: TextStyle(
                              color: AppColors.darkCard,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'manager@dispatchpro.com',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: const [
                _MenuSection(
                  label: 'Settings',
                  items: [
                    _MenuItemData(
                      icon: Icons.notifications_active_rounded,
                      color: AppColors.orange,
                      background: AppColors.mutedPurple,
                      title: 'Notifications',
                      subtitle: 'Alerts & push notifications',
                      toggle: true,
                    ),
                    _MenuItemData(
                      icon: Icons.location_on_rounded,
                      color: AppColors.accentPurple,
                      background: AppColors.mutedPurple,
                      title: 'Location Services',
                      subtitle: 'GPS tracking & maps',
                      toggle: true,
                    ),
                    _MenuItemData(
                      icon: Icons.lock_rounded,
                      color: AppColors.orange,
                      background: AppColors.mutedOrange,
                      title: 'Privacy & Security',
                      subtitle: 'Account security settings',
                    ),
                    _MenuItemData(
                      icon: Icons.credit_card_rounded,
                      color: AppColors.accentOrange,
                      background: AppColors.mutedOrange,
                      title: 'Billing & Subscription',
                      subtitle: 'Manage your plan',
                    ),
                  ],
                ),
                SizedBox(height: 16),
                _MenuSection(
                  label: 'Support',
                  items: [
                    _MenuItemData(
                      icon: Icons.help_center_rounded,
                      color: AppColors.orange,
                      background: AppColors.mutedPurple,
                      title: 'Help Center',
                      subtitle: 'FAQs & tutorials',
                    ),
                    _MenuItemData(
                      icon: Icons.headset_mic_rounded,
                      color: AppColors.accentPurple,
                      background: AppColors.mutedPurple,
                      title: 'Contact Support',
                      subtitle: 'Get help from our team',
                    ),
                    _MenuItemData(
                      icon: Icons.reviews_rounded,
                      color: AppColors.orange,
                      background: AppColors.mutedOrange,
                      title: 'Rate Big Mat Dispatch Operations',
                      subtitle: 'Share your feedback',
                    ),
                    _MenuItemData(
                      icon: Icons.system_update_alt_rounded,
                      color: AppColors.accentOrange,
                      background: AppColors.mutedOrange,
                      title: 'App Version',
                      subtitle: 'v2.5.0 • Up to date',
                    ),
                  ],
                ),
                SizedBox(height: 16),
                _MenuSection(
                  items: [
                    _MenuItemData(
                      icon: Icons.logout_rounded,
                      color: AppColors.orange,
                      background: AppColors.mutedOrange,
                      title: 'Sign Out',
                      subtitle: 'Log out of your account',
                      route: AppRoutes.login,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuSection extends StatelessWidget {
  const _MenuSection({this.label, required this.items});

  final String? label;
  final List<_MenuItemData> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: AppColors.cardDecoration(
        radius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                label!.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ...items.map((item) => _MenuItem(data: item)),
        ],
      ),
    );
  }
}

class _MenuItem extends StatefulWidget {
  const _MenuItem({required this.data});

  final _MenuItemData data;

  @override
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool enabled = true;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return InkWell(
      onTap: () {
        if (data.route != null) {
          Navigator.of(context).pushNamed(data.route!);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: data.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(data.icon, color: data.color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (data.subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle!,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (data.toggle)
              Switch(
                value: enabled,
                onChanged: (value) => setState(() => enabled = value),
                activeColor: AppColors.orange,
              )
            else if (data.route != null)
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textSecondary)
            else
              const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

class _MenuItemData {
  const _MenuItemData({
    required this.icon,
    required this.color,
    required this.background,
    required this.title,
    this.subtitle,
    this.toggle = false,
    this.route,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String title;
  final String? subtitle;
  final bool toggle;
  final String? route;
}

