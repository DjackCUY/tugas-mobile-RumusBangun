import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const VolumeApp());
}

String _formatDisplayNumber(double number) {
  final fixed = number.toStringAsFixed(3);
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}

class VolumeApp extends StatelessWidget {
  const VolumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Volume Bangun Ruang',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE36414)),
        fontFamily: 'serif',
      ),
      home: const VolumeHomePage(),
    );
  }
}

class VolumeHomePage extends StatelessWidget {
  const VolumeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0F4C5C), Color(0xFFE36414)],
            ),
          ),
          child: Stack(
            children: [
              const _BackgroundShape(
                top: -60,
                right: -30,
                size: 180,
                color: Color(0x22FFFFFF),
              ),
              const _BackgroundShape(
                bottom: -90,
                left: -40,
                size: 220,
                color: Color(0x16FFFFFF),
              ),
              SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    const Text(
                      'Volume Bangun Ruang',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Tahap 4: Perhitungan Kubus, Tabung, dan Kerucut',
                      style: TextStyle(fontSize: 14, color: Color(0xFFF8E9D2)),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: const Color(0x2DFFFFFF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const TabBar(
                        dividerColor: Colors.transparent,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: BoxDecoration(
                          color: Color(0xFFF6F1E9),
                          borderRadius: BorderRadius.all(Radius.circular(14)),
                        ),
                        labelColor: Color(0xFF0F4C5C),
                        unselectedLabelColor: Colors.white,
                        tabs: [
                          Tab(text: 'Kubus'),
                          Tab(text: 'Tabung'),
                          Tab(text: 'Kerucut'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Expanded(
                      child: TabBarView(
                        children: [
                          _CubeCalculatorPanel(),
                          _CylinderCalculatorPanel(),
                          _ConeCalculatorPanel(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CubeCalculatorPanel extends StatefulWidget {
  const _CubeCalculatorPanel();

  @override
  State<_CubeCalculatorPanel> createState() => _CubeCalculatorPanelState();
}

class _CubeCalculatorPanelState extends State<_CubeCalculatorPanel> {
  final TextEditingController _sideController = TextEditingController();
  String _resultText = 'Hasil volume akan tampil di sini.';
  bool _isError = false;

  @override
  void dispose() {
    _sideController.dispose();
    super.dispose();
  }

  void _calculateCubeVolume() {
    final rawInput = _sideController.text.trim().replaceAll(',', '.');
    final side = double.tryParse(rawInput);

    if (side == null || side <= 0) {
      setState(() {
        _resultText = 'Masukkan nilai sisi yang valid (lebih dari 0).';
        _isError = true;
      });
      return;
    }

    final volume = side * side * side;
    setState(() {
      _resultText = 'Volume kubus = ${_formatDisplayNumber(volume)} cm³';
      _isError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F1E9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Kubus',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F4C5C),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'V = s x s x s',
                  style: TextStyle(fontSize: 15, color: Color(0xFF5B6B73)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Panjang sisi (s)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF35515C),
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  key: const Key('cubeSideInput'),
                  controller: _sideController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 10',
                    suffixText: 'cm',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD4DEE2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0F4C5C),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('cubeCalcButton'),
                    onPressed: _calculateCubeVolume,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Hitung Volume'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0F4C5C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isError
                  ? const Color(0x3FFF5A5A)
                  : const Color(0x15FFFFFF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isError
                    ? const Color(0xFFFFA8A8)
                    : const Color(0x47FFFFFF),
              ),
            ),
            child: Text(
              key: const Key('cubeResultText'),
              _resultText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CylinderCalculatorPanel extends StatefulWidget {
  const _CylinderCalculatorPanel();

  @override
  State<_CylinderCalculatorPanel> createState() =>
      _CylinderCalculatorPanelState();
}

class _CylinderCalculatorPanelState extends State<_CylinderCalculatorPanel> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  String _resultText = 'Hasil volume akan tampil di sini.';
  bool _isError = false;

  @override
  void dispose() {
    _radiusController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _calculateCylinderVolume() {
    final rawRadius = _radiusController.text.trim().replaceAll(',', '.');
    final rawHeight = _heightController.text.trim().replaceAll(',', '.');
    final radius = double.tryParse(rawRadius);
    final height = double.tryParse(rawHeight);

    if (radius == null || height == null || radius <= 0 || height <= 0) {
      setState(() {
        _resultText =
            'Masukkan nilai jari-jari dan tinggi yang valid (lebih dari 0).';
        _isError = true;
      });
      return;
    }

    final volume = math.pi * radius * radius * height;
    setState(() {
      _resultText = 'Volume tabung = ${_formatDisplayNumber(volume)} cm³';
      _isError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F1E9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tabung',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F4C5C),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'V = pi x r x r x t',
                  style: TextStyle(fontSize: 15, color: Color(0xFF5B6B73)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Jari-jari alas (r)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF35515C),
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  key: const Key('cylinderRadiusInput'),
                  controller: _radiusController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 7',
                    suffixText: 'cm',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD4DEE2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0F4C5C),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Tinggi (t)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF35515C),
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  key: const Key('cylinderHeightInput'),
                  controller: _heightController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 20',
                    suffixText: 'cm',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD4DEE2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0F4C5C),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('cylinderCalcButton'),
                    onPressed: _calculateCylinderVolume,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Hitung Volume'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0F4C5C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isError
                  ? const Color(0x3FFF5A5A)
                  : const Color(0x15FFFFFF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isError
                    ? const Color(0xFFFFA8A8)
                    : const Color(0x47FFFFFF),
              ),
            ),
            child: Text(
              key: const Key('cylinderResultText'),
              _resultText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConeCalculatorPanel extends StatefulWidget {
  const _ConeCalculatorPanel();

  @override
  State<_ConeCalculatorPanel> createState() => _ConeCalculatorPanelState();
}

class _ConeCalculatorPanelState extends State<_ConeCalculatorPanel> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  String _resultText = 'Hasil volume akan tampil di sini.';
  bool _isError = false;

  @override
  void dispose() {
    _radiusController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _calculateConeVolume() {
    final rawRadius = _radiusController.text.trim().replaceAll(',', '.');
    final rawHeight = _heightController.text.trim().replaceAll(',', '.');
    final radius = double.tryParse(rawRadius);
    final height = double.tryParse(rawHeight);

    if (radius == null || height == null || radius <= 0 || height <= 0) {
      setState(() {
        _resultText =
            'Masukkan nilai jari-jari dan tinggi yang valid (lebih dari 0).';
        _isError = true;
      });
      return;
    }

    final volume = (1 / 3) * math.pi * radius * radius * height;
    setState(() {
      _resultText = 'Volume kerucut = ${_formatDisplayNumber(volume)} cm³';
      _isError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F1E9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Kerucut',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F4C5C),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'V = (1/3) x pi x r x r x t',
                  style: TextStyle(fontSize: 15, color: Color(0xFF5B6B73)),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Jari-jari alas (r)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF35515C),
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  key: const Key('coneRadiusInput'),
                  controller: _radiusController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 5',
                    suffixText: 'cm',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD4DEE2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0F4C5C),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Tinggi (t)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF35515C),
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  key: const Key('coneHeightInput'),
                  controller: _heightController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 12',
                    suffixText: 'cm',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD4DEE2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF0F4C5C),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('coneCalcButton'),
                    onPressed: _calculateConeVolume,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Hitung Volume'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0F4C5C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isError
                  ? const Color(0x3FFF5A5A)
                  : const Color(0x15FFFFFF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isError
                    ? const Color(0xFFFFA8A8)
                    : const Color(0x47FFFFFF),
              ),
            ),
            child: Text(
              key: const Key('coneResultText'),
              _resultText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundShape extends StatelessWidget {
  const _BackgroundShape({
    required this.size,
    required this.color,
    this.top,
    this.right,
    this.bottom,
    this.left,
  });

  final double size;
  final Color color;
  final double? top;
  final double? right;
  final double? bottom;
  final double? left;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(size / 2),
          ),
        ),
      ),
    );
  }
}
