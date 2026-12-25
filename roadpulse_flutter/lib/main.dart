import 'dart:async';
import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roadpulse_client/roadpulse_client.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RoadPulseApp());
}

class _Theme {
  static const canvas = Color(0xFFFAF7F2);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceAlt = Color(0xFFF3EEE4);
  static const border = Color(0xFFE2D9C8);
  static const ink = Color(0xFF1C1917);
  static const muted = Color(0xFF6B655E);
  static const copper = Color(0xFFB45309);
  static const copperSoft = Color(0xFFFDF3E7);
  static const severe = Color(0xFFB91C1C);
  static const moderate = Color(0xFFB45309);
  static const minor = Color(0xFF1D4ED8);
  static const ok = Color(0xFF15803D);

  static TextStyle mono({
    double size = 12,
    FontWeight weight = FontWeight.w500,
    Color color = ink,
  }) => GoogleFonts.jetBrainsMono(
    fontSize: size,
    fontWeight: weight,
    color: color,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}

class RoadPulseApp extends StatelessWidget {
  const RoadPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.light(useMaterial3: true);
    return MaterialApp(
      title: 'RoadPulse — Smart Road Telemetry',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        scaffoldBackgroundColor: _Theme.canvas,
        textTheme: base.textTheme.apply(
          fontFamily: GoogleFonts.ibmPlexSans().fontFamily,
          bodyColor: _Theme.ink,
          displayColor: _Theme.ink,
        ),
        colorScheme: const ColorScheme.light(
          primary: _Theme.copper,
          onPrimary: Colors.white,
          surface: _Theme.surface,
          onSurface: _Theme.ink,
          error: _Theme.severe,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: _Theme.canvas,
          foregroundColor: _Theme.ink,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: GoogleFonts.barlowCondensed(
            fontSize: 23,
            fontWeight: FontWeight.w700,
            color: _Theme.ink,
            letterSpacing: 0.5,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: _Theme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _Theme.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _Theme.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _Theme.copper, width: 1.5),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _Theme.copper,
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      home: const RoadPulseHome(),
    );
  }
}

class RoadPulseHome extends StatefulWidget {
  const RoadPulseHome({super.key});

  @override
  State<RoadPulseHome> createState() => _RoadPulseHomeState();
}

class _RoadPulseHomeState extends State<RoadPulseHome> {
  int _tab = 0;

  // Sensor & journey state
  bool _journeyActive = false;
  bool _sensorAvailable = false;
  bool _sending = false;
  bool _seeding = false;
  double _currentG = 0.0;
  double _peakSessionG = 0.0;
  double _thresholdG = 1.6;
  final List<double> _recentSamples = List.filled(28, 0.0, growable: true);
  StreamSubscription<UserAccelerometerEvent>? _accelSub;
  StreamSubscription<Position>? _posSub;
  DateTime _lastTrigger = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastUiSample = DateTime.fromMillisecondsSinceEpoch(0);
  Position? _lastPosition;
  String _gpsStatus = 'GPS optional — tap Start Journey';
  String _journeyId = '';
  final List<PotholeEvent> _sessionLog = [];

  final _vehicleCtrl = TextEditingController(text: 'CAR-101');
  final _roadCtrl = TextEditingController(text: 'Sector 62 Main Road');

  // Govt ledger & live stream state
  List<PotholeEvent> _events = [];
  RoadSummary? _summary;
  PotholeSeverity? _severityFilter;
  bool _loadingLedger = true;
  bool _streamOk = true;
  bool _fetchOk = false;
  String? _ledgerError;
  StreamSubscription<PotholeUpdate>? _liveSub;
  Timer? _reconnectTimer;

  bool get _liveConnected => _streamOk && _fetchOk;

  @override
  void initState() {
    super.initState();
    _loadLedger();
    _subscribeLive();
  }

  @override
  void dispose() {
    _accelSub?.cancel();
    _posSub?.cancel();
    _liveSub?.cancel();
    _reconnectTimer?.cancel();
    _vehicleCtrl.dispose();
    _roadCtrl.dispose();
    super.dispose();
  }

  void _subscribeLive() {
    _liveSub?.cancel();
    _streamOk = true;
    _liveSub = client.pothole.watchLiveUpdates().listen(
      (_) {
        if (mounted && !_streamOk) {
          setState(() => _streamOk = true);
        }
        _loadLedger(silent: true);
      },
      onError: (_) {
        if (mounted) setState(() => _streamOk = false);
        _scheduleReconnect();
      },
      onDone: () {
        if (mounted) setState(() => _streamOk = false);
        _scheduleReconnect();
      },
    );
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) _subscribeLive();
    });
  }

  Future<void> _loadLedger({bool silent = false}) async {
    if (!silent && mounted) {
      setState(() {
        _loadingLedger = true;
        _ledgerError = null;
      });
    }
    try {
      final results = await Future.wait([
        client.pothole.listEvents(severityFilter: _severityFilter, limit: 100),
        client.pothole.getSummary(),
      ]);
      if (!mounted) return;
      setState(() {
        _events = results[0] as List<PotholeEvent>;
        _summary = results[1] as RoadSummary;
        _loadingLedger = false;
        _fetchOk = true;
        _ledgerError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadingLedger = false;
        _fetchOk = false;
        _ledgerError = '$e';
      });
    }
  }

  Future<void> _toggleJourney() async {
    if (_journeyActive) {
      await _accelSub?.cancel();
      await _posSub?.cancel();
      _accelSub = null;
      _posSub = null;
      if (mounted) {
        setState(() {
          _journeyActive = false;
          _currentG = 0.0;
        });
      }
      return;
    }

    _journeyId = 'J-${DateTime.now().millisecondsSinceEpoch % 100000}';
    _peakSessionG = 0.0;
    _lastPosition = null;
    _sessionLog.clear();

    // Optional live GPS stream for accurate Google Maps / govt GeoJSON coordinates.
    unawaited(_acquireGps());

    try {
      _accelSub =
          userAccelerometerEventStream(
            samplingPeriod: SensorInterval.gameInterval,
          ).listen(
            (event) {
              final magMs2 = math.sqrt(
                event.x * event.x + event.y * event.y + event.z * event.z,
              );
              final g = magMs2 / 9.80665;
              if (!g.isFinite || !mounted) return;

              final now = DateTime.now();
              // Always evaluate every sample for spikes; throttle UI repaints to ~10 Hz.
              if (!_sensorAvailable ||
                  now.difference(_lastUiSample).inMilliseconds >= 100 ||
                  g >= _thresholdG) {
                _lastUiSample = now;
                setState(() {
                  _sensorAvailable = true;
                  _currentG = g;
                  if (g > _peakSessionG) _peakSessionG = g;
                  _recentSamples.add(g.clamp(0.0, 4.0));
                  if (_recentSamples.length > 28) {
                    _recentSamples.removeAt(0);
                  }
                });
              } else if (g > _peakSessionG) {
                _peakSessionG = g;
              }

              if (g >= _thresholdG &&
                  now.difference(_lastTrigger).inMilliseconds >= 1800) {
                _lastTrigger = now;
                unawaited(_sendTremble(g));
              }
            },
            onError: (_) {
              if (mounted) setState(() => _sensorAvailable = false);
            },
          );
    } catch (_) {
      if (mounted) setState(() => _sensorAvailable = false);
    }

    if (mounted) setState(() => _journeyActive = true);
  }

  Future<void> _acquireGps() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) {
          setState(() => _gpsStatus = 'GPS off (logging road label)');
        }
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        if (mounted) setState(() => _gpsStatus = 'Location denied (optional)');
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 8),
        ),
      );
      if (!mounted) return;
      setState(() {
        _lastPosition = pos;
        _gpsStatus =
            'GPS locked (${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)})';
      });

      await _posSub?.cancel();
      _posSub =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 10,
            ),
          ).listen(
            (update) {
              if (!mounted) return;
              setState(() {
                _lastPosition = update;
                _gpsStatus =
                    'GPS live (${update.latitude.toStringAsFixed(4)}, ${update.longitude.toStringAsFixed(4)})';
              });
            },
            onError: (_) {
              if (mounted) setState(() => _gpsStatus = 'GPS stream paused');
            },
          );
    } catch (_) {
      if (mounted) setState(() => _gpsStatus = 'GPS unavailable (label mode)');
    }
  }

  Future<void> _sendTremble(double gForce, {bool simulated = false}) async {
    if (_sending || !gForce.isFinite) return;
    setState(() => _sending = true);
    try {
      double? lat = _lastPosition?.latitude;
      double? lng = _lastPosition?.longitude;
      double? speedKmh = _lastPosition != null && _lastPosition!.speed >= 0
          ? _lastPosition!.speed * 3.6
          : null;

      if (simulated && lat == null) {
        final rand = math.Random();
        lat = 28.54 + (rand.nextDouble() - 0.5) * 0.04;
        lng = 77.36 + (rand.nextDouble() - 0.5) * 0.04;
        speedKmh = 35 + rand.nextDouble() * 25;
      }

      final saved = await client.pothole.reportTremble(
        gForce,
        _roadCtrl.text,
        _vehicleCtrl.text,
        latitude: lat,
        longitude: lng,
        speedKmh: speedKmh,
        journeyId: _journeyId.isEmpty ? 'MANUAL' : _journeyId,
      );

      if (!mounted) return;
      setState(() {
        _sessionLog.removeWhere((e) => e.id != null && e.id == saved.id);
        _sessionLog.insert(0, saved);
        _sending = false;
      });
      await _loadLedger(silent: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: _sevColor(saved.severity),
            content: Text(
              saved.hitCount > 1
                  ? 'Clustered hotspot! ${saved.peakGForce.toStringAsFixed(2)}g (${saved.hitCount} hits)'
                  : 'Logged ${saved.severity.name.toUpperCase()} tremble (${saved.peakGForce.toStringAsFixed(2)}g)',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _sending = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: _Theme.severe,
            content: Text('Upload failed: $e'),
          ),
        );
      }
    }
  }

  Future<void> _showExport(
    String title,
    Future<String> Function() loader,
  ) async {
    try {
      final data = await loader();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: _Theme.surface,
          title: Text(title),
          content: SizedBox(
            width: 560,
            child: SingleChildScrollView(
              child: SelectableText(
                data,
                style: _Theme.mono(size: 11),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                try {
                  await Clipboard.setData(ClipboardData(text: data));
                  if (!ctx.mounted) return;
                  Navigator.of(ctx).pop();
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$title copied to clipboard.')),
                  );
                } catch (e) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: _Theme.severe,
                      content: Text('Copy failed: $e'),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.copy_rounded, size: 16),
              label: const Text('Copy'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: _Theme.severe,
            content: Text('Export failed: $e'),
          ),
        );
      }
    }
  }

  Color _sevColor(PotholeSeverity s) => switch (s) {
    PotholeSeverity.severe => _Theme.severe,
    PotholeSeverity.moderate => _Theme.moderate,
    PotholeSeverity.minor => _Theme.minor,
  };

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 840;
    final content = _tab == 0
        ? _buildSensorTab(isWide)
        : _buildLedgerTab(isWide);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _Theme.copperSoft,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _Theme.copper.withValues(alpha: 0.4)),
              ),
              child: const Icon(
                Icons.waves_rounded,
                size: 18,
                color: _Theme.copper,
              ),
            ),
            const SizedBox(width: 10),
            const Text('ROADPULSE'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _liveConnected ? _Theme.ok : _Theme.copper,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _liveConnected ? 'LIVE' : 'SYNCING',
                  style: _Theme.mono(
                    size: 10.5,
                    weight: FontWeight.w700,
                    color: _liveConnected ? _Theme.ok : _Theme.copper,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: content,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        backgroundColor: _Theme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: _Theme.copperSoft,
        onDestinationSelected: (i) {
          setState(() => _tab = i);
          if (i == 1) _loadLedger(silent: true);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.sensors_outlined),
            selectedIcon: Icon(Icons.sensors_rounded, color: _Theme.copper),
            label: 'Drive Sensor',
          ),
          NavigationDestination(
            icon: Icon(Icons.public_outlined),
            selectedIcon: Icon(Icons.public_rounded, color: _Theme.copper),
            label: 'Govt Ledger',
          ),
        ],
      ),
    );
  }

  Widget _buildSensorTab(bool isWide) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(isWide ? 32 : 16, 12, isWide ? 32 : 16, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Permission & scope notice
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _Theme.surfaceAlt,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _Theme.border),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: _Theme.minor,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Uses phone accelerometer to detect road shocks and optional GPS to tag coordinates for Google Maps & govt PWD exports.',
                        style: TextStyle(fontSize: 12.5, color: _Theme.muted),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Live G-Force Monitor Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _Theme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _journeyActive ? _Theme.copper : _Theme.border,
                    width: _journeyActive ? 1.5 : 1.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _journeyActive
                              ? 'MONITORING ROAD SHOCKS'
                              : 'SENSOR STANDBY',
                          style: _Theme.mono(
                            size: 11,
                            weight: FontWeight.w700,
                            color: _journeyActive
                                ? _Theme.copper
                                : _Theme.muted,
                          ),
                        ),
                        Text(
                          'Peak: ${_peakSessionG.toStringAsFixed(2)}g',
                          style: _Theme.mono(size: 11, color: _Theme.muted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _currentG.toStringAsFixed(2),
                          style: _Theme.mono(
                            size: 42,
                            weight: FontWeight.w700,
                            color: _currentG >= _thresholdG
                                ? _Theme.severe
                                : _Theme.ink,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8, left: 6),
                          child: Text(
                            'g-force',
                            style: _Theme.mono(size: 14, color: _Theme.muted),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          _gpsStatus,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: _Theme.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Live waveform bar strip
                    SizedBox(
                      height: 64,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final val in _recentSamples)
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 1.5,
                                ),
                                height: (val / 3.5 * 60).clamp(4.0, 60.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: val >= _thresholdG
                                      ? _Theme.severe
                                      : val >= _thresholdG * 0.7
                                      ? _Theme.copper
                                      : _Theme.border,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Text(
                          'Trigger Threshold:',
                          style: TextStyle(fontSize: 12.5, color: _Theme.muted),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${_thresholdG.toStringAsFixed(1)}g',
                          style: _Theme.mono(
                            size: 12.5,
                            weight: FontWeight.w700,
                            color: _Theme.copper,
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: _thresholdG,
                            min: 1.0,
                            max: 3.0,
                            divisions: 20,
                            activeColor: _Theme.copper,
                            onChanged: (v) => setState(() => _thresholdG = v),
                          ),
                        ),
                      ],
                    ),
                    if (_journeyActive && !_sensorAvailable)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 10),
                        child: Text(
                          'No live accelerometer detected on this device/browser. Use "Test Hit" below to verify server ingestion & clustering.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: _Theme.copper,
                          ),
                        ),
                      ),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: _toggleJourney,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _journeyActive
                                  ? _Theme.severe
                                  : _Theme.copper,
                            ),
                            icon: Icon(
                              _journeyActive
                                  ? Icons.stop_rounded
                                  : Icons.play_arrow_rounded,
                            ),
                            label: Text(
                              _journeyActive ? 'Stop Journey' : 'Start Journey',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _sending
                                ? null
                                : () => _sendTremble(2.75, simulated: true),
                            icon: const Icon(Icons.bolt_rounded, size: 18),
                            label: const Text('Test Hit'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Vehicle & Road metadata card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _Theme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _Theme.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _vehicleCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Vehicle ID',
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _roadCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Road / Stretch Label',
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'CURRENT JOURNEY LOG (${_sessionLog.length})',
                style: _Theme.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  color: _Theme.muted,
                ),
              ),
              const SizedBox(height: 8),
              if (_sessionLog.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _Theme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _Theme.border),
                  ),
                  child: const Text(
                    'No potholes detected yet in this session. Start a journey on a real phone (or tap Test Hit) to send live data to Serverpod.',
                    style: TextStyle(fontSize: 13, color: _Theme.muted),
                  ),
                )
              else
                for (final e in _sessionLog)
                  _EventCard(event: e, compact: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLedgerTab(bool isWide) {
    final s = _summary;
    return RefreshIndicator(
      onRefresh: () => _loadLedger(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          isWide ? 32 : 16,
          12,
          isWide ? 32 : 16,
          28,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1020),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (s != null)
                  Row(
                    children: [
                      _Kpi('HOTSPOTS', '${s.totalEvents}', _Theme.ink),
                      const SizedBox(width: 8),
                      _Kpi('TOTAL HITS', '${s.totalHits}', _Theme.copper),
                      const SizedBox(width: 8),
                      _Kpi('SEVERE', '${s.severeCount}', _Theme.severe),
                      const SizedBox(width: 8),
                      _Kpi('REPAIRED', '${s.repairedCount}', _Theme.ok),
                    ],
                  ),
                const SizedBox(height: 12),
                // Export & demo actions
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _showExport(
                        'Govt CSV (Google Maps Ready)',
                        () => client.pothole.exportGovtCsv(),
                      ),
                      icon: const Icon(Icons.table_chart_outlined, size: 17),
                      label: const Text('Export Govt CSV'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _showExport(
                        'GeoJSON FeatureCollection',
                        () => client.pothole.exportGovtGeoJson(),
                      ),
                      icon: const Icon(Icons.map_outlined, size: 17),
                      label: const Text('Export GeoJSON'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _seeding
                          ? null
                          : () async {
                              setState(() => _seeding = true);
                              try {
                                final added = await client.pothole
                                    .seedDemoData();
                                await _loadLedger(silent: true);
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      added > 0
                                          ? 'Loaded $added demo hotspots.'
                                          : 'Demo hotspots are already loaded.',
                                    ),
                                  ),
                                );
                              } catch (e) {
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: _Theme.severe,
                                    content: Text('Seed failed: $e'),
                                  ),
                                );
                              } finally {
                                if (mounted) setState(() => _seeding = false);
                              }
                            },
                      icon: const Icon(Icons.add_road_rounded, size: 17),
                      label: Text(
                        _seeding ? 'Loading...' : 'Load Demo Hotspots',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Severity filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _sevChip('All', null),
                      const SizedBox(width: 8),
                      _sevChip('Severe', PotholeSeverity.severe),
                      const SizedBox(width: 8),
                      _sevChip('Moderate', PotholeSeverity.moderate),
                      const SizedBox(width: 8),
                      _sevChip('Minor', PotholeSeverity.minor),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (_loadingLedger)
                  const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(
                      child: CircularProgressIndicator(color: _Theme.copper),
                    ),
                  )
                else if (_ledgerError != null)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _Theme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: _Theme.severe.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Could not reach Serverpod backend.\n$_ledgerError',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: _Theme.severe,
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () => _loadLedger(),
                          icon: const Icon(Icons.refresh_rounded, size: 16),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                else if (_events.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: _Theme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _Theme.border),
                    ),
                    child: const Text(
                      'No pothole hotspots logged yet. Tap "Load Demo Hotspots" or trigger a hit from the Drive Sensor tab.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _Theme.muted),
                    ),
                  )
                else
                  for (final e in _events) ...[
                    _EventCard(
                      event: e,
                      onStatusChanged: (next) async {
                        try {
                          await client.pothole.updateStatus(e.id!, next);
                          await _loadLedger(silent: true);
                        } catch (err) {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: _Theme.severe,
                              content: Text('Status update failed: $err'),
                            ),
                          );
                        }
                      },
                      onDelete: () async {
                        try {
                          await client.pothole.deleteEvent(e.id!);
                          await _loadLedger(silent: true);
                        } catch (err) {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: _Theme.severe,
                              content: Text('Delete failed: $err'),
                            ),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 10),
                const Text(
                  'Google Maps Integration Ready: Exported GeoJSON/CSV coordinates can be imported directly into Google Maps My Maps, QGIS, or municipal PWD work-order portals.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: _Theme.muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sevChip(String label, PotholeSeverity? val) {
    final selected = _severityFilter == val;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      selectedColor: _Theme.copperSoft,
      onSelected: (_) {
        setState(() => _severityFilter = val);
        _loadLedger();
      },
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi(this.label, this.value, this.color);

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _Theme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _Theme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                maxLines: 1,
                style: _Theme.mono(size: 9.5, color: _Theme.muted),
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                maxLines: 1,
                style: _Theme.mono(
                  size: 21,
                  weight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({
    required this.event,
    this.compact = false,
    this.onStatusChanged,
    this.onDelete,
  });

  final PotholeEvent event;
  final bool compact;
  final ValueChanged<PotholeStatus>? onStatusChanged;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final color = switch (event.severity) {
      PotholeSeverity.severe => _Theme.severe,
      PotholeSeverity.moderate => _Theme.moderate,
      PotholeSeverity.minor => _Theme.minor,
    };
    final coords = event.latitude != null && event.longitude != null
        ? '${event.latitude!.toStringAsFixed(4)}, ${event.longitude!.toStringAsFixed(4)}'
        : 'No GPS lock';

    return Container(
      margin: EdgeInsets.only(bottom: compact ? 8 : 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _Theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: color.withValues(alpha: 0.4)),
                ),
                child: Text(
                  event.severity.name.toUpperCase(),
                  style: _Theme.mono(
                    size: 10,
                    weight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  event.roadLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
              Text(
                '${event.peakGForce.toStringAsFixed(2)}g · ×${event.hitCount}',
                style: _Theme.mono(size: 12, weight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 6,
            children: [
              Text(
                '$coords · ${event.vehicleLabel}'
                '${event.speedKmh != null ? ' · ${event.speedKmh!.toStringAsFixed(0)} km/h' : ''}',
                style: const TextStyle(fontSize: 11.5, color: _Theme.muted),
              ),
              if (!compact && (onStatusChanged != null || onDelete != null))
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (onStatusChanged != null)
                      DropdownButton<PotholeStatus>(
                        value: event.status,
                        isDense: true,
                        underline: const SizedBox.shrink(),
                        style: _Theme.mono(
                          size: 11,
                          weight: FontWeight.w700,
                          color: event.status == PotholeStatus.repaired
                              ? _Theme.ok
                              : _Theme.copper,
                        ),
                        items: PotholeStatus.values
                            .map(
                              (s) => DropdownMenuItem(
                                value: s,
                                child: Text(s.name.toUpperCase()),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) onStatusChanged!(v);
                        },
                      ),
                    if (onDelete != null)
                      IconButton(
                        iconSize: 18,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        onPressed: onDelete,
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: _Theme.severe,
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
