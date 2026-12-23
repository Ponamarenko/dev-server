import 'package:flutter/material.dart';
import 'package:deye_hub/models/device_model.dart';

class DeviceCard extends StatelessWidget {
  final Device device;
  final VoidCallback onTap;

  const DeviceCard({
    super.key,
    required this.device,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getStatusIcon(),
                      color: _getStatusColor(),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device.name,
                          style: Theme.of(context).textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'ID: ${device.id}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      device.statusText,
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTransportInfo(),
              const SizedBox(height: 16),
              _buildLastSeen(),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (device.status) {
      case 'online':
        return Colors.green;
      case 'recent':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _getStatusIcon() {
    switch (device.status) {
      case 'online':
        return Icons.wifi;
      case 'recent':
        return Icons.wifi;
      default:
        return Icons.wifi_off;
    }
  }

  Widget _buildTransportInfo() {
    IconData icon;
    String label;
    Color color;

    switch (device.transportMode) {
      case 'ble':
        icon = Icons.bluetooth;
        label = 'BLE';
        color = Colors.blue;
        break;
      case 'wifi_solarman':
        icon = Icons.wifi;
        label = 'Wi-Fi';
        color = Colors.orange;
        break;
      case 'rs485':
        icon = Icons.settings_ethernet;
        label = 'RS-485';
        color = Colors.purple;
        break;
      default:
        icon = Icons.device_unknown;
        label = 'Неизвестно';
        color = Colors.grey;
    }

    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLastSeen() {
    if (device.lastSeen == null) {
      return Text(
        'Не было подключений',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.grey,
        ),
      );
    }

    final now = DateTime.now();
    final lastSeen = device.lastSeen!;
    final difference = now.difference(lastSeen);

    String timeAgo;
    if (difference.inSeconds < 60) {
      timeAgo = 'только что';
    } else if (difference.inMinutes < 60) {
      timeAgo = '${difference.inMinutes} мин назад';
    } else if (difference.inHours < 24) {
      timeAgo = '${difference.inHours} ч назад';
    } else {
      timeAgo = '${difference.inDays} дн назад';
    }

    return Row(
      children: [
        Icon(Icons.access_time, color: Colors.grey, size: 16),
        const SizedBox(width: 4),
        Text(
          'Последнее подключение: $timeAgo',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}