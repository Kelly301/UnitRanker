// Used to organize unit options based on unit category.
// Resource (AI): Used to generate unit enum, UnitCategoryExt, UnitSymbolExt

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

extension UnitSymbolExt on Unit {
  String get symbol {
    switch (this) {
      // Weight
      case Unit.milligram:
        return 'mg';
      case Unit.gram:
        return 'g';
      case Unit.kilogram:
        return 'kg';
      case Unit.pound:
        return 'lb';
      case Unit.ounce:
        return 'oz';

      // Volume
      case Unit.milliliter:
        return 'mL';
      case Unit.liter:
        return 'L';

      // Length
      case Unit.millimeter:
        return 'mm';
      case Unit.centimeter:
        return 'cm';
      case Unit.meter:
        return 'm';
      case Unit.inch:
        return 'in';
      case Unit.foot:
        return 'ft';

      // Area
      case Unit.squareMillimeter:
        return 'mm²';
      case Unit.squareCentimeter:
        return 'cm²';
      case Unit.squareMeter:
        return 'm²';
      case Unit.squareInch:
        return 'in²';
      case Unit.squareFoot:
        return 'ft²';

      // Count
      case Unit.piece:
        return 'pc';
    }
  }
}
