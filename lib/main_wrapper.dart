import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'features/home/presentation/screens/home_screen.dart';
// Imports novos
import 'features/notes/presentation/screens/notes_screen.dart';
import 'features/ai/presentation/screens/assistant_screen.dart';
import 'features/profile/presentation/screens/profile_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),      // Index 0
    const NotesScreen(),     // Index 1 (Nova tela de notas)
    const AssistantScreen(), // Index 2 (Concierge IA)
    const ProfileScreen(),   // Index 3 (Perfil)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack( // IndexedStack mantém o estado das telas quando troca
        index: _currentIndex,
        children: _pages,
      ),
      
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        // Color transparente para o container externo deixar o shadow do interno aparecer
        color: Colors.transparent, 
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavItem(0, PhosphorIconsFill.house, PhosphorIconsRegular.house, "Home"),
                _buildNavItem(1, PhosphorIconsFill.note, PhosphorIconsRegular.note, "Notes"),
                _buildNavItem(2, PhosphorIconsFill.sparkle, PhosphorIconsRegular.sparkle, "Concierge"),
                _buildNavItem(3, PhosphorIconsFill.user, PhosphorIconsRegular.user, "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData activeIcon, IconData inactiveIcon, String label) {
    final bool isSelected = _currentIndex == index;
    
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 12, vertical: 10),
        decoration: isSelected 
            ? BoxDecoration(
                color: Colors.black, 
                borderRadius: BorderRadius.circular(24),
              )
            : null,
        child: Row(
          children: [
            Icon(
              isSelected ? activeIcon : inactiveIcon,
              color: isSelected ? Colors.white : Colors.grey,
              size: 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}