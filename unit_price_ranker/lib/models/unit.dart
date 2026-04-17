// Used to organize unit options based on unit category

enum UnitCategory { weight, volume, length, area, count }

enum Unit {
  // Weight
  milligram,
  gram,
  kilogram,
  pound,
  ounce,

  // Volume
  milliliter,
  liter,

  // Length
  millimeter,
  centimeter,
  meter,
  inch,
  foot,

  // Area
  squareMillimeter,
  squareCentimeter,
  squareMeter,
  squareInch,
  squareFoot,

  // Count
  piece,
}

extension UnitCategoryExt on Unit {
  UnitCategory get category {
    switch (this) {
      // Weight
      case Unit.milligram:
      case Unit.gram:
      case Unit.kilogram:
      case Unit.pound:
      case Unit.ounce:
        return UnitCategory.weight;

      // Volume
      case Unit.milliliter:
      case Unit.liter:
        return UnitCategory.volume;

      // Length
      case Unit.millimeter:
      case Unit.centimeter:
      case Unit.meter:
      case Unit.inch:
      case Unit.foot:
        return UnitCategory.length;

      // Area
      case Unit.squareMillimeter:
      case Unit.squareCentimeter:
      case Unit.squareMeter:
      case Unit.squareInch:
      case Unit.squareFoot:
        return UnitCategory.area;

      // Count
      case Unit.piece:
        return UnitCategory.count;
    }
  }
}
