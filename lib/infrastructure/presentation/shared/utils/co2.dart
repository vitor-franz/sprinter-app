/// Average CO₂ a gasoline passenger car emits per kilometer, in kilograms.
const _carCo2KgPerKm = 0.12;

/// Converts a distance covered without a car to the CO₂ it avoided, in
/// kilograms.
double distanceToAvoidedCo2Kg(int distanceMeters) {
  return distanceMeters / 1000 * _carCo2KgPerKm;
}

/// Converts [co2Kg] to the kilometers a car drives to emit it.
double co2ToCarDistanceKm(double co2Kg) {
  return co2Kg / _carCo2KgPerKm;
}
