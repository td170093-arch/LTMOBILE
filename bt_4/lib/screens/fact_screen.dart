
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class FactScreen extends StatefulWidget {
  const FactScreen({super.key});

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  final ApiService apiService = ApiService();

  late Future<String?> factFuture;

  @override
  void initState() {
    super.initState();
    factFuture = apiService.getRandomFact();
  }

  void refreshFact() {
    setState(() {
      factFuture = apiService.getRandomFact();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0FF),
      appBar: AppBar(
        title: const Text('Thông tin về mèo'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: refreshFact,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: FutureBuilder<String?>(
            future: factFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              if (snapshot.hasError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 50,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      'Lỗi: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: refreshFact,
                      child: const Text('Thử lại'),
                    ),
                  ],
                );
              }

              if (snapshot.hasData && snapshot.data != null) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.pets,
                      color: Colors.deepPurple,
                      size: 70,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'BẠN CÓ BIẾT?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          snapshot.data!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 17),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: refreshFact,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Lấy thông tin khác'),
                    ),
                  ],
                );
              }

              return const Text('Không có dữ liệu');
            },
          ),
        ),
      ),
    );
  }
}
