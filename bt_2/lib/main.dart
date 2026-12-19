
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<String> pageTitles = [
    'Trang chủ',
    'Tìm kiếm',
    'Chụp ảnh',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(pageTitles[selectedIndex]),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
              Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
              Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
            ],
          ),
        ),

        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                accountName: const Text('Lê Thế Vinh'),
                accountEmail: const Text("td170093@gmail.com"),
                currentAccountPicture: const CircleAvatar(
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
                decoration: const BoxDecoration(color: Colors.blue),
              ),

              ListTile(
                leading: const Icon(Icons.mail),
                title: const Text('Hộp thư'),
                onTap: () => Navigator.pop(context),
              ),

              ListTile(
                leading: const Icon(Icons.inbox),
                title: const Text('Chính'),
                onTap: () => Navigator.pop(context),
              ),

              ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Mạng xã hội'),
                onTap: () => Navigator.pop(context),
              ),

              ListTile(
                leading: const Icon(Icons.local_offer),
                title: const Text('Khuyến mãi'),
                onTap: () => Navigator.pop(context),
              ),

              const Divider(),

              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('Form đăng ký'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            VehicleTab(
              icon: Icons.directions_car,
              title: 'XE HƠI',
            ),
            VehicleTab(
              icon: Icons.train,
              title: 'TÀU HỎA',
            ),
            VehicleTab(
              icon: Icons.directions_bike,
              title: 'XE ĐẠP',
            ),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Trang chủ',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Tìm kiếm',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.camera_alt),
              label: 'Chụp ảnh',
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleTab extends StatelessWidget {
  final IconData icon;
  final String title;

  const VehicleTab({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 150, color: Colors.blue),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

// Màn hình Form đăng ký
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController hoController = TextEditingController();
  final TextEditingController tenController = TextEditingController();
  final TextEditingController ngaySinhController = TextEditingController();

  String gioiTinh = 'Nam';
  double tuoi = 18;

  Future<void> chonNgaySinh() async {
    DateTime? ngayChon = await showDatePicker(
      context: context,
      initialDate: DateTime(2007),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      helpText: 'Chọn ngày sinh',
    );

    if (ngayChon != null) {
      setState(() {
        ngaySinhController.text =
        '${ngayChon.day}/${ngayChon.month}/${ngayChon.year}';
      });
    }
  }

  void dangKy() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Đăng ký thành công'),
            content: Text(
              'Họ và tên: ${hoController.text} ${tenController.text}\n'
                  'Giới tính: $gioiTinh\n'
                  'Tuổi: ${tuoi.round()}\n'
                  'Ngày sinh: ${ngaySinhController.text}',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);

                  _formKey.currentState!.reset();

                  hoController.clear();
                  tenController.clear();
                  ngaySinhController.clear();

                  setState(() {
                    gioiTinh = 'Nam';
                    tuoi = 18;
                  });
                },
                child: const Text('Đóng'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  void dispose() {
    hoController.dispose();
    tenController.dispose();
    ngaySinhController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form đăng ký'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'THÔNG TIN CÁ NHÂN',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Họ và tên lót',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: hoController,
                      decoration: const InputDecoration(
                        labelText: 'Họ',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().length <= 3) {
                          return 'Nhập trên 3 ký tự';
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: TextFormField(
                      controller: tenController,
                      decoration: const InputDecoration(
                        labelText: 'Tên',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().length <= 3) {
                          return 'Nhập trên 3 ký tự';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                'Giới tính',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Nam'),
                      value: 'Nam',
                      groupValue: gioiTinh,
                      onChanged: (value) {
                        setState(() {
                          gioiTinh = value!;
                        });
                      },
                    ),
                  ),

                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Nữ'),
                      value: 'Nữ',
                      groupValue: gioiTinh,
                      onChanged: (value) {
                        setState(() {
                          gioiTinh = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Text(
                'Độ tuổi: ${tuoi.round()} tuổi',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              Slider(
                value: tuoi,
                min: 0,
                max: 100,
                divisions: 100,
                label: tuoi.round().toString(),
                onChanged: (value) {
                  setState(() {
                    tuoi = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              const Text(
                'Ngày sinh',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: ngaySinhController,
                readOnly: true,
                onTap: chonNgaySinh,
                decoration: const InputDecoration(
                  labelText: 'Chọn ngày sinh',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng chọn ngày sinh';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: dangKy,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'ĐĂNG KÝ',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
