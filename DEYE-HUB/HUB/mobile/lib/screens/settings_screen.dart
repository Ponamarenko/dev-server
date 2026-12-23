import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  PackageInfo? packageInfo;
  bool isLoading = true;
  
  // Настройки
  bool _darkMode = false;
  bool _notificationsEnabled = true;
  String _serverUrl = 'http://localhost:8000';
  bool _autoRefresh = true;
  int _refreshInterval = 30;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadPackageInfo();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('dark_mode') ?? false;
      _notificationsEnabled = prefs.getBool('notifications_enabled') ?? true;
      _serverUrl = prefs.getString('server_url') ?? 'http://localhost:8000';
      _autoRefresh = prefs.getBool('auto_refresh') ?? true;
      _refreshInterval = prefs.getInt('refresh_interval') ?? 30;
    });
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      setState(() {
        packageInfo = info;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', _darkMode);
    await prefs.setBool('notifications_enabled', _notificationsEnabled);
    await prefs.setString('server_url', _serverUrl);
    await prefs.setBool('auto_refresh', _autoRefresh);
    await prefs.setInt('refresh_interval', _refreshInterval);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Общие'),
          _buildServerSetting(),
          _buildAutoRefreshSetting(),
          const SizedBox(height: 32),
          _buildSectionTitle('Уведомления'),
          _buildNotificationsSetting(),
          const SizedBox(height: 32),
          _buildSectionTitle('Внешний вид'),
          _buildDarkModeSetting(),
          const SizedBox(height: 32),
          _buildSectionTitle('О приложении'),
          _buildAboutSection(),
          const SizedBox(height: 32),
          _buildActionsSection(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildServerSetting() {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.language),
        title: const Text('Адрес сервера'),
        subtitle: Text(_serverUrl),
        trailing: IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () => _showServerUrlDialog(),
        ),
      ),
    );
  }

  Widget _buildAutoRefreshSetting() {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            leading: const Icon(Icons.refresh),
            title: const Text('Автоматическое обновление'),
            subtitle: const Text('Автоматически обновлять данные'),
            value: _autoRefresh,
            onChanged: (value) {
              setState(() {
                _autoRefresh = value;
                _saveSettings();
              });
            },
          ),
          if (_autoRefresh)
            Padding(
              padding: const EdgeInsets.only(left: 72, right: 16, bottom: 16),
              child: Row(
                children: [
                  const Text('Интервал: '),
                  DropdownButton<int>(
                    value: _refreshInterval,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _refreshInterval = value;
                          _saveSettings();
                        });
                      }
                    },
                    items: const [
                      DropdownMenuItem(value: 10, child: Text('10 секунд')),
                      DropdownMenuItem(value: 30, child: Text('30 секунд')),
                      DropdownMenuItem(value: 60, child: Text('1 минута')),
                      DropdownMenuItem(value: 300, child: Text('5 минут')),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationsSetting() {
    return Card(
      child: SwitchListTile(
        leading: const Icon(Icons.notifications),
        title: const Text('Уведомления'),
        subtitle: const Text('Получать уведомления о состоянии устройств'),
        value: _notificationsEnabled,
        onChanged: (value) {
          setState(() {
            _notificationsEnabled = value;
            _saveSettings();
          });
        },
      ),
    );
  }

  Widget _buildDarkModeSetting() {
    return Card(
      child: SwitchListTile(
        leading: const Icon(Icons.dark_mode),
        title: const Text('Тёмная тема'),
        subtitle: const Text('Использовать тёмную тему приложения'),
        value: _darkMode,
        onChanged: (value) {
          setState(() {
            _darkMode = value;
            _saveSettings();
          });
        },
      ),
    );
  }

  Widget _buildAboutSection() {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('О приложении'),
            subtitle: Text(packageInfo?.version ?? '1.0.0'),
          ),
          ListTile(
            leading: const Icon(Icons.build),
            title: const Text('Версия'),
            subtitle: Text(packageInfo?.buildNumber ?? '1'),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Лицензия'),
            subtitle: const Text('MIT License'),
            onTap: () => _showLicenseDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsSection() {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Помощь'),
            onTap: () => _showHelpDialog(),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Выйти'),
            onTap: _logout,
          ),
        ),
      ],
    );
  }

  void _showServerUrlDialog() {
    final controller = TextEditingController(text: _serverUrl);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Адрес сервера'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'http://localhost:8000',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _serverUrl = controller.text;
                _saveSettings();
              });
              Navigator.pop(context);
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  void _showLicenseDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Лицензия MIT'),
        content: const SingleChildScrollView(
          child: Text(
            '''MIT License

Copyright (c) 2024 Deye Hub Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.''',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Помощь'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('• Для начала работы войдите в систему'),
            Text('• Добавьте устройства через главный экран'),
            Text('• Мониторьте телеметрию в реальном времени'),
            Text('• Настраивайте параметры работы инверторов'),
            Text('• Используйте веб-флешер для обновления прошивки'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Выход'),
        content: const Text('Вы уверены, что хотите выйти из системы?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Выйти'),
          ),
        ],
      ),
    );
  }
}