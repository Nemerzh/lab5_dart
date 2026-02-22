/// Результат розрахунку калькулятора (відповідає Android CalcResult).
class CalcResult {
  final double singleCycleSystemOmega;
  final double singleCycleSystemT;
  final double singleCycleKoeffEmergencyDowntime;
  final double singleCycleKoeffPlannedDowntime;
  final double twoSingleCycleSystemOmega;
  final double twoCycleSystemOmega;
  final double mathExpectationEmergencyUnderRelease;
  final double mathExpectationPlannedUnderRelease;
  final double mathExpectationLosses;

  const CalcResult({
    required this.singleCycleSystemOmega,
    required this.singleCycleSystemT,
    required this.singleCycleKoeffEmergencyDowntime,
    required this.singleCycleKoeffPlannedDowntime,
    required this.twoSingleCycleSystemOmega,
    required this.twoCycleSystemOmega,
    required this.mathExpectationEmergencyUnderRelease,
    required this.mathExpectationPlannedUnderRelease,
    required this.mathExpectationLosses,
  });
}
