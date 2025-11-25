import 'package:flutter/material.dart';
import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:big_mat_dispatch/src/core/constants/app_routes.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- HEADER ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                decoration: const BoxDecoration(
                  gradient: AppColors.purpleGradient,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Dashboard",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Monday, Nov 10, 2025",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    // Notification Icon
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.mutedBlack,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Center(
                        child: FaIcon(
                          FontAwesomeIcons.bell,
                          color: AppColors.textPrimary,
                          size: 18,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------------- KPI CARDS ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                  children: [
                    _kpiCard(
                      color: AppColors.accentOrange,
                      icon: FontAwesomeIcons.dollarSign,
                      value: "\$12,450",
                      label: "Revenue Today",
                      trend: "↑ 12.5%",
                    ),
                    _kpiCard(
                      color: AppColors.accentPurple,
                      icon: FontAwesomeIcons.boxesStacked,
                      value: "24",
                      label: "Active Loads",
                      trend: "8 in transit",
                    ),
                    _kpiCard(
                      color: AppColors.accentOrange,
                      icon: FontAwesomeIcons.truck,
                      value: "15",
                      label: "Available Trucks",
                      trend: "3 maintenance",
                    ),
                    _kpiCard(
                      color: AppColors.accentPurple,
                      icon: FontAwesomeIcons.chartSimple,
                      value: "\$2.45",
                      label: "Profit per Mile",
                      trend: "↑ 8.3%",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ---------------- LIVE FLEET MAP SECTION ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Live Fleet Map",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.liveMap),
                      child: const Text(
                        "Full Map →",
                        style: TextStyle(
                          color: AppColors.accentOrange,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Map Mockup Box
              GestureDetector(
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.liveMap),
                child: Container(
                  height: 240,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: AppColors.cardDecoration(
                      radius: BorderRadius.circular(20)),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.map,
                          color: AppColors.textTertiary.withValues(alpha: 0.4),
                          size: 70,
                        ),
                      ),

                      _truckDot(top: 40, left: 60, color: AppColors.accentPurple),
                      _truckDot(top: 120, left: 200, color: AppColors.accentOrange),
                      _truckDot(top: 160, left: 100, color: Colors.greenAccent),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ---------------- BUSINESS SHORTCUTS ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Business Shortcuts",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "More Settings →",
                      style: TextStyle(
                        color: AppColors.accentOrange,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Business card container
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: AppColors.cardDecoration(
                    radius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    _businessItem(
                      icon: FontAwesomeIcons.chartPie,
                      title: "Financials",
                      subtitle: "Revenue, expenses & reports",
                      iconBg: AppColors.mutedOrange,
                      iconColor: AppColors.accentOrange,
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.financialDashboard),
                    ),
                    _businessItem(
                      icon: FontAwesomeIcons.building,
                      title: "Lessees",
                      subtitle: "Manage truck owners",
                      iconBg: AppColors.mutedPurple,
                      iconColor: AppColors.accentPurple,
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.lesseeProfile),
                    ),
                    _businessItem(
                      icon: FontAwesomeIcons.chartLine,
                      title: "Reports & Analytics",
                      subtitle: "Performance insights",
                      iconBg: Colors.green.withValues(alpha: 0.15),
                      iconColor: Colors.greenAccent,
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.revenueReport),
                    ),
                    _businessItem(
                      icon: FontAwesomeIcons.fileLines,
                      title: "Documents",
                      subtitle: "All business documents",
                      iconBg: AppColors.mutedOrange,
                      iconColor: AppColors.accentOrange,
                      onTap: () => Navigator.of(context).pushNamed(AppRoutes.documentHub),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // ---------------- BOTTOM NAVIGATION ----------------
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(
              icon: FontAwesomeIcons.chartLine,
              label: "Dashboard",
              active: true,
              onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard),
            ),
            _navItem(
              icon: FontAwesomeIcons.box,
              label: "Dispatch",
              onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.dispatchBoard),
            ),
            _navItem(
              icon: FontAwesomeIcons.truck,
              label: "Fleet",
              onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.fleetOverview),
            ),
            _navItem(
              icon: FontAwesomeIcons.comments,
              label: "Chat",
              onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.chatList),
            ),
            _navItem(
              icon: FontAwesomeIcons.gear,
              label: "More",
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------

  Widget _kpiCard({
    required Color color,
    required IconData icon,
    required String value,
    required String label,
    required String trend,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppColors.cardDecoration(
        radius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color.withValues(alpha: 0.2),
            child: FaIcon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            trend,
            style: const TextStyle(
              color: AppColors.accentOrange,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _businessItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconBg,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: iconBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: FaIcon(icon, color: iconColor, size: 20),
        ),
      ),
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
    );
  }

  Widget _truckDot({required double top, required double left, required Color color}) {
    return Positioned(
      top: top,
      left: left,
      child: CircleAvatar(
        radius: 14,
        backgroundColor: color,
        child: const Icon(Icons.local_shipping, size: 14, color: Colors.white),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    bool active = false,
    VoidCallback? onTap,
  }) {
    final color = active ? AppColors.accentOrange : AppColors.textSecondary;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: color, fontSize: 11)),
        ],
      ),
    );
  }
}
