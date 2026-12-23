import 'package:flutter/material.dart';
import 'package:deye_hub/models/device_model.dart';
import 'package:deye_hub/screens/device_detail_screen.dart';
import 'package:deye_hub/widgets/device_card.dart';
import 'package:deye_hub/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<Device> devices = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDevices();
  }

  Future<void> _loadDevices() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      final deviceList = await apiService.getDevices();
      
      setState(() {
        devices = deviceList;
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
        title: const Text('Deye Hub'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDevices,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddDeviceDialog(),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? _buildErrorWidget()
              : devices.isEmpty
                  ? _buildEmptyState()
                  : _buildDeviceList(),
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
            'Ошибка загрузки устройств',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(errorMessage!),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loadDevices,
            child: const Text('Попробовать снова'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.devices_other, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'Нет устройств',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
            const Text('Добавьте ваше первое устройство для мониторинга'),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _showAddDeviceDialog,
            icon: const Icon(Icons.add),
            label: const Text('Добавить устройство'),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceList() {
    return RefreshIndicator(
      onRefresh: _loadDevices,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final device = devices[index];
          return DeviceCard(
            device: device,
            onTap: () => _navigateToDeviceDetail(device),
          );
        },
      ),
    );
  }

  void _navigateToDeviceDetail(Device device) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeviceDetailScreen(deviceId: device.id),
      ),
    ).then((_) => _loadDevices()); // Обновляем список при возврате
  }

  void _showAddDeviceDialog() {
    showDialog(
      context: context,
      builder: (context) => const AddDeviceDialog(),
    );
  }
}

class AddDeviceDialog extends StatefulWidget {
  const AddDeviceDialog({super.key});

  @override
  State<AddDeviceDialog> createState() => _AddDeviceDialogState();
}

class _AddDeviceDialogState extends State<AddDeviceDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _deviceIdController = TextEditingController();
  String _selectedTransportMode = 'ble';

  @override
  void dispose() {
    _nameController.dispose();
    _deviceIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Добавить устройство'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _deviceIdController,
              decoration: const InputDecoration(
                labelText: 'ID устройства',
                hintText: 'deye-001',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введите ID устройства';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Название устройства',
                hintText: 'Мой инвертор',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введите название устройства';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedTransportMode,
              decoration: const InputDecoration(
                labelText: 'Транспорт',
              ),
              items: const [
                DropdownMenuItem(value: 'ble', child: Text('BLE (WiBLE)')),
                DropdownMenuItem(value: 'wifi_solarman', child: Text('Wi-Fi Solarman')),
                DropdownMenuItem(value: 'rs485', child: Text('RS-485')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedTransportMode = value!;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        ElevatedButton(
          onPressed: _addDevice,
          child: const Text('Добавить'),
        ),
      ],
    );
  }

  Future<void> _addDevice() async {
    if (_formKey.currentState!.validate()) {
      try {
        final apiService = ref.read(apiServiceProvider);
        await apiService.createDevice({
          'id': _deviceIdController.text,
          'name': _nameController.text,
          'transport_mode': _selectedTransportMode,
        });
        
        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Устройство добавлено')),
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
  }
}