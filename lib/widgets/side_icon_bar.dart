import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/menu_data.dart';

class SideIconBar extends StatelessWidget {

  final int selectedMainMenu;
  final Function(int) onSelected;

  const SideIconBar({
    super.key,
    required this.selectedMainMenu,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 70,
        decoration: BoxDecoration(
         color: Color(0xFFFFFFFF),
         borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
      
          children: List.generate(menus.length, (index) {
      
            bool selected = index == selectedMainMenu;
      
            return InkWell(
      
              onTap: () => onSelected(index),
      
              child: Container(
      
                margin: const EdgeInsets.all(10),
      
                padding: const EdgeInsets.all(10),
      
                decoration: BoxDecoration(
      
                  color: selected
                      ? Color(0xFF212529)
                      : Colors.transparent,
      
                  borderRadius: BorderRadius.circular(80),
      
                ),
      
                child: Icon(menus[index].icon, color: selected ? Color(0xFFFFFFFF) : Color(0x75212529),),
      
              ),
      
            );
      
          }),
      
        ),
      ),
    );
  }
}