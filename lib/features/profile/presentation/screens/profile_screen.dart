import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Avatar Gigante
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.mustard,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.1))
                    ],
                  ),
                  child: const Icon(PhosphorIconsBold.user, size: 48, color: Colors.black),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Satya Nadella", // Mock
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Premium Member",
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
              ),
              
              const SizedBox(height: 40),

              // Seção de IA (Configuração do Modelo)
              _buildSectionHeader("AI Concierge Settings"),
              _buildSettingsTile(
                icon: PhosphorIconsRegular.brain,
                title: "AI Model Source",
                subtitle: "Local (Llama 3 - 4GB)",
                trailing: const Icon(PhosphorIconsBold.downloadSimple, color: AppColors.mustardDark),
                onTap: () {
                  // Aqui abriria o modal para baixar do Hugging Face
                  _showModelSelector(context);
                },
              ),
               _buildSettingsTile(
                icon: PhosphorIconsRegular.robot,
                title: "Concierge Personality",
                subtitle: "Professional Assistant",
              ),

              const SizedBox(height: 24),

              // Seção Geral
              _buildSectionHeader("General"),
              _buildSettingsTile(icon: PhosphorIconsRegular.paintBucket, title: "Theme", subtitle: "System Default"),
              _buildSettingsTile(icon: PhosphorIconsRegular.lock, title: "Privacy & Security"),
              _buildSettingsTile(icon: PhosphorIconsRegular.cloudArrowUp, title: "Backup & Sync"),
              
              const SizedBox(height: 24),
              
              // Logout
              TextButton(
                onPressed: () {},
                child: const Text("Log Out", style: TextStyle(color: Colors.red)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12, 
          fontWeight: FontWeight.bold, 
          color: Colors.grey,
          letterSpacing: 1.2
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon, 
    required String title, 
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
        ]
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.scaffoldLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.black87, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)) : null,
        trailing: trailing ?? const Icon(PhosphorIconsRegular.caretRight, size: 16),
      ),
    );
  }

  void _showModelSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        height: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select AI Model", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildModelOption("Cloud (OpenAI/Gemini)", "Requires Internet", true),
            _buildModelOption("Local: Gemma 2B", "Installed • Fast", false),
            _buildModelOption("Hugging Face: Llama 3", "Download (4.2GB)", false),
            _buildModelOption("Hugging Face: Mistral", "Download (3.8GB)", false),
          ],
        ),
      ),
    );
  }

  Widget _buildModelOption(String name, String status, bool selected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: selected ? AppColors.mustard : Colors.grey[200]!),
        borderRadius: BorderRadius.circular(16),
        color: selected ? AppColors.mustard.withOpacity(0.1) : Colors.transparent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(status, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          if (selected) const Icon(PhosphorIconsFill.checkCircle, color: AppColors.mustardDark)
        ],
      ),
    );
  }
}