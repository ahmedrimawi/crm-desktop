import 'package:flutter/material.dart';
import 'package:flutter_frontend/customs/tree_printer.dart';
import 'package:google_fonts/google_fonts.dart';

class SideMenu extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const SideMenu({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  bool isUserMenuExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Container(
        width: 260,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          border: Border.all(width: 1, color: Color(0x20212529)),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Color(0x10212529),
              blurRadius: 6,
              spreadRadius: 2,
              offset: Offset(0, 4), // horizontal, vertical
            ),
          ],
          // border: Border(right: BorderSide(color: Color(0xFFE1E1E1), width: 1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const SizedBox(height: 30),

            // Text(
            //   "ADMIN",
            //   style: GoogleFonts.inter(
            //     fontSize: 18,
            //     fontWeight: FontWeight.bold,
            //     color: const Color(0xFF1E1E1E),
            //   ),
            // ),
            const SizedBox(height: 30),

            _buildMenuItem(Icons.space_dashboard_rounded, "Dashboard", 0),

            _buildMenuItem(Icons.design_services_rounded, "Services", 1),

            /// USERS MANAGEMENT (PARENT)
            _buildExpandableMenu(),

            _buildMenuItem(Icons.settings_outlined, "Settings", 4),
          ],
        ),
      ),
    );
  }

  // ---------------- MAIN MENU ITEM ----------------
  Widget _buildMenuItem(IconData icon, String title, int index) {
    bool selected = widget.selectedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: selected
          ? BoxDecoration(
              color: const Color(0x086C757D),
              borderRadius: BorderRadius.circular(6),
            )
          : const BoxDecoration(),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        horizontalTitleGap: 10,
        minLeadingWidth: 22,
        dense: true,
        visualDensity: const VisualDensity(vertical: -3),
        leading: Icon(
          icon,
          size: 18,
          color: selected ? const Color(0xff212529) : const Color(0xFF6C757D),
        ),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? const Color(0xff212529) : const Color(0xFF6C757D),
          ),
        ),
        onTap: () {
          setState(() {
            isUserMenuExpanded = false;
          });

          widget.onItemSelected(index);
        },
      ),
    );
  }

  // ---------------- EXPANDABLE MENU ----------------
  // Widget _buildExpandableMenu() {
  //   bool isParentSelected =
  //       widget.selectedIndex == 2 || widget.selectedIndex == 3;

  //   return Column(
  //     children: [
  //       /// Parent Menu
  //       InkWell(
  //         onTap: () {
  //           setState(() {
  //             isUserMenuExpanded = !isUserMenuExpanded;
  //           });
  //         },
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
  //           // decoration: isParentSelected
  //           //     ? BoxDecoration(
  //           //         color: const Color(0x251868db),
  //           //         borderRadius: BorderRadius.circular(6),
  //           //       )
  //           //     : null,
  //           child: Row(
  //             children: [
  //               Icon(
  //                 Icons.group_outlined,
  //                 size: 18,
  //                 color: isParentSelected
  //                     ? const Color(0xFF1868db)
  //                     : const Color(0xFF6C757D),
  //               ),

  //               const SizedBox(width: 8),

  //               Expanded(
  //                 child: Text(
  //                   "Users Management",
  //                   style: GoogleFonts.inter(
  //                     fontSize: 14,
  //                     fontWeight: isParentSelected
  //                         ? FontWeight.w600
  //                         : FontWeight.w400,
  //                     color: isParentSelected
  //                         ? const Color(0xFF212529)
  //                         : const Color(0xFF6C757D),
  //                   ),
  //                 ),
  //               ),

  //               Icon(
  //                 isUserMenuExpanded
  //                     ? Icons.keyboard_arrow_up
  //                     : Icons.keyboard_arrow_down,
  //                 size: 18,
  //                 color: Color(0xFFEEEEEE),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),

  //       /// Sub Menu
  //       if (isUserMenuExpanded) ...[
  //         const SizedBox(height: 6),

  //         _buildSubMenuItem(title: "Users", index: 2),

  //         _buildSubMenuItem(title: "Permissions", index: 3),
  //       ],
  //     ],
  //   );
  // }

  Widget _buildExpandableMenu() {
    bool isParentSelected =
        widget.selectedIndex == 2 || widget.selectedIndex == 3;

    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() {
              isUserMenuExpanded = !isUserMenuExpanded;
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              children: [
                Icon(
                  Icons.group_outlined,
                  size: 20,
                  color: const Color(0xff505050),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    "Users Management",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                Icon(
                  isUserMenuExpanded ? Icons.remove : Icons.add,
                  size: 20,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),

        AnimatedCrossFade(
          firstChild: const SizedBox(),
          secondChild: Column(
            children: [
              _buildTreeMenuItem("Users", 2),
              _buildTreeMenuItem("Permissions", 3),
            ],
          ),
          crossFadeState: isUserMenuExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 250),
        ),
      ],
    );
  }

  // ---------------- SUB MENU ITEM ----------------
  Widget _buildSubMenuItem({required String title, required int index}) {
    bool selected = widget.selectedIndex == index;

    return InkWell(
      onTap: () => widget.onItemSelected(index),
      child: Container(
        margin: const EdgeInsets.only(left: 28, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        // decoration: selected
        //     ? BoxDecoration(
        //         color: const Color(0x101868db),
        //         borderRadius: BorderRadius.circular(6),
        //       )
        //     : null,
        child: Row(
          children: [
            Icon(
              Icons.circle,
              size: 6,
              color: selected
                  ? const Color(0xFF1868db)
                  : const Color(0xFF6C757D),
            ),

            const SizedBox(width: 10),

            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected
                    ? const Color(0xFF212529)
                    : const Color(0xFF6C757D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTreeMenuItem(String title, int index) {
    bool selected = widget.selectedIndex == index;

    return InkWell(
      onTap: () => widget.onItemSelected(index),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.only(left: 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Tree
            SizedBox(
              width: 24,
              height: 40,
              child: CustomPaint(painter: TreePainter()),
            ),

            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xffF2F3F7)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
