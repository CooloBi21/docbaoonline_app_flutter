import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'latest_screen.dart';
import 'settings_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // Tạo các GlobalKey để gọi hàm refresh từ bên trong các màn hình con
  final List<GlobalKey<dynamic>> _screenKeys = [
    GlobalKey(), // Home
    GlobalKey(), // Category
    GlobalKey(), // Latest
    GlobalKey(), // Settings (có thể không cần refresh nhưng cứ để cho đồng bộ)
  ];

  // Danh sách các tiêu đề tương ứng với từng tab
  final List<String> _titles = [
    'TIN TỔNG HỢP',
    'CHỦ ĐỀ',
    'TIN MỚI NHẤT',
    'CÀI ĐẶT',
  ];

  // Hàm điều hướng màn hình
  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return HomeScreen(key: _screenKeys[0]);
      case 1:
        return CategoryScreen(key: _screenKeys[1]);
      case 2:
        return LatestScreen(key: _screenKeys[2]);
      case 3:
        return SettingsScreen(key: _screenKeys[3]);
      default:
        return const Center(child: Text('Trang không tồn tại'));
    }
  }

  // Hàm xử lý khi nhấn nút Refresh
  void _handleRefresh() {
    // Tìm đến màn hình hiện tại thông qua Key và gọi hàm refresh của nó
    final currentState = _screenKeys[_selectedIndex].currentState;

    // Kiểm tra xem màn hình đó có hàm refreshData() không (chúng ta sẽ viết hàm này ở bước sau)
    if (currentState != null &&
        currentState.runtimeType.toString().contains('State')) {
      try {
        (currentState as dynamic).refreshData();
      } catch (e) {
        debugPrint("Màn hình này không hỗ trợ refresh tự động: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          // Nút Refresh ở góc trên bên phải
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _handleRefresh,
          ),
        ],
        elevation: 2,
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed, // Đảm bảo hiển thị đủ 4 icon
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.article_outlined),
            activeIcon: Icon(Icons.article),
            label: 'Tin tổng hợp',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            activeIcon: Icon(Icons.category),
            label: 'Chủ đề',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time_outlined),
            activeIcon: Icon(Icons.access_time_filled),
            label: 'Tin mới nhất',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Cài đặt',
          ),
        ],
      ),
    );
  }
}
