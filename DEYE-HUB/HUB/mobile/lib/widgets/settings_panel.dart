import 'package:flutter/material.dart';
import 'package:deye_hub/models/device_model.dart';
import 'package:deye_hub/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsPanel extends ConsumerStatefulWidget {
  final String deviceId;

  const SettingsPanel({super.key, required this.deviceId});

  @override
  ConsumerState<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends ConsumerState<SettingsPanel> {
  DeviceSettings? settings;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      final settingsData = await apiService.getDeviceSettings(widget.deviceId);
      
      setState(() {
        settings = settingsData;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Настройки устройства',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (errorMessage != null)
            _buildErrorWidget()
          else
            _buildSettingsList(),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        children: [
          Text('Ошибка загрузки настроек: $errorMessage'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadSettings,
            child: const Text('Попробовать снова'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsList() {
    return Column(
      children: [
        _buildWorkModeSetting(),
        const SizedBox(height: 16),
        _buildGridChargeSetting(),
        const SizedBox(height: 16),
        _buildCurrentLimitsSetting(),
        const SizedBox(height: 16),
        _buildTimeOfUseSetting(),
        const SizedBox(height: 16),
        _buildResetButton(),
      ],
    );
  }

  Widget _buildWorkModeSetting() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.settings_suggest, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Режим работы',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Выберите основной режим работы инвертора',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: settings?.workMode ?? 'load_first',
              onChanged: (value) async {
                if (value != null) {
                  try {
                    final apiService = ref.read(apiServiceProvider);
                    await apiService.setWorkMode(widget.deviceId, value);
                    _loadSettings();
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ошибка: $e')),
                      );
                    }
                  }
                }
              },
              items: const [
                DropdownMenuItem(value: 'using_pv', child: Text('Использовать солнечную энергию')),
                DropdownMenuItem(value: 'using_battery', child: Text('Использовать батарею')),
                DropdownMenuItem(value: 'using_grid', child: Text('Использовать сеть')),
                DropdownMenuItem(value: 'save_battery', child: Text('Экономия батареи')),
                DropdownMenuItem(value: 'load_first', child: Text('Нагрузка в первую очередь')),
                DropdownMenuItem(value: 'zero_export_to_ct', child: Text('Нулевой экспорт')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridChargeSetting() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(evil_icons.EvilIcons.bolt, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Зарядка от сети',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Разрешить зарядку батареи от сети',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: settings?.gridCharge ?? false,
                  onChanged: (value) async {
                    try {
                      final apiService = ref.read(apiServiceProvider);
                      await apiService.setGridCharge(widget.deviceId, value);
                      _loadSettings();
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Ошибка: $e')),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLimitsSetting() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.electrical_services, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ограничения токов',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildCurrentLimitField(
              label: 'Максимальный заряд ток',
              value: settings?.maxChargeA?.toString() ?? '60',
              unit: 'A',
              onSaved: (value) async {
                try {
                  final apiService = ref.read(apiServiceProvider);
                  await apiService.setCurrentLimits(widget.deviceId, {
                    'max_charge_a': double.parse(value),
                  });
                  _loadSettings();
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ошибка: $e')),
                    );
                  }
                }
              },
            ),
            const SizedBox(height: 16),
            _buildCurrentLimitField(
              label: 'Максимальный разряд ток',
              value: settings?.maxDischargeA?.toString() ?? '80',
              unit: 'A',
              onSaved: (value) async {
                try {
                  final apiService = ref.read(apiServiceProvider);
                  await apiService.setCurrentLimits(widget.deviceId, {
                    'max_discharge_a': double.parse(value),
                  });
                  _loadSettings();
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ошибка: $e')),
                    );
                  }
                }
              },
            ),
            const SizedBox(height: 16),
            _buildCurrentLimitField(
              label: 'Ток зарядки от сети',
              value: settings?.gridChargeA?.toString() ?? '40',
              unit: 'A',
              onSaved: (value) async {
                try {
                  final apiService = ref.read(apiServiceProvider);
                  await apiService.setCurrentLimits(widget.deviceId, {
                    'grid_charge_a': double.parse(value),
                  });
                  _loadSettings();
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ошибка: $e')),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLimitField({
    required String label,
    required String value,
    required String unit,
    required Function(String) onSaved,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(label),
        ),
        SizedBox(
          width: 100,
          child: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: value,
              suffixText: unit,
            ),
            keyboardType: TextInputType.number,
            onSubmitted: (newValue) {
              if (newValue.isNotEmpty) {
                onSaved(newValue);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimeOfUseSetting() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.schedule, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Time of Use',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Настройка тарифных периодов',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: settings?.touEnabled ?? false,
                  onChanged: (value) async {
                    try {
                      final apiService = ref.read(apiServiceProvider);
                      await apiService.setTimeOfUse(widget.deviceId, {
                        'enabled': value,
                        'slots': settings?.touSlots ?? [],
                      });
                      _loadSettings();
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Ошибка: $e')),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
            if (settings?.touEnabled ?? false) ...[
              const SizedBox(height: 16),
              Text(
                'Периоды тарифов',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              if (settings?.touSlots != null && settings!.touSlots!.isNotEmpty)
                Column(
                  children: (settings!.touSlots as List).map((slot) {
                    return ListTile(
                      title: Text('Период ${slot['id'] ?? ''}'),
                      subtitle: Text('${slot['start_time'] ?? ''} - ${slot['end_time'] ?? ''}'),
                    );
                  }).toList(),
                )
              else
                const Text('Нет настроенных периодов'),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResetButton() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.restore, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Сброс настроек',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Вернуть настройки устройства к значениям по умолчанию',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                try {
                  final apiService = ref.read(apiServiceProvider);
                  await apiService.resetDeviceSettings(widget.deviceId);
                  _loadSettings();
                  
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Настройки сброшены')),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ошибка: $e')),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Сбросить настройки'),
            ),
          ],
        ),
      ),
    );
  }
}