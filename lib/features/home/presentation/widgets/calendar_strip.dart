import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';

class CalendarStrip extends StatefulWidget {
  const CalendarStrip({super.key});

  @override
  State<CalendarStrip> createState() => _CalendarStripState();
}

class _CalendarStripState extends State<CalendarStrip> {
  // Mockando uma data selecionada (ex: Hoje)
  int selectedIndex = 2; 

  @override
  Widget build(BuildContext context) {
    // Gera os próximos 7 dias para exibir
    final today = DateTime.now();
    final days = List.generate(7, (index) => today.add(Duration(days: index)));

    return SizedBox(
      height: 85, // Altura da faixa
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final date = days[index];
          final isSelected = index == selectedIndex;
          
          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: Container(
              width: 60,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.mustard : Colors.transparent, // Amarelo se selecionado
                borderRadius: BorderRadius.circular(24),
                border: isSelected ? null : Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date), // Ex: Mon, Tue
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected ? Colors.black : Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('d').format(date), // Ex: 20, 21
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.black : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}