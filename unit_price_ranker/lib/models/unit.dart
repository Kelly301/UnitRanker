// Used to organize unit options based on unit category.
// Resource (AI): Used to generate unit enum, UnitCategoryExt, UnitSymbolExt, UnitConversionExt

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

extension UnitCategoryLabel on UnitCategory {
  String get label {
    switch (this) {
      case UnitCategory.weight:
        return "Weight";
      case UnitCategory.volume:
        return "Volume";
      case UnitCategory.length:
        return "Length";
      case UnitCategory.area:
        return "Area";
      case UnitCategory.count:
        return "Count";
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

extension UnitConversionExt on Unit {
  double get toBaseFactor {
    switch (this) {
      // Weight (base = gram)
      case Unit.gram:
        return 1;
      case Unit.kilogram:
        return 1000;
      case Unit.pound:
        return 453.592;
      case Unit.ounce:
        return 28.3495;
      case Unit.milligram:
        return 0.001;

      // Volume (base = milliliter)
      case Unit.milliliter:
        return 1;
      case Unit.liter:
        return 1000;

      // Length (base = meter)
      case Unit.meter:
        return 1;
      case Unit.centimeter:
        return 0.01;
      case Unit.millimeter:
        return 0.001;
      case Unit.inch:
        return 0.0254;
      case Unit.foot:
        return 0.3048;

      // Area (base = square meter)
      case Unit.squareMeter:
        return 1;
      case Unit.squareCentimeter:
        return 0.0001; // (0.01)^2
      case Unit.squareMillimeter:
        return 0.000001; // (0.001)^2
      case Unit.squareInch:
        return 0.00064516;
      case Unit.squareFoot:
        return 0.092903;

      // Count
      case Unit.piece:
        return 1;
    }
  }
}
