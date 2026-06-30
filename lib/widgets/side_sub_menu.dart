import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/menu_data.dart';
import 'package:google_fonts/google_fonts.dart';

class SideSubMenu extends StatelessWidget {
  final int selectedMainMenu;
  final int selectedSubMenu;

  final Function(int page) onSubSelected;

  const SideSubMenu({
    super.key,
    required this.selectedMainMenu,
    required this.selectedSubMenu,
    required this.onSubSelected,
  });

  @override
  Widget build(BuildContext context) {
    final section = menus[selectedMainMenu];

    return SizedBox(
      width: 220,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 8),
            child: Text(
              section.title,
              style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color:  Color(0xff212529)
                ),
            ),
          ),

          /// HOME
          if (section.children.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Dashboard", style: TextStyle(fontSize: 16)),
            ),

          /// SUB MENUS
          ...List.generate(section.children.length, (index) {
            final item = section.children[index];

            bool selected = item.pageIndex == selectedSubMenu;

            return ListTile(
              selected: selected,

              title: Text(
                item.title,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected
                      ? const Color(0xff212529)
                      : const Color(0xFF6C757D),
                ),
              ),

              onTap: () {
                onSubSelected(item.pageIndex);
              },
            );
          }),
        ],
      ),
    );
  }
}
