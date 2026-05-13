import 'package:flutter/material.dart';
import 'dart:isolate';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Exercises Week 4',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenuScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercises Week 4')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Exercise1Screen())),
            child: const Text('Bài 1: List View Exercise'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Exercise2Screen())),
            child: const Text('Bài 2: Grid View Exercise'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Exercise3Screen())),
            child: const Text('Bài 3: Shared Preferences Exercise'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Exercise4Screen())),
            child: const Text('Bài 4: Asynchronous Programming'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Exercise5Screen())),
            child: const Text('Bài 5: Isolate Exercises'),
          ),
        ],
      ),
    );
  }
}
class Exercise1Screen extends StatelessWidget {
  const Exercise1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('1. List View Exercise')),
      body: ListView.builder(
        itemCount: 30,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text('Contact ${index + 1}'),
            subtitle: Text('090xxxxxx${index % 10}'),
          );
        },
      ),
    );
  }
}

class Exercise2Screen extends StatelessWidget {
  const Exercise2Screen({super.key});

  Widget _buildGridItem(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.image, color: Colors.white, size: 40),
          const SizedBox(height: 8),
          Text('Item ${index + 1}', style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2. Grid View Exercise')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Fixed Column Grid", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
              children: List.generate(12, (index) => _buildGridItem(index)),
            ),

            const SizedBox(height: 24),
            const Text("Responsive Grid", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            GridView.extent(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              maxCrossAxisExtent: 150,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              children: List.generate(12, (index) => _buildGridItem(index)),
            ),
          ],
        ),
      ),
    );
  }
}

class Exercise3Screen extends StatefulWidget {
  const Exercise3Screen({super.key});

  @override
  State<Exercise3Screen> createState() => _Exercise3ScreenState();
}

class _Exercise3ScreenState extends State<Exercise3Screen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _savedDataDisplay = "Chưa có dữ liệu hiển thị.";

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _nameController.text);
    await prefs.setString('age', _ageController.text); // Bonus
    await prefs.setString('email', _emailController.text); // Bonus
    await prefs.setString('timestamp', DateTime.now().toString()); // Bonus

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã lưu dữ liệu!')));
  }

  Future<void> _showData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('username');
    final age = prefs.getString('age');
    final email = prefs.getString('email');
    final timestamp = prefs.getString('timestamp');

    setState(() {
      if (name == null || name.isEmpty) {
        _savedDataDisplay = "Không tìm thấy dữ liệu (No data available).";
      } else {
        _savedDataDisplay = "Tên: $name\nTuổi: ${age ?? 'N/A'}\nEmail: ${email ?? 'N/A'}\nLưu lúc: ${timestamp ?? 'N/A'}";
      }
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() {
      _savedDataDisplay = "Đã xóa toàn bộ dữ liệu.";
      _nameController.clear();
      _ageController.clear();
      _emailController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3. Shared Preferences')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: _ageController, decoration: const InputDecoration(labelText: 'Age (Bonus)'), keyboardType: TextInputType.number),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email (Bonus)'), keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _saveData, child: const Text('Save Name')),
                ElevatedButton(onPressed: _showData, child: const Text('Show Name')),
                ElevatedButton(onPressed: _clearData, style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent), child: const Text('Clear', style: TextStyle(color: Colors.white))),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
              child: Text(_savedDataDisplay, style: const TextStyle(fontSize: 16)),
            )
          ],
        ),
      ),
    );
  }
}
class Exercise4Screen extends StatefulWidget {
  const Exercise4Screen({super.key});

  @override
  State<Exercise4Screen> createState() => _Exercise4ScreenState();
}

class _Exercise4ScreenState extends State<Exercise4Screen> {
  String _statusMessage = "Loading user...";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserAsync();
  }

  Future<void> _loadUserAsync() async {
    // Đợi 3 giây mô phỏng tải dữ liệu
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      setState(() {
        _statusMessage = "User loaded successfully!";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('4. Async Programming')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text(_statusMessage, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class Exercise5Screen extends StatelessWidget {
  const Exercise5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('5. Isolate Exercises')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Challenge1Screen())),
            child: const Text('Challenge 1: Factorial with Isolate'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Challenge2Screen())),
            child: const Text('Challenge 2: Background Isolate Sum'),
          ),
        ],
      ),
    );
  }
}

BigInt _computeFactorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 2; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

class Challenge1Screen extends StatefulWidget {
  const Challenge1Screen({super.key});

  @override
  State<Challenge1Screen> createState() => _Challenge1ScreenState();
}

class _Challenge1ScreenState extends State<Challenge1Screen> {
  bool _isLoading = false;
  String _result = '';
  final TextEditingController _inputController = TextEditingController(text: '1000');

  Future<void> _calculate() async {
    final input = int.tryParse(_inputController.text);
    if (input == null || input <= 0) {
      setState(() => _result = 'Vui lòng nhập số nguyên dương hợp lệ.');
      return;
    }

    setState(() {
      _isLoading = true;
      _result = '';
    });
    final bigResult = await compute(_computeFactorial, input);
    final resultStr = bigResult.toString();

    if (mounted) {
      setState(() {
        _isLoading = false;
        _result = resultStr.length > 100
            ? '${resultStr.substring(0, 100)}...\n(Tổng ${resultStr.length} chữ số)'
            : resultStr;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenge 1: Factorial Isolate')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Tính giai thừa số lớn bằng compute()\n(chạy trong isolate riêng, không block UI)',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _inputController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nhập số n (vd: 30000)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _calculate,
              child: const Text('Tính n!'),
            ),
            const SizedBox(height: 24),
            if (_isLoading) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 12),
              const Center(child: Text('Đang tính toán trong isolate...')),
            ],
            if (_result.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Kết quả:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    const SizedBox(height: 8),
                    Text(_result, style: const TextStyle(fontFamily: 'monospace', fontSize: 13)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
class _IsolateInit {
  final SendPort mainSendPort;
  const _IsolateInit(this.mainSendPort);
}

void _randomNumberWorker(dynamic message) async {
  final init = message as _IsolateInit;
  final mainPort = init.mainSendPort;
  final receivePort = ReceivePort();
  mainPort.send(receivePort.sendPort);

  final random = Random();
  bool running = true;

  receivePort.listen((msg) {
    if (msg == 'stop') {
      running = false;
      Isolate.exit();
    }
  });

  while (running) {
    await Future.delayed(const Duration(seconds: 1));
    if (!running) break;
    mainPort.send(random.nextInt(20) + 1);
  }
}

class Challenge2Screen extends StatefulWidget {
  const Challenge2Screen({super.key});

  @override
  State<Challenge2Screen> createState() => _Challenge2ScreenState();
}

class _Challenge2ScreenState extends State<Challenge2Screen> {
  final List<String> _log = [];
  int _sum = 0;
  bool _running = false;
  Isolate? _isolate;
  ReceivePort? _mainReceivePort;
  SendPort? _workerSendPort;

  Future<void> _startIsolate() async {
    setState(() {
      _log.clear();
      _sum = 0;
      _running = true;
    });

    _mainReceivePort = ReceivePort();
    _isolate = await Isolate.spawn(
      _randomNumberWorker,
      _IsolateInit(_mainReceivePort!.sendPort),
    );

    _mainReceivePort!.listen((message) {
      if (!mounted) return;

      if (message is SendPort) {

        _workerSendPort = message;
        return;
      }

      if (message is int) {
        setState(() {
          _sum += message;
          _log.add('Nhận: $message  →  Tổng: $_sum');
          if (_sum > 100 && _running) {
            _log.add(' Tổng vượt 100! Gửi lệnh STOP cho isolate.');
            _stopIsolate();
          }
        });
      }
    });
  }

  void _stopIsolate() {
    _workerSendPort?.send('stop');
    _isolate?.kill(priority: Isolate.immediate);
    _mainReceivePort?.close();
    if (mounted) setState(() => _running = false);
  }

  @override
  void dispose() {
    _stopIsolate();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenge 2: Background Isolate Sum')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Isolate nền gửi số ngẫu nhiên mỗi giây.\nMain isolate cộng dồn. Khi tổng > 100, gửi lệnh STOP.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _running ? null : _startIsolate,
                  child: const Text('Bắt đầu'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _running ? _stopIsolate : null,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Dừng thủ công', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Tổng hiện tại: $_sum${_running ? " " : " (dừng)"}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  reverse: true,
                  itemCount: _log.length,
                  itemBuilder: (_, i) {
                    final entry = _log[_log.length - 1 - i];
                    return Text(
                      entry,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        color: entry.contains(' ') ? Colors.green[700] : Colors.black87,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
