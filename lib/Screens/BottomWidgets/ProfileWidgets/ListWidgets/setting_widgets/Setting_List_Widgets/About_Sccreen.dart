import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('About YouTube'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // YouTube & Google Header
             
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Google Company Info
                   
                  const SizedBox(height: 16),
                  
                  // Legal & Policy Links
                     
                  _buildPolicyCard(
                    title: 'Privacy Policy',
                    description: 'How Google protects your data',
                    url: 'https://policies.google.com/privacy',
                  ),
                  
                  _buildPolicyCard(
                    title: 'Terms of Service',
                    description: 'YouTube terms and conditions',
                    url: 'https://www.youtube.com/t/terms',
                  ),
                  
                  _buildPolicyCard(
                    title: 'Open Source',
                    description: 'Licenses for open source software',
                    onTap: () {
                      showLicensePage(
                        context: context,
                        applicationName: 'YouTube',
                      );
                    },
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Copyright Notice
                     ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPolicyCard({
    required String title,
    required String description,
    String? url,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _getIconForTitle(title),
            color: Colors.red,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap ?? (url != null ? () => _launchURL(url) : null),
      ),
    );
  }

  IconData _getIconForTitle(String title) {
    if (title.contains('Privacy')) return Icons.privacy_tip;
    if (title.contains('Terms')) return Icons.description;
    if (title.contains('Open Source')) return Icons.code;
    return Icons.info;
  }

  Future<void> _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}