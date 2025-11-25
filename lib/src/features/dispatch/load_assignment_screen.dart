import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:big_mat_dispatch/src/data/sample_data.dart';
import 'package:flutter/material.dart';

class LoadAssignmentScreen extends StatelessWidget {
  const LoadAssignmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drivers = SampleData.drivers;
    final trucks = SampleData.trucks;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text(
          'Load Assignment',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: AppColors.cardDecoration(
              radius: BorderRadius.circular(18),
            ),
            child: Row(
              children: const [
                Icon(Icons.rule_folder_rounded, color: AppColors.orange),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Smart matching recommends drivers based on hours, location, and equipment.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Drivers',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...drivers.map(
            (driver) => Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.orange,
                  child: Text(
                    driver['initials'] ?? 'D',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(driver['name'] ?? 'Driver'),
                subtitle: Text(
                    '${driver['milesThisWeek'] ?? 0} mi • ${driver['loadsCompleted'] ?? 0} loads'),
                trailing: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.orange,
                  ),
                  child: const Text('Assign'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Available Equipment',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...trucks.map(
            (truck) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: AppColors.cardDecoration(
                radius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping_rounded,
                      color: AppColors.orange),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          truck['number'] ?? 'Truck',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          truck['type'] ?? 'Type',
                          style:
                              const TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Text(truck['status'] ?? 'Available'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

