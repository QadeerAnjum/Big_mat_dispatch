import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CreateDispatchScreen extends StatefulWidget {
  const CreateDispatchScreen({super.key});

  @override
  State<CreateDispatchScreen> createState() => _CreateDispatchScreenState();
}

class _CreateDispatchScreenState extends State<CreateDispatchScreen> {
  int step = 0;
  final _formKey = GlobalKey<FormState>();

  void _nextStep() {
    if (step < 2) {
      setState(() => step++);
    } else if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dispatch created successfully')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: const Text(
          'Create Dispatch',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _StepIndicator(current: step),
            const SizedBox(height: 20),
            Expanded(
              child: Form(
                key: _formKey,
                child: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: PageController(initialPage: step),
                  onPageChanged: (value) => setState(() => step = value),
                  children: const [
                    _PickupForm(),
                    _DeliveryForm(),
                    _AssignmentForm(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: AppColors.orange,
              foregroundColor: AppColors.darkCard,
            ),
            onPressed: _nextStep,
            child: Text(step < 2 ? 'Continue' : 'Submit Dispatch'),
          ),
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    const steps = ['Pickup', 'Delivery', 'Assign'];
    return Row(
      children: List.generate(steps.length, (index) {
        final active = index == current;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: index <= current
                            ? AppColors.orange
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                steps[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: active
                      ? AppColors.orange
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _PickupForm extends StatelessWidget {
  const _PickupForm();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _SectionTitle('Pickup Details'),
        SizedBox(height: 12),
        _AppField(label: 'Pickup City'),
        SizedBox(height: 16),
        _AppField(label: 'Shipper Name'),
        SizedBox(height: 16),
        _AppField(label: 'Commodity'),
        SizedBox(height: 16),
        _AppField(label: 'Weight (lbs)'),
        SizedBox(height: 16),
        _AppField(label: 'Pickup Date'),
      ],
    );
  }
}

class _DeliveryForm extends StatelessWidget {
  const _DeliveryForm();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _SectionTitle('Delivery Details'),
        SizedBox(height: 12),
        _AppField(label: 'Delivery City'),
        SizedBox(height: 16),
        _AppField(label: 'Consignee Name'),
        SizedBox(height: 16),
        _AppField(label: 'Delivery Date'),
        SizedBox(height: 16),
        _AppField(label: 'Rate Per Mile'),
        SizedBox(height: 16),
        _AppField(label: 'Notes'),
      ],
    );
  }
}

class _AssignmentForm extends StatelessWidget {
  const _AssignmentForm();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const _SectionTitle('Assign Driver & Truck'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppColors.cardDecoration(
            radius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Suggested Driver',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: AppColors.purpleGradient,
                    ),
                    child: const Center(
                      child: Text(
                        'MJ',
                        style: TextStyle(
                          color: AppColors.darkCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Mike Johnson • Truck #145',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Change'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const _AppField(label: 'Driver Notes'),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 18,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _AppField extends StatelessWidget {
  const _AppField({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(labelText: label),
      validator: (value) =>
          value == null || value.isEmpty ? 'Required' : null,
    );
  }
}

