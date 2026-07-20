import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kycverify/features/kyc_verification/presentation/models/kyc_verification_flow_args.dart';
import 'package:kycverify/features/kyc_verification/presentation/widgets/glass_card.dart';

class IdInputScreen extends StatefulWidget {
  const IdInputScreen({super.key});

  @override
  State<IdInputScreen> createState() => _IdInputScreenState();
}

class _IdInputScreenState extends State<IdInputScreen> {
  final TextEditingController _idController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _idType = 'NIN';

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  bool get _isPassport => _idType == 'Passport';

  String? _validator(String? value) {
    final input = value?.trim() ?? '';
    final pattern = switch (_idType) {
      'NIN' => RegExp(r'^\d{11}$'),
      'BVN' => RegExp(r'^\d{11}$'),
      _ => RegExp(r'^[A-Za-z0-9]{9}$'),
    };
    if (!pattern.hasMatch(input)) {
      return switch (_idType) {
        'NIN' => 'Enter 11 digits',
        'BVN' => 'Enter 11 digits',
        _ => 'Enter 9 alphanumeric characters',
      };
    }
    return null;
  }

  void _continue() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final args = KycVerificationFlowArgs.demo(
      idNumber: _idController.text.trim(),
      idType: _idType,
    );
    context.go('/verification/confirm', extra: args);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verification')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Enter your ID', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            const Text('Choose a document type, then enter the number exactly as shown on the card.'),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: ['NIN', 'BVN', 'Passport']
                        .map(
                          (type) => ChoiceChip(
                            selected: _idType == type,
                            label: Text(type),
                            onSelected: (_) => setState(() => _idType = type),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  Form(
                    key: _formKey,
                    child: TextFormField(
                      controller: _idController,
                      validator: _validator,
                      keyboardType: _isPassport ? TextInputType.text : TextInputType.number,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _continue(),
                      decoration: InputDecoration(
                        labelText: 'ID number',
                        helperText: switch (_idType) {
                          'NIN' => '11 digits',
                          'BVN' => '11 digits',
                          _ => '9 alphanumeric characters',
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _continue,
              child: const Text('Continue'),
            ),
            const SizedBox(height: 16),
            Text(
              'This demo uses a placeholder identity preview before the mock repository starts.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
