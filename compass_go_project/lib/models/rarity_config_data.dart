class RarityConfigData {
  final int printTime;
  final int researchCost;
  final double blueprintChance;
  final int resourceCount;

  RarityConfigData({
    required this.printTime,
    required this.researchCost,
    required this.blueprintChance,
    required this.resourceCount,
  });

  factory RarityConfigData.fromJson(Map<String, dynamic> json) {
    return RarityConfigData(
      printTime: (json['printTime'] as num).toInt(),
      researchCost: (json['researchCost'] as num).toInt(),
      blueprintChance: (json['blueprintChance'] as num).toDouble(),
      resourceCount: (json['resourceCount'] as num).toInt(),
    );
  }
}
