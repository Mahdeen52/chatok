class ScenarioOverrides {
  const ScenarioOverrides({
    this.rainfallDeltaMm = 0,
    this.temperatureDeltaC = 0,
    this.salinityEc,
  });

  final double rainfallDeltaMm;
  final double temperatureDeltaC;
  final double? salinityEc;

  bool get isBaseline =>
      rainfallDeltaMm == 0 && temperatureDeltaC == 0 && salinityEc == null;

  ScenarioOverrides copyWith({
    double? rainfallDeltaMm,
    double? temperatureDeltaC,
    double? salinityEc,
    bool clearSalinity = false,
  }) {
    return ScenarioOverrides(
      rainfallDeltaMm: rainfallDeltaMm ?? this.rainfallDeltaMm,
      temperatureDeltaC: temperatureDeltaC ?? this.temperatureDeltaC,
      salinityEc: clearSalinity ? null : (salinityEc ?? this.salinityEc),
    );
  }
}
