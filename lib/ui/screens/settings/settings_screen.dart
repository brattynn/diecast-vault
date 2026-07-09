import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/core_providers.dart';
import '../../../providers/pricing_providers.dart';
import '../../../providers/settings_providers.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/max_width_content.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final TextEditingController _backendUrlController;
  bool _isExporting = false;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsControllerProvider);
    _backendUrlController = TextEditingController(
      text: settings.backendUrl ?? '',
    );
  }

  @override
  void dispose() {
    _backendUrlController.dispose();
    super.dispose();
  }

  Future<void> _exportCsv() async {
    setState(() => _isExporting = true);
    try {
      final vehicles = await ref
          .read(vehicleRepositoryProvider)
          .getAllVehiclesOnce();
      if (vehicles.isEmpty) {
        _showSnackBar('Nothing to export yet — your collection is empty.');
        return;
      }
      final estimates = await ref.read(latestEstimatesMapProvider.future);
      final file = await ref
          .read(csvExportServiceProvider)
          .exportVehicles(vehicles, estimates);
      await ref.read(csvExportServiceProvider).shareExportedFile(file);
    } catch (e) {
      _showSnackBar('Export failed: $e');
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsControllerProvider);
    final settingsController = ref.read(settingsControllerProvider.notifier);
    final currencies = ref.watch(supportedCurrenciesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: MaxWidthContent(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _SectionLabel('Pricing'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Mock Pricing Mode',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                settings.mockPricingMode
                                    ? 'On — using offline demo estimates.'
                                    : 'Off — using the eBay pricing backend (placeholder).',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: settings.mockPricingMode,
                          onChanged: settingsController.setMockPricingMode,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const DisclaimerBanner(
                      message: AppStrings.mockDataDisclaimer,
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Manual Valuation',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      AppStrings.manualValuationExplainer,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Backend Pricing Endpoint (future eBay integration)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      AppStrings.ebayPlaceholderExplainer,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _backendUrlController,
                      decoration: const InputDecoration(
                        labelText: 'Backend URL',
                        hintText: 'https://your-worker.example.workers.dev',
                      ),
                      onSubmitted: settingsController.setBackendUrl,
                      onEditingComplete: () => settingsController.setBackendUrl(
                        _backendUrlController.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const _SectionLabel('Display'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Default Currency',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    DropdownButton<String>(
                      value: settings.currency,
                      items: currencies
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          settingsController.setCurrency(value);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const _SectionLabel('Data'),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.ios_share),
                    title: const Text('Export Collection (CSV)'),
                    subtitle: const Text(AppStrings.csvExportDescription),
                    trailing: _isExporting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.chevron_right),
                    onTap: _isExporting ? null : _exportCsv,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.file_upload_outlined),
                    title: const Text('Import Collection'),
                    subtitle: const Text(
                      AppStrings.importPlaceholderDescription,
                    ),
                    enabled: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const _SectionLabel('About'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AppStrings.appName,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Proof-of-concept MVP',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      AppStrings.appLimitations,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: AppColors.textDisabled,
        ),
      ),
    );
  }
}
