import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:big_mat_dispatch/src/core/widgets/app_background.dart';
import 'package:big_mat_dispatch/src/core/widgets/app_frame.dart';
import 'package:big_mat_dispatch/src/data/sample_data.dart';
import 'package:flutter/material.dart';

class RevenueReportScreen extends StatelessWidget {
  const RevenueReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = SampleData.revenuePerLoad;

    return AppBackground(
      child: AppFrame(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            _Header(onBack: () => Navigator.of(context).pop()),
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Container(
                  decoration: AppColors.cardDecoration(
                    radius: BorderRadius.circular(18),
                  ),
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(
                      AppColors.mutedPurple,
                    ),
                    columns: const [
                      DataColumn(label: Text('Load')),
                      DataColumn(label: Text('Route')),
                      DataColumn(label: Text('Revenue')),
                      DataColumn(label: Text('Costs')),
                      DataColumn(label: Text('Margin')),
                    ],
                    rows: rows
                        .map(
                          (row) => DataRow(
                            cells: [
                              DataCell(Text(row.loadId)),
                              DataCell(Text(row.route)),
                              DataCell(Text(row.revenue)),
                              DataCell(Text(row.costs)),
                              DataCell(Text(row.margin)),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
      decoration: const BoxDecoration(
        color: AppColors.darkCard,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          const SizedBox(width: 8),
          const Text(
            'Revenue per Load',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.ios_share_rounded, size: 18),
            label: const Text('Share'),
          ),
        ],
      ),
    );
  }
}

