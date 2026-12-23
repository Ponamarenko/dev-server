import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:deye_hub/models/device_model.dart';
import 'package:deye_hub/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class TelemetryChart extends ConsumerStatefulWidget {
  const TelemetryChart({super.key});

  @override
  ConsumerState<TelemetryChart> createState() => _TelemetryChartState();
}

class _TelemetryChartState extends ConsumerState<TelemetryChart> {
  List<TelemetryData> telemetryData = [];
  bool isLoading = true;
  String? errorMessage;
  String selectedMetric = 'pv1_w';
  String selectedPeriod = '24h';
  String selectedAggregation = 'avg';

  @override
  void initState() {
    super.initState();
    _loadTelemetryData();
  }

  Future<void> _loadTelemetryData() async {
    try {
      // В реальном приложении здесь будет deviceId
      final deviceId = 'example-device';
      final apiService = ref.read(apiServiceProvider);
      
      final data = await apiService.getTelemetry(
        deviceId,
        period: selectedPeriod,
        limit: 100,
      );
      
      setState(() {
        telemetryData = data;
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
    return Column(
      children: [
        _buildControls(),
        const SizedBox(height: 16),
        _buildChart(),
      ],
    );
  }

  Widget _buildControls() {
    return Row(
      children: [
        Expanded(
          child: DropdownButton<String>(
            value: selectedMetric,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedMetric = value;
                });
              }
            },
            items: const [
              DropdownMenuItem(value: 'pv1_w', child: Text('Мощность PV1')),
              DropdownMenuItem(value: 'pv2_w', child: Text('Мощность PV2')),
              DropdownMenuItem(value: 'battery_soc', child: Text('Заряд батареи')),
              DropdownMenuItem(value: 'grid_power_w', child: Text('Мощность сети')),
              DropdownMenuItem(value: 'load_power_w', child: Text('Мощность нагрузки')),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: DropdownButton<String>(
            value: selectedPeriod,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedPeriod = value;
                  _loadTelemetryData();
                });
              }
            },
            items: const [
              DropdownMenuItem(value: '1h', child: Text('1 час')),
              DropdownMenuItem(value: '24h', child: Text('24 часа')),
              DropdownMenuItem(value: '7d', child: Text('7 дней')),
              DropdownMenuItem(value: '30d', child: Text('30 дней')),
            ],
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: _loadTelemetryData,
          icon: const Icon(Icons.refresh),
        ),
      ],
    );
  }

  Widget _buildChart() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Text('Ошибка: $errorMessage'),
      );
    }

    if (telemetryData.isEmpty) {
      return const Center(child: Text('Нет данных для отображения'));
    }

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: true,
            getDrawingVerticalLine: (value) {
              return FlLine(
                color: Colors.grey.withOpacity(0.3),
                strokeWidth: 1,
              );
            },
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.grey.withOpacity(0.3),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= 0 && value.toInt() < telemetryData.length) {
                    final timestamp = telemetryData[value.toInt()].timestamp;
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        DateFormat.Hm().format(timestamp),
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  return Text(
                    _formatYAxis(value),
                    style: const TextStyle(fontSize: 10),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: telemetryData.length.toDouble() - 1,
          minY: 0,
          maxY: _calculateMaxY(),
          lineBarsData: [
            LineChartBarData(
              spots: _getDataPoints(),
              isCurved: true,
              color: _getMetricColor(),
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 3,
                    color: _getMetricColor(),
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                color: _getMetricColor().withOpacity(0.2),
              ),
            ),
          ],
        ),
        duration: const Duration(milliseconds: 250),
      ),
    );
  }

  List<FlSpot> _getDataPoints() {
    return telemetryData.asMap().entries.map((entry) {
      final index = entry.key;
      final data = entry.value;
      final value = _getMetricValue(data);
      return FlSpot(index.toDouble(), value);
    }).toList();
  }

  double _getMetricValue(TelemetryData data) {
    switch (selectedMetric) {
      case 'pv1_w':
        return data.pv?.pv1W ?? 0;
      case 'pv2_w':
        return data.pv?.pv2W ?? 0;
      case 'battery_soc':
        return data.battery?.soc ?? 0;
      case 'grid_power_w':
        return data.grid?.powerW?.abs() ?? 0;
      case 'load_power_w':
        return data.load?.powerW ?? 0;
      default:
        return 0;
    }
  }

  double _calculateMaxY() {
    final values = telemetryData.map((data) => _getMetricValue(data)).toList();
    if (values.isEmpty) return 100;
    
    final max = values.reduce((a, b) => a > b ? a : b);
    return (max * 1.2).ceilToDouble();
  }

  Color _getMetricColor() {
    switch (selectedMetric) {
      case 'pv1_w':
      case 'pv2_w':
        return Colors.orange;
      case 'battery_soc':
        return Colors.green;
      case 'grid_power_w':
        return Colors.blue;
      case 'load_power_w':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _formatYAxis(double value) {
    switch (selectedMetric) {
      case 'pv1_w':
      case 'pv2_w':
      case 'grid_power_w':
      case 'load_power_w':
        return '${value.toInt()}W';
      case 'battery_soc':
        return '${value.toInt()}%';
      default:
        return value.toInt().toString();
    }
  }
}