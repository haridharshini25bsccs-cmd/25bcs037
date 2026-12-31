import 'dart:convert';

class CalculationRecord {
  const CalculationRecord({
    required this.id,
    required this.roofName,
    required this.areaSqM,
    required this.rainfallMm,
    required this.runoffCoefficient,
    required this.roofType,
    required this.annualLiters,
    required this.monthlyLiters,
    required this.recommendedTankLiters,
    required this.createdAt,
  });

  final String id;
  final String roofName;
  final double areaSqM;
  final double rainfallMm;
  final double runoffCoefficient;
  final String roofType;
  final double annualLiters;
  final double monthlyLiters;
  final double recommendedTankLiters;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'roofName': roofName,
        'areaSqM': areaSqM,
        'rainfallMm': rainfallMm,
        'runoffCoefficient': runoffCoefficient,
        'roofType': roofType,
        'annualLiters': annualLiters,
        'monthlyLiters': monthlyLiters,
        'recommendedTankLiters': recommendedTankLiters,
        'createdAt': createdAt.toIso8601String(),
      };

  factory CalculationRecord.fromJson(Map<String, dynamic> json) {
    return CalculationRecord(
      id: json['id'] as String,
      roofName: json['roofName'] as String,
      areaSqM: (json['areaSqM'] as num).toDouble(),
      rainfallMm: (json['rainfallMm'] as num).toDouble(),
      runoffCoefficient: (json['runoffCoefficient'] as num).toDouble(),
      roofType: json['roofType'] as String,
      annualLiters: (json['annualLiters'] as num).toDouble(),
      monthlyLiters: (json['monthlyLiters'] as num).toDouble(),
      recommendedTankLiters: (json['recommendedTankLiters'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  static String encodeList(List<CalculationRecord> items) =>
      jsonEncode(items.map((e) => e.toJson()).toList());

  static List<CalculationRecord> decodeList(String source) {
    final decoded = jsonDecode(source) as List<dynamic>;
    return decoded
        .map((e) => CalculationRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

class RoofMaterial {
  const RoofMaterial({
    required this.label,
    required this.coefficient,
    required this.description,
  });

  final String label;
  final double coefficient;
  final String description;

  static const List<RoofMaterial> presets = [
    RoofMaterial(
      label: 'Metal Sheet',
      coefficient: 0.90,
      description: 'High efficiency, smooth surface with minimal absorption.',
    ),
    RoofMaterial(
      label: 'Concrete / RCC',
      coefficient: 0.80,
      description: 'Common flat roof with good collection efficiency.',
    ),
    RoofMaterial(
      label: 'Clay / Ceramic Tile',
      coefficient: 0.75,
      description: 'Sloped tiled roofs with slight initial wetting loss.',
    ),
    RoofMaterial(
      label: 'Asphalt Shingle',
      coefficient: 0.70,
      description: 'Standard residential shingle with moderate runoff.',
    ),
    RoofMaterial(
      label: 'Gravel / Green Roof',
      coefficient: 0.50,
      description: 'Absorptive surface suited for slow filtration.',
    ),
  ];
}
