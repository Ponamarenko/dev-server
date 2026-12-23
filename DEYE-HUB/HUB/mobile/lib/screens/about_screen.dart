import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  PackageInfo? packageInfo;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('О Deye Hub'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildDescription(),
                  const SizedBox(height: 32),
                  _buildFeatures(),
                  const SizedBox(height: 32),
                  _buildVersionInfo(),
                  const SizedBox(height: 32),
                  _buildLinks(),
                  const SizedBox(height: 32),
                  _buildLicense(),
                ],
              ),
            ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF007cba), Color(0xFF0056b3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.power,
              color: Colors.white,
              size: 60,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Deye Hub',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF007cba),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Версия ${packageInfo?.version ?? '1.0.0'}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Описание',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Deye Hub - это комплексная система для мониторинга и управления '
              'гибридными инверторами Deye. Приложение предоставляет '
              'реальное отслеживание производительности, управление '
              'настройками и удаленный доступ к вашим устройствам.',
              style: TextStyle(
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatures() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Основные функции',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildFeatureItem(
              icon: Icons.monitoring,
              title: 'Мониторинг в реальном времени',
              description: 'Отслеживайте производительность инверторов в реальном времени',
            ),
            _buildFeatureItem(
              icon: Icons.device_thermostat,
              title: 'Телеметрия',
              description: 'Детальная информация о PV, батарее, сети и нагрузке',
            ),
            _buildFeatureItem(
              icon: Icons.settings,
              title: 'Удаленное управление',
              description: 'Изменяйте настройки инверторов удаленно',
            ),
            _buildFeatureItem(
              icon: Bluetooth,
              title: 'Множественные транспортные протоколы',
              description: 'Поддержка BLE, Wi-Fi и RS-485',
            ),
            _buildFeatureItem(
              icon: Icons.graphic_eq,
              title: 'Графики и аналитика',
              description: 'Визуализация данных и статистика производительности',
            ),
            _buildFeatureItem(
              icon: Icons.notifications,
              title: 'Уведомления',
              description: 'Получайте оповещения о важных событиях',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF007cba).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF007cba),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Информация о версии',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildVersionRow('Версия приложения', packageInfo?.version ?? '1.0.0'),
            _buildVersionRow('Номер сборки', packageInfo?.buildNumber ?? '1'),
            _buildVersionRow('Платформа', packageInfo?.platform ?? 'Unknown'),
          ],
        ),
      ),
    );
  }

  Widget _buildVersionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildLinks() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ссылки',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildLinkItem(
              icon: Icons.code,
              title: 'GitHub',
              url: 'https://github.com/Ponamarenko/deye-hub',
              onTap: () => _launchUrl('https://github.com/Ponamarenko/deye-hub'),
            ),
            _buildLinkItem(
              icon: Icons.description,
              title: 'Документация',
              url: 'https://github.com/Ponamarenko/deye-hub/blob/main/README.md',
              onTap: () => _launchUrl('https://github.com/Ponamarenko/deye-hub/blob/main/README.md'),
            ),
            _buildLinkItem(
              icon: Icons.bug_report,
              title: 'Сообщить об ошибке',
              url: 'https://github.com/Ponamarenko/deye-hub/issues',
              onTap: () => _launchUrl('https://github.com/Ponamarenko/deye-hub/issues'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLinkItem({
    required IconData icon,
    required String title,
    required String url,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF007cba)),
      title: Text(title),
      trailing: const Icon(Icons.open_in_new),
      onTap: onTap,
    );
  }

  Widget _buildLicense() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Лицензия',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Это приложение распространяется под лицензией MIT. '
              'Вы можете свободно использовать, модифицировать и '
              'распространять этот программный продукт при условии '
              'сохранения уведомления об авторских правах.',
              style: TextStyle(
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _showLicenseDialog(),
              icon: const Icon(Icons.description),
              label: const Text('Полный текст лицензии'),
            ),
          ],
        ),
      ),
    );
  }

  void _launchUrl(String url) {
    // TODO: Реализация открытия URL
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Открытие: $url')),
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
}