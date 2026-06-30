import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/api_service.dart';
import 'package:flutter_frontend/widgets/add_user_drawer.dart';
import 'package:flutter_frontend/widgets/users_filter_bar.dart';
import 'package:flutter_frontend/widgets/users_table.dart';
import 'package:google_fonts/google_fonts.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  bool _showDrawer = false;
  int activeUsers = 0;
  int inactiveUsers = 0;
  bool loadingCounts = true;
  List<dynamic> roles = [];
  bool loadingRoles = true;

  final GlobalKey<UsersTableState> usersKey = GlobalKey<UsersTableState>();

  @override
  void initState() {
    super.initState();
    loadCounts();
    loadRoles();
  }

  Future<void> loadCounts() async {
    final data = await ApiService.getUsers(); // 👈 use SAME API

    print("USERS RESPONSE => $data");

    setState(() {
      if (data.isNotEmpty) {
        activeUsers = data["active_users"] ?? 0;
        inactiveUsers = data["inactive_users"] ?? 0;
      }

      loadingCounts = false;
    });
  }

  Future<void> loadRoles() async {
    try {
      final data = await ApiService.getRoles();

      setState(() {
        roles = data;
        loadingRoles = false;
      });
    } catch (e) {
      print("Roles Error: $e");

      setState(() {
        loadingRoles = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 8, vertical: 21
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0x201868db),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 2,
                                  horizontal: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: Color(0xFF1868db),
                                ),
                                child: Text(
                                  "$activeUsers",
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFFFFFFF),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                loadingCounts ? "..." : "Active",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1868db),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 12),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: Color(0x50ADB5BD),
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 2,
                                  horizontal: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: Color(0x20212529),
                                ),
                                child: Text(
                                  "$inactiveUsers",
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF212529),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                loadingCounts ? "..." : "Inactive",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF212529),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Spacer(),

                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              _showDrawer = true;
                            });
                          },
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: Text(
                            "New User",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 42),
                            backgroundColor: const Color(0xFF1868DB),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    UsersFilterBar(
                      roles: roles,
                      onSearchChanged: (value) {
                        usersKey.currentState?.searchUsers(value);
                      },
                      onRoleChanged: (role) {
                        usersKey.currentState?.filterByRole(role);
                      },
                    ),

                    const SizedBox(height: 16),

                    Expanded(child: UsersTable(key: usersKey)),
                  ],
                ),
              ),

              if (_showDrawer)
                Positioned.fill(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _showDrawer = false;
                      });
                    },
                    child: Container(color: Colors.transparent),
                  ),
                ),

              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                right: _showDrawer ? 0 : -500,
                top: 0,
                bottom: 0,
                child: AddUserDrawer(
                  roles: roles,
                  onClose: () {
                    setState(() => _showDrawer = false);
                  },
                  onUserCreated: () async {
                    usersKey.currentState?.refreshUsers();
                    await loadCounts();
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "No any user selected",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF212529),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "Please select any user to see the details",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: Color(0xFF6C757D),
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
