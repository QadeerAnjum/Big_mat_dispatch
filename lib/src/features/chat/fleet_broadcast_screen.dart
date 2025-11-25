import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class FleetBroadcastScreen extends StatefulWidget {
  const FleetBroadcastScreen({super.key});

  @override
  State<FleetBroadcastScreen> createState() => _FleetBroadcastScreenState();
}

class _FleetBroadcastScreenState extends State<FleetBroadcastScreen> {
  final _messageController = TextEditingController();
  String _selectedAudience = 'All Drivers';

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text(
          'Fleet Broadcast',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: AppColors.cardDecoration(
                radius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Notify your entire fleet',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Broadcast instructions, weather alerts, or time sensitive advisories.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Audience',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final label in const [
                  'All Drivers',
                  'Only On Load',
                  'Idle Drivers',
                  'Fleet Owners',
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _selectedAudience == label,
                    onSelected: (_) =>
                        setState(() => _selectedAudience = label),
                    selectedColor: AppColors.orange,
                    labelStyle: TextStyle(
                      color: _selectedAudience == label
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Message',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: TextField(
                controller: _messageController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  hintText: 'Share detailed instructions...',
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppColors.accentPurple,
                  foregroundColor: AppColors.darkCard,
                ),
                onPressed: () {
                  _messageController.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Broadcast sent to $_selectedAudience'),
                    ),
                  );
                },
                child: const Text('Send broadcast'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

