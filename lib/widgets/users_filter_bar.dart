import 'package:flutter/material.dart';
import 'package:flutter_frontend/utils/responsive.dart';
import 'package:google_fonts/google_fonts.dart';

class UsersFilterBar extends StatefulWidget {
  final List<dynamic> roles;
  final Function(String) onSearchChanged;
  final Function(String) onRoleChanged;
  const UsersFilterBar({
    super.key,
    required this.onSearchChanged,
    required this.roles,
    required this.onRoleChanged,
  });

  

  @override
  State<UsersFilterBar> createState() => _UsersFilterBarState();
}


class _UsersFilterBarState extends State<UsersFilterBar> {
  String? permission = "All";
  

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    const double filterHeight = 42;

    return
    /// Search
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: isMobile ? double.infinity : 320,
          height: filterHeight,
          child: TextField(
            onChanged: (value) {
                    // setState(() {
                    //   permission = value!;
                    // });
                     widget.onSearchChanged(value);
                  },
            decoration: InputDecoration(
              hintText: "Search by name or email",
              hintStyle: GoogleFonts.inter(
                color: Color(0xFF212529),
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: Color(0xFF212529),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(width: 1, color: Color(0x50ADB5BD)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(width: 1, color: Color(0x50ADB5BD)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(width: 1, color: Color(0xFFADB5BD)),
              ),
            ),
          ),
        ),
        Row(
          children: [
            Container(
              height: filterHeight,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(width: 1, color: const Color(0x50ADB5BD)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: permission,
                  isDense: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  items: [
                    DropdownMenuItem(
                      value: "All",
                      child: Text(
                        "All Permissions",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                          color: Color(0xFF212529),
                        ),
                      ),
                    ),
                    ...widget.roles.map<DropdownMenuItem<String>>((role) {
                      return DropdownMenuItem<String>(
                        value: role["role_name"],
                        child: Text(
                          role["role_name"],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: const Color(0xFF212529),
                          ),
                        ),
                      );
                    }),
                  ],
                  onChanged: (value) {
                    setState(() {
                      permission = value!;
                    });
                     widget.onRoleChanged(value!);
                  },
                ),
              ),
            ),
            SizedBox(width: 12),
            SizedBox(
              height: filterHeight,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                    initialDate: DateTime.now(),
                  );
                },
                icon: const Icon(
                  Icons.calendar_month_rounded,
                  size: 18,
                  color: Color(0xFF212529),
                ),
                label: Text(
                  "Created Date",
                  style: GoogleFonts.inter(
                    color: Color(0xFF212529),
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  side: const BorderSide(color: Color(0x50ADB5BD)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            /// Add User Button
          ],
        ),
      ],

      /// Permission Filter

      /// Date Filter
    );
  }
}
