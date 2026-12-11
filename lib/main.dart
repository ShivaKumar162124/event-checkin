
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const EventCheckInApp());
}

class EventCheckInApp extends StatelessWidget {
  const EventCheckInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Event Check-in',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: const CheckInPage(),
    );
  }
}

class CheckInPage extends StatefulWidget {
  const CheckInPage({super.key});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  final TextEditingController _codeController =
      TextEditingController();

  final List<String> _validCodes = [
    'EVT1001',
    'EVT1002',
    'EVT1003',
    'EVT1004',
    'EVT1005',
  ];

  List<String> _checkedInCodes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCheckIns();
  }

  Future<void> _loadCheckIns() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCodes =
        prefs.getStringList('checkedInCodes') ?? [];

    if (!mounted) return;

    setState(() {
      _checkedInCodes = savedCodes;
      _loading = false;
    });
  }

  Future<void> _checkIn() async {
    final code = _codeController.text.trim().toUpperCase();

    if (code.isEmpty) {
      _showMessage('Please enter a registration code.');
      return;
    }

    if (!_validCodes.contains(code)) {
      _showMessage('Invalid registration code.');
      return;
    }

    if (_checkedInCodes.contains(code)) {
      _showMessage(
        'This registration is already checked in.',
      );
      return;
    }

    final updatedCodes = [..._checkedInCodes, code];

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'checkedInCodes',
      updatedCodes,
    );

    if (!mounted) return;

    setState(() {
      _checkedInCodes = updatedCodes;
      _codeController.clear();
    });

    _showMessage('Check-in successful!');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Check-in'),
        centerTitle: true,
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 500,
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        const Icon(
                          Icons.event_available,
                          size: 65,
                          color: Colors.indigo,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Welcome to Event Check-in',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Enter your registration code to check in.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),
                        TextField(
                          controller: _codeController,
                          textCapitalization:
                              TextCapitalization.characters,
                          decoration: const InputDecoration(
                            labelText: 'Registration Code',
                            hintText: 'Example: EVT1001',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(
                              Icons.confirmation_number,
                            ),
                          ),
                          onSubmitted: (_) => _checkIn(),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _checkIn,
                          icon: const Icon(Icons.login),
                          label: const Text('Check In'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                          ),
                        ),
                        const SizedBox(height: 25),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              children: [
                                const Text(
                                  'Total Successful Check-ins',
                                  style: TextStyle(fontSize: 16),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${_checkedInCodes.length}',
                                  style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.indigo,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Recent Check-ins',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (_checkedInCodes.isEmpty)
                          const Padding(
                            padding: EdgeInsets.all(20),
                            child: Center(
                              child: Text('No check-ins yet.'),
                            ),
                          )
                        else
                          ..._checkedInCodes.map(
                            (code) => Card(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            code,
                                            style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                          const Text(
                                            'Successfully checked in',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
