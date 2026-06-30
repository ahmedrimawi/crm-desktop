import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardHeader extends StatelessWidget {
  final String title;
  final UserModel user;

  const DashboardHeader({super.key, required this.title, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 21),
      decoration: const BoxDecoration(color: Color(0xFFFFFFFF)),
      child: Row(
        children: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),

          // Text(
          //   title,
          //   style: GoogleFonts.inter(
          //     fontSize: 21,
          //     fontWeight: FontWeight.w600,
          //     color: Color(0xFF212529),
          //   ),
          // ),

          const SizedBox.shrink(),

          const Spacer(),

          // Container(
          //   padding: EdgeInsets.all(6),
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(4),
          //     border: Border.all(width: 1, color: const Color(0x50ADB5BD)),
          //   ),
          //   child: Icon(
          //     Icons.person_rounded,
          //     size: 21,
          //     color: Color(0xFF6C757D),
          //   ),
          // ),
          // // const CircleAvatar(child: Icon(Icons.person),backgroundColor: ,),
          // SizedBox(width: 12,),

          // Column(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Text(
          //       user.fullName,
          //       style: GoogleFonts.inter(
          //         fontSize: 11,
          //         fontWeight: FontWeight.w500,
          //         color: Color(0xFF212529),
          //       ),
          //     ),
          //     Text(
          //       user.roleName,
          //       style: GoogleFonts.inter(
          //         fontSize: 10,
          //         fontWeight: FontWeight.w400,
          //         color: Color(0xFF6C757D),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
