# Unit Converter App

A cross-platform unit converter application built with Flutter.

## Overview

This application allows users to convert values between different units of measurement across multiple categories. It features a clean, modern UI with smooth animations and an intuitive workflow.

## Features

- **10 Conversion Categories**: Length, Weight, Temperature, Area, Volume, Speed, Time, Data Storage, Pressure, and Energy
- **Comprehensive Unit Support**: Each category includes all commonly used units (e.g., metric, imperial, scientific)
- **Real-time Conversion**: Results update instantly as you type
- **Unit Swap**: One-tap button to reverse the conversion direction
- **Quick Values**: Predefined values (1, 5, 10, 25, 50, 100) for fast input
- **Copy Result**: Copy converted values to clipboard with a single tap
- **Conversion History**: Save and review past conversions
- **Search Categories**: Filter categories by name on the home screen
- **Smooth Animations**: Staggered card animations, swap rotation, and result transitions

## Category Details

| Category    | Units Included                                          |
|-------------|---------------------------------------------------------|
| Length      | km, m, cm, mm, µm, mile, yard, foot, inch, nautical mi |
| Weight      | ton, kg, g, mg, µg, lb, oz, stone                      |
| Temperature | Celsius, Fahrenheit, Kelvin                             |
| Area        | km², m², cm², mm², hectare, acre, mi², yd², ft², in²   |
| Volume      | m³, L, mL, cm³, gallon, quart, pint, cup, fl oz, tbsp  |
| Speed       | m/s, km/h, mph, knot, ft/s, speed of light             |
| Time        | year, month, week, day, hour, minute, second, ms, µs   |
| Data        | TB, GB, MB, KB, B, bit, GiB, MiB, KiB                  |
| Pressure    | Pa, kPa, MPa, bar, atm, psi, Torr                      |
| Energy      | J, kJ, cal, kcal, Wh, kWh, eV, BTU                     |

## Project Structure

```
lib/
├── main.dart                    # App entry point and theme configuration
├── models/
│   └── conversion_model.dart    # Data models for categories, units, and results
├── utils/
│   └── conversion_data.dart     # All unit data and conversion logic
└── screens/
    ├── home_screen.dart         # Main grid screen with category cards
    ├── converter_screen.dart    # Conversion interface screen
    └── history_screen.dart      # Saved conversions history screen
```

## Getting Started

### Prerequisites

- Flutter SDK 3.0.0 or higher
- Dart SDK 3.0.0 or higher
- Android Studio or VS Code with Flutter extension

### Running the App

1. Clone or download the project
2. Navigate to the project directory:
   ```
   cd unit_converter
   ```
3. Install dependencies:
   ```
   flutter pub get
   ```
4. Run the app:
   ```
   flutter run
   ```

### Building for Release

**Android APK:**
```
flutter build apk --release
```

**Android App Bundle:**
```
flutter build appbundle --release
```

**iOS (macOS required):**
```
flutter build ios --release
```

## Dependencies

- `flutter`: Core framework
- `google_fonts`: Poppins and Source Code Pro fonts
- `cupertino_icons`: iOS-style icons

## Conversion Logic

All non-temperature conversions use a base unit approach: the input value is first converted to a base unit (e.g., meters for length, grams for weight), then converted from that base unit to the target unit using multiplication and division factors.

Temperature conversion uses the formula:
1. Convert input to Celsius using: `celsius = (value + fromOffset) × fromFactor`
2. Convert Celsius to target unit using: `result = (celsius / toFactor) - toOffset`

## Internship Task Submission

**Developer**: [Your Name]  
**Institution**: [Your Institution]  
**Technology Stack**: Flutter (Dart), Material Design 3  
**Platform**: Android & iOS (Cross-platform)
