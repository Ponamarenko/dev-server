import 'package:json_annotation/json_annotation.dart';

part 'device_model.g.dart';

@JsonSerializable()
class Device {
  final String id;
  final String name;
  final String transportMode;
  final String? bleMac;
  final String? solarmanIp;
  final int modbusSlaveId;
  final DateTime? lastSeen;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  Device({
    required this.id,
    required this.name,
    required this.transportMode,
    this.bleMac,
    this.solarmanIp,
    this.modbusSlaveId = 1,
    this.lastSeen,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceToJson(this);

  Device copyWith({
    String? id,
    String? name,
    String? transportMode,
    String? bleMac,
    String? solarmanIp,
    int? modbusSlaveId,
    DateTime? lastSeen,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      transportMode: transportMode ?? this.transportMode,
      bleMac: bleMac ?? this.bleMac,
      solarmanIp: solarmanIp ?? this.solarmanIp,
      modbusSlaveId: modbusSlaveId ?? this.modbusSlaveId,
      lastSeen: lastSeen ?? this.lastSeen,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get status {
    if (lastSeen == null) return 'offline';
    final now = DateTime.now();
    final difference = now.difference(lastSeen!);
    
    if (difference.inSeconds < 60) return 'online';
    if (difference.inMinutes < 60) return 'recent';
    return 'offline';
  }

  String get statusText {
    switch (status) {
      case 'online':
        return 'Online';
      case 'recent':
        return 'Recent';
      default:
        return 'Offline';
    }
  }

  Color get statusColor {
    switch (status) {
      case 'online':
        return Colors.green;
      case 'recent':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }
}

@JsonSerializable()
class TelemetryData {
  final int ts;
  final int? inverterSn;
  final String? state;
  final String? alarm;
  final String? fault;
  final PVData? pv;
  final BatteryData? battery;
  final GridData? grid;
  final LoadData? load;
  final TempData? temp;
  
  TelemetryData({
    required this.ts,
    this.inverterSn,
    this.state,
    this.alarm,
    this.fault,
    this.pv,
    this.battery,
    this.grid,
    this.load,
    this.temp,
  });

  factory TelemetryData.fromJson(Map<String, dynamic> json) => _$TelemetryDataFromJson(json);
  Map<String, dynamic> toJson() => _$TelemetryDataToJson(this);

  DateTime get timestamp => DateTime.fromMillisecondsSinceEpoch(ts * 1000);
}

@JsonSerializable()
class PVData {
  final double? pv1W;
  final double? pv1V;
  final double? pv1A;
  final double? pv2W;
  final double? pv2V;
  final double? pv2A;
  final double? todayKwh;
  final double? totalKwh;
  
  PVData({
    this.pv1W,
    this.pv1V,
    this.pv1A,
    this.pv2W,
    this.pv2V,
    this.pv2A,
    this.todayKwh,
    this.totalKwh,
  });

  factory PVData.fromJson(Map<String, dynamic> json) => _$PVDataFromJson(json);
  Map<String, dynamic> toJson() => _$PVDataToJson(this);

  double get totalPower => (pv1W ?? 0) + (pv2W ?? 0);
}

@JsonSerializable()
class BatteryData {
  final double? soc;
  final double? voltageV;
  final double? currentA;
  final double? powerW;
  final double? tempC;
  final double? todayChargeKwh;
  final double? todayDischargeKwh;
  
  BatteryData({
    this.soc,
    this.voltageV,
    this.currentA,
    this.powerW,
    this.tempC,
    this.todayChargeKwh,
    this.todayDischargeKwh,
  });

  factory BatteryData.fromJson(Map<String, dynamic> json) => _$BatteryDataFromJson(json);
  Map<String, dynamic> toJson() => _$BatteryDataToJson(this);

  String get socFormatted => '${soc?.toStringAsFixed(0) ?? 0}%';
  String get voltageFormatted => '${voltageV?.toStringAsFixed(1) ?? 0.0}V';
  String get currentFormatted => '${currentA?.toStringAsFixed(1) ?? 0.0}A';
  String get powerFormatted => '${powerW?.toStringAsFixed(0) ?? 0}W';
  String get tempFormatted => '${tempC?.toStringAsDecimal(1) ?? 0.0}°C';
}

@JsonSerializable()
class GridData {
  final double? voltageV;
  final double? freqHz;
  final double? powerW;
  final double? ctPowerW;
  final bool? relay;
  final double? todayImportKwh;
  final double? todayExportKwh;
  
  GridData({
    this.voltageV,
    this.freqHz,
    this.powerW,
    this.ctPowerW,
    this.relay,
    this.todayImportKwh,
    this.todayExportKwh,
  });

  factory GridData.fromJson(Map<String, dynamic> json) => _$GridDataFromJson(json);
  Map<String, dynamic> toJson() => _$GridDataToJson(this);

  String get voltageFormatted => '${voltageV?.toStringAsDecimal(1) ?? 0.0}V';
  String get freqFormatted => '${freqHz?.toStringAsDecimal(2) ?? 0.00}Hz';
  String get powerFormatted => '${powerW?.toStringAsDecimal(0) ?? 0}W';
  String get ctPowerFormatted => '${ctPowerW?.toStringAsDecimal(0) ?? 0}W';
}

@JsonSerializable()
class LoadData {
  final double? powerW;
  final double? inverterW;
  final double? todayKwh;
  
  LoadData({
    this.powerW,
    this.inverterW,
    this.todayKwh,
  });

  factory LoadData.fromJson(Map<String, dynamic> json) => _$LoadDataFromJson(json);
  Map<String, dynamic> toJson() => _$LoadDataToJson(this);

  String get powerFormatted => '${powerW?.toStringAsDecimal(0) ?? 0}W';
}

@JsonSerializable()
class TempData {
  final double? dcC;
  final double? acC;
  
  TempData({
    this.dcC,
    this.acC,
  });

  factory TempData.fromJson(Map<String, dynamic> json) => _$TempDataFromJson(json);
  Map<String, dynamic> toJson() => _$TempDataToJson(this);

  String get dcFormatted => '${dcC?.toStringAsDecimal(1) ?? 0.0}°C';
  String get acFormatted => '${acC?.toStringAsDecimal(1) ?? 0.0}°C';
}

@JsonSerializable()
class DeviceSettings {
  final String? workMode;
  final String? energyPattern;
  final bool? gridCharge;
  final bool? generatorCharge;
  final double? maxChargeA;
  final double? maxDischargeA;
  final double? gridChargeA;
  final bool? touEnabled;
  final List<dynamic>? touSlots;
  
  DeviceSettings({
    this.workMode,
    this.energyPattern,
    this.gridCharge,
    this.generatorCharge,
    this.maxChargeA,
    this.maxDischargeA,
    this.gridChargeA,
    this.touEnabled,
    this.touSlots,
  });

  factory DeviceSettings.fromJson(Map<String, dynamic> json) => _$DeviceSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceSettingsToJson(this);
}