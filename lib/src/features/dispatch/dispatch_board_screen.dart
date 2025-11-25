import 'package:big_mat_dispatch/src/core/constants/app_routes.dart';
import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:big_mat_dispatch/src/data/sample_data.dart';
import 'package:big_mat_dispatch/src/data/models.dart';
import 'package:flutter/material.dart';

class DispatchBoardScreen extends StatelessWidget {
  const DispatchBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loads = SampleData.loads;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 40, 20, 16),
          decoration: const BoxDecoration(
            color: AppColors.darkCard,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Dispatch Board',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search_rounded),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.tune_rounded),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _DispatchTabs(),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: AppColors.orange,
                    foregroundColor: AppColors.darkCard,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.createDispatch),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Create New Dispatch'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: loads.length,
            itemBuilder: (context, index) {
              final load = loads[index];
              return _LoadCard(
                load: load,
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.dispatchDetails,
                  arguments: load,
                ),
                onTrack: () =>
                    Navigator.of(context).pushNamed(AppRoutes.liveMap),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DispatchTabs extends StatefulWidget {
  @override
  State<_DispatchTabs> createState() => _DispatchTabsState();
}

class _DispatchTabsState extends State<_DispatchTabs> {
  int _active = 0;
  final _tabs = const [
    _TabData('Active', '24'),
    _TabData('Booked', '12'),
    _TabData('Completed', '156'),
    _TabData('Cancelled', '8'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final tab = _tabs[index];
          final active = index == _active;
          return ChoiceChip(
            label: Row(
              children: [
                Text(tab.label),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: active
                        ? Colors.white.withOpacity(0.2)
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tab.count,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            selected: active,
            onSelected: (_) => setState(() => _active = index),
            selectedColor: AppColors.orange,
            labelStyle: TextStyle(
              color: active ? Colors.white : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
            backgroundColor: AppColors.darkCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: active ? AppColors.orange : Colors.transparent,
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: _tabs.length,
      ),
    );
  }
}

class _TabData {
  const _TabData(this.label, this.count);
  final String label;
  final String count;
}

class _LoadCard extends StatelessWidget {
  const _LoadCard({
    required this.load,
    required this.onTap,
    required this.onTrack,
  });

  final DispatchLoad load;
  final VoidCallback onTap;
  final VoidCallback onTrack;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: AppColors.cardDecoration(
          radius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Load ${load.loadId}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      load.commodity,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: load.statusBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    load.status,
                    style: TextStyle(
                      color: load.statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                for (int i = 0; i < load.stops.length; i++) ...[
                  _RoutePoint(stop: load.stops[i], showLine: i == 0),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _DetailMetric(label: 'Revenue', value: load.revenue),
                _DetailMetric(label: 'Distance', value: load.distance),
                _DetailMetric(label: 'Rate/Mile', value: load.ratePerMile),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [AppColors.orange, AppColors.purple],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      load.driverInitials,
                      style: const TextStyle(
                        color: AppColors.darkCard,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      load.driverName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      load.truckNumber,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: onTrack,
                  icon: const Icon(Icons.map_rounded, size: 18),
                  label: const Text('Track'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text('View details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RoutePoint extends StatelessWidget {
  const _RoutePoint({required this.stop, this.showLine = false});

  final RouteStop stop;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 28, bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: stop.isPickup
                      ? AppColors.mutedPurple
                      : AppColors.mutedOrange,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  stop.isPickup
                      ? Icons.location_on_rounded
                      : Icons.flag_rounded,
                  color: stop.isPickup
                      ? AppColors.orange
                      : AppColors.orange,
                  size: 14,
                ),
              ),
              if (showLine)
                Container(
                  width: 2,
                  height: 32,
                  color: AppColors.border,
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stop.location,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stop.schedule,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailMetric extends StatelessWidget {
  const _DetailMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 0.3,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

