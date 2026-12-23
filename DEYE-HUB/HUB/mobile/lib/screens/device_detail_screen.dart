import 'package:flutter/material.dart';
import 'package:deye_hub/models/device_model.dart';
import 'package:deye_hub/services/api_service.dart';
import 'package:deye_hub/widgets/telemetry_chart.dart';
import 'package:deye_hub/widgets/settings_panel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DeviceDetailScreen extends ConsumerStatefulWidget {
  final String deviceId;

  const DeviceDetailScreen({super.key, required this.deviceId});

  @override
  ConsumerState<DeviceDetailScreen> createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends ConsumerState<DeviceDetailScreen> {
  Device? device;
  TelemetryData? telemetry;
  bool isLoading = true;
  String? errorMessage;
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _loadData();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      
      // Загрузка информации об устройстве
      final deviceInfo = await apiService.getDevice(widget.deviceId);
      
      // Загрузка последней телеметрии
      final latestTelemetry = await apiService.getLatestTelemetry(widget.deviceId);
      
      setState(() {
        device = deviceInfo;
        telemetry = latestTelemetry;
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
    return Scaffold(
      appBar: AppBar(
        title: Text(device?.name ?? 'Устройство'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) async {
              switch (value) {
                case 'refresh':
                  setState(() => isLoading = true);
                  await _loadData();
                  break;
                case 'ping':
                  await _pingDevice();
                  break;
                case 'restart':
                  await _restartDevice();
                  break;
                case 'settings':
                  _showSettingsDialog();
                  break;
              }
            },
            items: const [
              PopupMenuItem(value: 'refresh', child: Text('Обновить')),
              PopupMenuItem(value: 'ping', child: Text('Проверить доступность')),
              PopupMenuItem(value: 'restart', child: Text('Перезагрузить')),
              PopupMenuItem(value: 'settings', child: Text('Настройки')),
            ],
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? _buildErrorWidget()
              : _buildMainContent(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentPage,
        onTap: (index) {
          setState(() {
            _currentPage = index;
          });
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Телеметрия',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: 'Графики',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Настройки',
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Ошибка загрузки данных',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(errorMessage!),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadData,
            child: const Text('Попробовать снова'),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    if (device == null) {
      return const Center(child: Text('Информация об устройстве недоступна'));
    }

    return PageView(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildTelemetryView(),
        _buildChartsView(),
        _buildSettingsView(),
      ],
    );
  }

  Widget _buildTelemetryView() {
    if (telemetry == null) {
      return const Center(child: Text('Нет данных телеметрии'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDeviceStatus(),
          const SizedBox(height: 24),
          _buildTelemetryGrid(),
          const SizedBox(height: 24),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _buildDeviceStatus() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: device!.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    device!.status == 'online' ? Icons.wifi : Icons.wifi_off,
                    color: device!.statusColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        device!.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        'ID: ${device!.id}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  device!.statusText,
                  style: TextStyle(
                    color: device!.statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Последнее обновление: ${_formatTimestamp(telemetry!.timestamp)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTelemetryGrid() {
    if (telemetry == null) return const SizedBox.shrink();

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildTelemetryCard(
          title: 'Мощность PV',
          value: '${telemetry!.pv?.totalPower?.toStringAsFixed(0) ?? 0}W',
          icon: Icons.solar_power,
          color: Colors.orange,
        ),
        _buildTelemetryCard(
          title: 'Заряд батареи',
          value: telemetry!.battery?.socFormatted ?? '0%',
          icon: Icons.battery_full,
          color: Colors.green,
        ),
        _buildTelemetryCard(
          title: 'Мощность сети',
          value: '${telemetry!.grid?.powerFormatted ?? 0}W',
          icon: Icons.power,
          color: Colors.blue,
        ),
        _buildTelemetryCard(
          title: 'Мощность нагрузки',
          value: '${telemetry!.load?.powerFormatted ?? 0}W',
          icon: Icons.device_thermostat,
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildTelemetryCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _pingDevice,
            icon: const Icon(Icons.ping),
            label: const Text('Проверить'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _restartDevice,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Перезагрузить'),
          ),
        ),
      ],
    );
  }

  Widget _buildChartsView() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Графики телеметрии',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          TelemetryChart(),
        ],
      ),
    );
  }

  Widget _buildSettingsView() {
    return SettingsPanel(deviceId: widget.deviceId);
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inSeconds < 60) {
      return 'только что';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} мин назад';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ч назад';
    } else {
      return DateFormat('dd.MM.yyyy HH:mm').format(timestamp);
    }
  }

  Future<void> _pingDevice() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      await apiService.pingDevice(widget.deviceId);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Проверка отправлена')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    }
  }

  Future<void> _restartDevice() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      await apiService.restartDevice(widget.deviceId);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Команда перезагрузки отправлена')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    }
  }

  void _showSettingsDialog() {
    // TODO: Реализация диалога настроек
  }
}