import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      home: const ConverterHome(),
    );
  }
}

class ConversionUnit {
  final String name;
  final String symbol;
  final double toBase;
  final double offset;

  const ConversionUnit(this.name, this.symbol, this.toBase, [this.offset = 0]);
}

class Category {
  final String name;
  final List<ConversionUnit> units;

  const Category(this.name, this.units);
}

const categories = [
  Category('Length', [
    ConversionUnit('Kilometer', 'km', 1000),
    ConversionUnit('Meter', 'm', 1),
    ConversionUnit('Centimeter', 'cm', 0.01),
    ConversionUnit('Millimeter', 'mm', 0.001),
    ConversionUnit('Mile', 'mi', 1609.344),
    ConversionUnit('Yard', 'yd', 0.9144),
    ConversionUnit('Foot', 'ft', 0.3048),
    ConversionUnit('Inch', 'in', 0.0254),
  ]),
  Category('Weight', [
    ConversionUnit('Kilogram', 'kg', 1000),
    ConversionUnit('Gram', 'g', 1),
    ConversionUnit('Milligram', 'mg', 0.001),
    ConversionUnit('Pound', 'lb', 453.592),
    ConversionUnit('Ounce', 'oz', 28.3495),
  ]),
  Category('Temperature', [
    ConversionUnit('Celsius', '°C', 1, 0),
    ConversionUnit('Fahrenheit', '°F', 5 / 9, -32),
    ConversionUnit('Kelvin', 'K', 1, -273.15),
  ]),
  Category('Volume', [
    ConversionUnit('Liter', 'L', 1),
    ConversionUnit('Milliliter', 'mL', 0.001),
    ConversionUnit('Gallon', 'gal', 3.78541),
    ConversionUnit('Cup', 'cup', 0.236588),
    ConversionUnit('Fluid Oz', 'fl oz', 0.0295735),
  ]),
  Category('Speed', [
    ConversionUnit('km/h', 'km/h', 1),
    ConversionUnit('m/s', 'm/s', 3.6),
    ConversionUnit('mph', 'mph', 1.60934),
    ConversionUnit('Knot', 'kn', 1.852),
  ]),
  Category('Time', [
    ConversionUnit('Hour', 'hr', 3600),
    ConversionUnit('Minute', 'min', 60),
    ConversionUnit('Second', 's', 1),
    ConversionUnit('Day', 'd', 86400),
    ConversionUnit('Week', 'wk', 604800),
  ]),
  Category('Area', [
    ConversionUnit('Square Meter', 'm²', 1),
    ConversionUnit('Square Km', 'km²', 1000000),
    ConversionUnit('Square Foot', 'ft²', 0.092903),
    ConversionUnit('Acre', 'ac', 4046.86),
    ConversionUnit('Hectare', 'ha', 10000),
  ]),
  Category('Data', [
    ConversionUnit('Gigabyte', 'GB', 1000000000),
    ConversionUnit('Megabyte', 'MB', 1000000),
    ConversionUnit('Kilobyte', 'KB', 1000),
    ConversionUnit('Byte', 'B', 1),
    ConversionUnit('Terabyte', 'TB', 1000000000000),
  ]),
];

double convert(double value, ConversionUnit from, ConversionUnit to, String category) {
  if (category == 'Temperature') {
    final celsius = (value + from.offset) * from.toBase;
    return (celsius / to.toBase) - to.offset;
  }
  return value * from.toBase / to.toBase;
}

String formatResult(double value) {
  if (value.abs() >= 1e9 || (value.abs() < 0.0001 && value != 0)) {
    return value.toStringAsExponential(4);
  }
  if (value == value.truncateToDouble()) return value.toStringAsFixed(0);
  String s = value.toStringAsFixed(6).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  return s;
}

class ConverterHome extends StatefulWidget {
  const ConverterHome({super.key});

  @override
  State<ConverterHome> createState() => _ConverterHomeState();
}

class _ConverterHomeState extends State<ConverterHome> {
  int _selectedCategory = 0;
  int _fromIndex = 0;
  int _toIndex = 1;
  final _controller = TextEditingController();
  String _result = '';

  Category get cat => categories[_selectedCategory];

  void _recalculate() {
    final value = double.tryParse(_controller.text);
    if (value == null) {
      setState(() => _result = '');
      return;
    }
    final out = convert(value, cat.units[_fromIndex], cat.units[_toIndex], cat.name);
    setState(() => _result = formatResult(out));
  }

  void _swap() {
    setState(() {
      final tmp = _fromIndex;
      _fromIndex = _toIndex;
      _toIndex = tmp;
      if (_result.isNotEmpty) {
        _controller.text = _result;
      }
    });
    _recalculate();
  }

  void _selectCategory(int index) {
    setState(() {
      _selectedCategory = index;
      _fromIndex = 0;
      _toIndex = 1;
      _controller.clear();
      _result = '';
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final units = cat.units;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: const Text('Unit Converter', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1565C0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
              child: Row(
                children: List.generate(categories.length, (i) {
                  final selected = i == _selectedCategory;
                  return GestureDetector(
                    onTap: () => _selectCategory(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                      decoration: BoxDecoration(
                        color: selected ? Colors.white : Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        categories[i].name,
                        style: TextStyle(
                          color: selected ? const Color(0xFF1565C0) : Colors.white,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  _UnitDropdown(
                    label: 'From',
                    units: units,
                    selectedIndex: _fromIndex,
                    onChanged: (i) {
                      setState(() => _fromIndex = i);
                      _recalculate();
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3))
                      ],
                    ),
                    child: TextField(
                      controller: _controller,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*'))],
                      onChanged: (_) => _recalculate(),
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      decoration: InputDecoration(
                        hintText: 'Enter value',
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                        suffixText: units[_fromIndex].symbol,
                        suffixStyle: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _swap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565C0).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.swap_vert, color: Color(0xFF1565C0), size: 20),
                          SizedBox(width: 6),
                          Text('Swap', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _UnitDropdown(
                    label: 'To',
                    units: units,
                    selectedIndex: _toIndex,
                    onChanged: (i) {
                      setState(() => _toIndex = i);
                      _recalculate();
                    },
                  ),
                  const SizedBox(height: 24),
                  if (_result.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565C0),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_controller.text} ${units[_fromIndex].symbol} =',
                            style: const TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Text(
                                  _result,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Text(
                                units[_toIndex].symbol,
                                style: const TextStyle(color: Colors.white70, fontSize: 18),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            units[_toIndex].name,
                            style: const TextStyle(color: Colors.white54, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  if (_controller.text.isNotEmpty && _result.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.red, size: 18),
                          SizedBox(width: 8),
                          Text('Enter a valid number', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  final String label;
  final List<ConversionUnit> units;
  final int selectedIndex;
  final Function(int) onChanged;

  const _UnitDropdown({
    required this.label,
    required this.units,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3))
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: selectedIndex,
              isExpanded: true,
              borderRadius: BorderRadius.circular(14),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1565C0)),
              items: List.generate(units.length, (i) {
                return DropdownMenuItem<int>(
                  value: i,
                  child: Text(
                    '${units[i].name} (${units[i].symbol})',
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              }),
              onChanged: (i) { if (i != null) onChanged(i); },
            ),
          ),
        ),
      ],
    );
  }
}
