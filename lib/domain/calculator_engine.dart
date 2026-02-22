import 'dart:math';

import 'calc_result.dart';

/// Двигун розрахунків (відповідає Android CalculatorEngine).
class CalculatorEngine {
  static CalcResult calculate(
    int numberOfConnections,
    double damagesEmergency,
    double damagesPlanned,
  ) {
    // Базові константи
    const b110kBOmega = 0.01;
    const b110kBT = 30.0;
    const pl110kBOmega = 0.07;
    const pl110kBT = 10.0;
    const t110kBOmega = 0.015;
    const t110kBT = 100.0;
    const b10kBOmega = 0.02;
    const b10kBT = 15.0;
    const prefTires10kBOmega = 0.03;
    const prefTires10kBT = 2.0;

    // single cycle system omega
    final singleCycleSystemOmega = b110kBOmega +
        pl110kBOmega +
        t110kBOmega +
        b10kBOmega +
        (prefTires10kBOmega * numberOfConnections);

    // single cycle system t
    final singleCycleSystemT = (b110kBOmega * b110kBT +
            pl110kBOmega * pl110kBT +
            t110kBOmega * t110kBT +
            b10kBOmega * b10kBT +
            (prefTires10kBOmega * numberOfConnections * prefTires10kBT)) /
        singleCycleSystemOmega;

    // коеф. аварійного простою
    final singleCycleKoeffEmergencyDowntime =
        (singleCycleSystemOmega * singleCycleSystemT / 8760.0);

    // коеф. планового простою
    const singleCycleKoeffPlannedDowntime = (1.2 * 43 / 8760.0);

    // two single cycle system
    final twoSingleCycleSystemOmega = 2 *
        singleCycleSystemOmega *
        (singleCycleKoeffEmergencyDowntime + singleCycleKoeffPlannedDowntime);

    // two cycle system
    final twoCycleSystemOmega = twoSingleCycleSystemOmega + 0.02;

    // Task 3.2
    const t35kBOmega = 0.01;
    const t35kBT = 0.045;

    final mathExpectationEmergencyUnderRelease =
        (t35kBOmega * t35kBT * 5.12 * pow(10.0, 3.0) * 6451);

    final mathExpectationPlannedUnderRelease =
        (4 * pow(10.0, -3.0) * 5.12 * pow(10.0, 3.0) * 6451 + 300);

    final mathExpectationLosses = (damagesEmergency *
            mathExpectationEmergencyUnderRelease +
        damagesPlanned * mathExpectationPlannedUnderRelease);

    return CalcResult(
      singleCycleSystemOmega: singleCycleSystemOmega,
      singleCycleSystemT: singleCycleSystemT,
      singleCycleKoeffEmergencyDowntime: singleCycleKoeffEmergencyDowntime,
      singleCycleKoeffPlannedDowntime: singleCycleKoeffPlannedDowntime,
      twoSingleCycleSystemOmega: twoSingleCycleSystemOmega,
      twoCycleSystemOmega: twoCycleSystemOmega,
      mathExpectationEmergencyUnderRelease:
          mathExpectationEmergencyUnderRelease,
      mathExpectationPlannedUnderRelease: mathExpectationPlannedUnderRelease,
      mathExpectationLosses: mathExpectationLosses,
    );
  }
}
