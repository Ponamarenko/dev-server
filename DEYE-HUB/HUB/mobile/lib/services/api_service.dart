import 'package:dio/dio.dart';
import 'package:deye_hub/models/device_model.dart';

class ApiService {
  final Dio _dio;
  final String _baseUrl = 'http://localhost:8000/api/v1';

  ApiService() : _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  ));

  // Метод для установки заголовков аутентификации
  void setAuthHeader(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  // === Устройства ===
  Future<List<Device>> getDevices() async {
    try {
      final response = await _dio.get('/devices');
      final List<dynamic> data = response.data['devices'];
      return data.map((json) => Device.fromJson(json)).toList();
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Device> getDevice(String deviceId) async {
    try {
      final response = await _dio.get('/devices/$deviceId');
      return Device.fromJson(response.data);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Device> createDevice(Map<String, dynamic> deviceData) async {
    try {
      final response = await _dio.post('/devices', data: deviceData);
      return Device.fromJson(response.data);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Device> updateDevice(String deviceId, Map<String, dynamic> deviceData) async {
    try {
      final response = await _dio.put('/devices/$deviceId', data: deviceData);
      return Device.fromJson(response.data);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteDevice(String deviceId) async {
    try {
      await _dio.delete('/devices/$deviceId');
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> pingDevice(String deviceId) async {
    try {
      await _dio.post('/devices/$deviceId/ping');
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> restartDevice(String deviceId) async {
    try {
      await _dio.post('/devices/$deviceId/restart');
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  // === Телеметрия ===
  Future<TelemetryData> getLatestTelemetry(String deviceId) async {
    try {
      final response = await _dio.get('/telemetry/$deviceId/latest');
      return TelemetryData.fromJson(response.data['data']);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<TelemetryData>> getTelemetry(String deviceId, 
      {DateTime? startTime, DateTime? endTime, int limit = 100}) async {
    try {
      final params = <String, dynamic>{
        'limit': limit.toString(),
      };
      
      if (startTime != null) {
        params['start_time'] = startTime.toIso8601String();
      }
      
      if (endTime != null) {
        params['end_time'] = endTime.toIso8601String();
      }
      
      final response = await _dio.get('/telemetry/$deviceId', queryParameters: params);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => TelemetryData.fromJson(json)).toList();
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Map<String, dynamic>> getTelemetryStats(String deviceId, String period) async {
    try {
      final response = await _dio.get('/telemetry/$deviceId/stats?period=$period');
      return response.data;
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTelemetryHistory(String deviceId, 
      String metric, String period, String aggregation) async {
    try {
      final response = await _dio.get(
        '/telemetry/$deviceId/history?metric=$metric&period=$period&aggregation=$aggregation'
      );
      return List<Map<String, dynamic>>.from(response.data['data']);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getDeviceAlerts(String deviceId) async {
    try {
      final response = await _dio.get('/telemetry/$deviceId/alerts');
      return List<Map<String, dynamic>>.from(response.data['alerts']);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  // === Настройки ===
  Future<DeviceSettings> getDeviceSettings(String deviceId) async {
    try {
      final response = await _dio.get('/devices/$deviceId/settings');
      return DeviceSettings.fromJson(response.data);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<DeviceSettings> updateDeviceSettings(String deviceId, 
      Map<String, dynamic> settings) async {
    try {
      final response = await _dio.put('/devices/$deviceId/settings', data: settings);
      return DeviceSettings.fromJson(response.data);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> setWorkMode(String deviceId, String workMode) async {
    try {
      await _dio.post('/devices/$deviceId/settings/work-mode', data: {'work_mode': workMode});
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> setGridCharge(String deviceId, bool enabled) async {
    try {
      await _dio.post('/devices/$deviceId/settings/grid-charge', data: {'grid_charge': enabled});
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> setCurrentLimits(String deviceId, Map<String, double> limits) async {
    try {
      await _dio.post('/devices/$deviceId/settings/current-limits', data: limits);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> setTimeOfUse(String deviceId, Map<String, dynamic> touConfig) async {
    try {
      await _dio.post('/devices/$deviceId/settings/time-of-use', data: touConfig);
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> resetDeviceSettings(String deviceId) async {
    try {
      await _dio.post('/devices/$deviceId/settings/reset');
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }

  // === WebSocket для real-time обновлений ===
  Future<WebSocket> connectWebSocket(String deviceId) async {
    try {
      final channel = WebSocketChannel.connect(
        Uri.parse('ws://localhost:8000/ws/$deviceId'),
      );
      return channel.websocket;
    } catch (e) {
      throw Exception('Failed to connect WebSocket: $e');
    }
  }

  // === Вспомогательные методы ===
  String _handleDioError(DioError error) {
    if (error.type == DioErrorType.connectionTimeout) {
      return 'Время подключения истекло';
    } else if (error.type == DioErrorType.receiveTimeout) {
      return 'Время ожидания ответа истекло';
    } else if (error.type == DioErrorType.unknown) {
      if (error.error.toString().contains('Connection refused')) {
        return 'Сервер недоступен';
      }
      return 'Ошибка сети: ${error.message}';
    } else if (error.response?.statusCode == 401) {
      return 'Необходима аутентификация';
    } else if (error.response?.statusCode == 403) {
      return 'Доступ запрещен';
    } else if (error.response?.statusCode == 404) {
      return 'Ресурс не найден';
    } else if (error.response?.statusCode == 500) {
      return 'Внутренняя ошибка сервера';
    } else {
      return 'Ошибка: ${error.message}';
    }
  }

  // === Методы для работы с поиском ===
  Future<List<Device>> searchDevices(String query) async {
    try {
      final response = await _dio.get('/devices/search?query=$query');
      final List<dynamic> data = response.data['devices'];
      return data.map((json) => Device.fromJson(json)).toList();
    } on DioError catch (e) {
      throw _handleDioError(e);
    }
  }
}

// Провайдер для доступа к ApiService
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});