import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital WordClock',
      theme: ThemeData(useMaterial3: true),
      home: const WordClockPreviewPage(),
    );
  }
}

class WordClockPreviewPage extends StatefulWidget {
  const WordClockPreviewPage({super.key});

  @override
  State<WordClockPreviewPage> createState() => _WordClockPreviewPageState();
}

class _WordClockPreviewPageState extends State<WordClockPreviewPage> {
  static const double _previewMargin = 35.0;
  static const Color _inactiveColor = Color.fromARGB(110, 110, 110, 110);
  static const String _previewAsset =
      'assets/images/wordclock_preview_new_2.png';

  static const List<Color> _colors = [
    Color.fromARGB(255, 255, 243, 224),
    Color.fromARGB(255, 255, 255, 255),
    Color.fromARGB(255, 230, 190, 40),
    Color.fromARGB(255, 200, 110, 35),
    Color.fromARGB(255, 180, 40, 40),
    Color.fromARGB(255, 180, 70, 120),
    Color.fromARGB(255, 110, 70, 180),
    Color.fromARGB(255, 60, 110, 180),
    Color.fromARGB(255, 50, 150, 150),
    Color.fromARGB(255, 50, 150, 80),
  ];

  static const List<_PreviewZone> _zones = [
    _PreviewZone(id: 'zone_1', left: 0.0, top: 0.0, width: 0.1, height: 0.1),
    _PreviewZone(id: 'zone_2', left: 0.9, top: 0.0, width: 0.1, height: 0.1),
    _PreviewZone(id: 'zone_3', left: 0.0, top: 0.9, width: 0.1, height: 0.1),
    _PreviewZone(id: 'zone_4', left: 0.9, top: 0.9, width: 0.1, height: 0.1),
    _PreviewZone(id: 'zone_5', left: 0.10, top: 0.1, width: 0.15, height: 0.1),
    _PreviewZone(id: 'zone_6', left: 0.35, top: 0.1, width: 0.20, height: 0.11),
    _PreviewZone(id: 'zone_7', left: 0.60, top: 0.1, width: 0.26, height: 0.11),
    _PreviewZone(id: 'zone_8', left: 0.1, top: 0.2, width: 0.3, height: 0.07),
    _PreviewZone(id: 'zone_9', left: 0.4, top: 0.2, width: 0.45, height: 0.07),
    _PreviewZone(id: 'zone_10', left: 0.1, top: 0.3, width: 0.3, height: 0.07),
    _PreviewZone(id: 'zone_11', left: 0.4, top: 0.3, width: 0.45, height: 0.07),
    _PreviewZone(
      id: 'zone_12',
      left: 0.24,
      top: 0.35,
      width: 0.28,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_13',
      left: 0.54,
      top: 0.35,
      width: 0.2,
      height: 0.07,
    ),
    _PreviewZone(id: 'zone_14', left: 0.1, top: 0.42, width: 0.3, height: 0.07),
    _PreviewZone(
      id: 'zone_15',
      left: 0.45,
      top: 0.42,
      width: 0.35,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_16_zw',
      left: 0.1,
      top: 0.5,
      width: 0.15,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_16_ei',
      left: 0.25,
      top: 0.5,
      width: 0.15,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_16_n',
      left: 0.4,
      top: 0.5,
      width: 0.05,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_16_s',
      left: 0.45,
      top: 0.5,
      width: 0.09,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_17',
      left: 0.52,
      top: 0.5,
      width: 0.40,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_18',
      left: 0.2,
      top: 0.58,
      width: 0.27,
      height: 0.075,
    ),
    _PreviewZone(id: 'zone_19', left: 0.6, top: 0.58, width: 0.3, height: 0.07),
    _PreviewZone(
      id: 'zone_20',
      left: 0.1,
      top: 0.66,
      width: 0.22,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_21',
      left: 0.32,
      top: 0.66,
      width: 0.28,
      height: 0.07,
    ),
    _PreviewZone(id: 'zone_22', left: 0.6, top: 0.66, width: 0.3, height: 0.07),
    _PreviewZone(id: 'zone_23', left: 0.45, top: 0.7, width: 0.3, height: 0.07),
    _PreviewZone(
      id: 'zone_24',
      left: 0.20,
      top: 0.8,
      width: 0.33,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_25',
      left: 0.66,
      top: 0.8,
      width: 0.25,
      height: 0.07,
    ),
    _PreviewZone(id: 'zone_26', left: 0.2, top: 0.9, width: 0.2, height: 0.07),
    _PreviewZone(id: 'zone_27', left: 0.4, top: 0.9, width: 0.15, height: 0.07),
    _PreviewZone(id: 'zone_28', left: 0.6, top: 0.9, width: 0.25, height: 0.07),
    _PreviewZone(id: 'zone_30', left: 0.2, top: 0.7, width: 0.27, height: 0.07),
    _PreviewZone(id: 'zone_31', left: 0.25, top: 0.1, width: 0.1, height: 0.1),
    _PreviewZone(id: 'zone_32', left: 0.55, top: 0.1, width: 0.04, height: 0.1),
    _PreviewZone(
      id: 'zone_33',
      left: 0.1,
      top: 0.35,
      width: 0.14,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_34',
      left: 0.75,
      top: 0.35,
      width: 0.14,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_35',
      left: 0.40,
      top: 0.42,
      width: 0.05,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_36',
      left: 0.8,
      top: 0.42,
      width: 0.05,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_37',
      left: 0.1,
      top: 0.58,
      width: 0.09,
      height: 0.07,
    ),
    _PreviewZone(
      id: 'zone_37_5',
      left: 0.46,
      top: 0.58,
      width: 0.13,
      height: 0.07,
    ),
    _PreviewZone(id: 'zone_38', left: 0.1, top: 0.7, width: 0.08, height: 0.07),
    _PreviewZone(
      id: 'zone_39',
      left: 0.73,
      top: 0.7,
      width: 0.15,
      height: 0.07,
    ),
    _PreviewZone(id: 'zone_40', left: 0.1, top: 0.8, width: 0.09, height: 0.07),
    _PreviewZone(
      id: 'zone_41',
      left: 0.53,
      top: 0.8,
      width: 0.14,
      height: 0.07,
    ),
  ];

  static const Set<String> _alwaysInactiveZones = {
    'zone_31',
    'zone_32',
    'zone_33',
    'zone_34',
    'zone_35',
    'zone_36',
    'zone_37',
    'zone_37_5',
    'zone_38',
    'zone_39',
    'zone_40',
    'zone_41',
  };

  DateTime _now = DateTime.now();
  int _colorIndex = 1;
  Timer? _clockTicker;

  @override
  void initState() {
    super.initState();
    _clockTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      final next = DateTime.now();
      if (!mounted) return;
      setState(() => _now = next);
    });
  }

  @override
  void dispose() {
    _clockTicker?.cancel();
    super.dispose();
  }

  void _cycleColor() {
    setState(() {
      _colorIndex = (_colorIndex + 1) % _colors.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final shortestSide = math.min(
              constraints.maxWidth,
              constraints.maxHeight,
            );
            final side = math.max(80.0, shortestSide - (_previewMargin * 2));

            return Center(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _cycleColor,
                  child: _PreviewClock(
                    side: side,
                    now: _now,
                    activeColor: _colors[_colorIndex],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static Set<String> _activeZonesFor(DateTime time) {
    final zones = <String>{'zone_5', 'zone_6'};
    final minuteGroup = time.minute ~/ 5;
    var displayHour = time.hour;

    switch (minuteGroup) {
      case 0:
        zones.add('zone_25');
        break;
      case 1:
        zones.addAll(['zone_7', 'zone_12']);
        break;
      case 2:
        zones.addAll(['zone_8', 'zone_12']);
        break;
      case 3:
        zones.addAll(['zone_11', 'zone_12']);
        break;
      case 4:
        zones.addAll(['zone_9', 'zone_12']);
        break;
      case 5:
        zones.addAll(['zone_7', 'zone_13', 'zone_14']);
        displayHour++;
        break;
      case 6:
        zones.add('zone_14');
        displayHour++;
        break;
      case 7:
        zones.addAll(['zone_7', 'zone_12', 'zone_14']);
        displayHour++;
        break;
      case 8:
        zones.addAll(['zone_9', 'zone_13']);
        displayHour++;
        break;
      case 9:
        zones.addAll(['zone_11', 'zone_13']);
        displayHour++;
        break;
      case 10:
        zones.addAll(['zone_8', 'zone_13']);
        displayHour++;
        break;
      case 11:
        zones.addAll(['zone_7', 'zone_13']);
        displayHour++;
        break;
    }

    displayHour = ((displayHour - 1) % 12) + 1;

    switch (displayHour) {
      case 1:
        zones.addAll(['zone_16_ei', 'zone_16_n']);
        if (minuteGroup != 0) zones.add('zone_16_s');
        break;
      case 2:
        zones.addAll(['zone_16_zw', 'zone_16_ei']);
        break;
      case 3:
        zones.add('zone_18');
        break;
      case 4:
        zones.add('zone_22');
        break;
      case 5:
        zones.add('zone_19');
        break;
      case 6:
        zones.add('zone_24');
        break;
      case 7:
        zones.addAll(['zone_16_s', 'zone_17']);
        break;
      case 8:
        zones.add('zone_30');
        break;
      case 9:
        zones.add('zone_21');
        break;
      case 10:
        zones.add('zone_23');
        break;
      case 11:
        zones.add('zone_20');
        break;
      case 12:
        zones.add('zone_15');
        break;
    }

    return zones;
  }

  static Color _zoneColor({
    required _PreviewZone zone,
    required Set<String> activeZones,
    required int minuteMod5,
    required Color activeColor,
  }) {
    if (_alwaysInactiveZones.contains(zone.id)) return _inactiveColor;

    if (zone.id == 'zone_1') {
      return minuteMod5 >= 1 ? activeColor : _inactiveColor;
    }
    if (zone.id == 'zone_2') {
      return minuteMod5 >= 2 ? activeColor : _inactiveColor;
    }
    if (zone.id == 'zone_4') {
      return minuteMod5 >= 3 ? activeColor : _inactiveColor;
    }
    if (zone.id == 'zone_3') {
      return minuteMod5 >= 4 ? activeColor : _inactiveColor;
    }

    return activeZones.contains(zone.id) ? activeColor : _inactiveColor;
  }
}

class _PreviewClock extends StatelessWidget {
  const _PreviewClock({
    required this.side,
    required this.now,
    required this.activeColor,
  });

  final double side;
  final DateTime now;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final activeZones = _WordClockPreviewPageState._activeZonesFor(now);
    final minuteMod5 = now.minute % 5;
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final cacheSize = (side * dpr).round();

    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: side,
          height: side,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(child: Container(color: Colors.black)),
              for (final zone in _WordClockPreviewPageState._zones)
                Positioned.fromRect(
                  rect: zone.toRect(side),
                  child: Container(
                    color: _WordClockPreviewPageState._zoneColor(
                      zone: zone,
                      activeZones: activeZones,
                      minuteMod5: minuteMod5,
                      activeColor: activeColor,
                    ),
                  ),
                ),
              Image.asset(
                _WordClockPreviewPageState._previewAsset,
                fit: BoxFit.contain,
                cacheWidth: cacheSize,
                cacheHeight: cacheSize,
                gaplessPlayback: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PreviewZone {
  const _PreviewZone({
    required this.id,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  final String id;
  final double left;
  final double top;
  final double width;
  final double height;

  Rect toRect(double side) {
    return Rect.fromLTWH(left * side, top * side, width * side, height * side);
  }
}
