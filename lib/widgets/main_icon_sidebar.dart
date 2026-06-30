import 'package:flutter/material.dart';

class MainIconSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const MainIconSidebar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(
            color: Color(0xffECECEC),
          ),
        ),
      ),
      child: Column(
        children: [

          const SizedBox(height: 16),

          _icon(Icons.dashboard_outlined, 0),

          _icon(Icons.bar_chart, 1),

          _icon(Icons.view_list_outlined, 2),

          _icon(Icons.check_box_outlined, 3),

          _icon(Icons.mail_outline, 4),

          _icon(Icons.pie_chart_outline, 5),

          _icon(Icons.people_outline, 6),

          _icon(Icons.settings_outlined, 7),
        ],
      ),
    );
  }

  Widget _icon(IconData icon, int index) {
    final selected = index == selectedIndex;

    return InkWell(
      onTap: () => onSelected(index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xffF3F4F6)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }
}