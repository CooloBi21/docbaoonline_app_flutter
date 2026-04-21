import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart'; // Để lấy ThemeProvider

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  SettingsScreenState createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  void refreshData() {} // Không cần làm gì khi nhấn refresh ở đây

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "CÀI ĐẶT GIAO DIỆN",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SwitchListTile(
          title: const Text("Chế độ tối (Dark Mode)"),
          value: themeProvider.isDarkMode,
          onChanged: (value) => themeProvider.toggleTheme(),
        ),
        const Divider(),
        const Text(
          "THÔNG TIN ỨNG DỤNG",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const ListTile(
          leading: Icon(Icons.person),
          title: Text("Họ tên: Lê Nguyễn Hoàng"),
        ),
        const ListTile(
          leading: Icon(Icons.badge),
          title: Text("MSSV: 2224802010814"),
        ),
      ],
    );
  }
}
