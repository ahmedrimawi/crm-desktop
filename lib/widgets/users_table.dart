import 'package:flutter/material.dart';
import 'package:flutter_frontend/customs/status_color.dart';
import 'package:flutter_frontend/models/api_service.dart';
import 'package:flutter_frontend/utils/responsive.dart';
import 'package:flutter_frontend/widgets/user_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class UsersTable extends StatefulWidget {
  const UsersTable({super.key});

  @override
  State<UsersTable> createState() => UsersTableState();
}

class UsersTableState extends State<UsersTable> {
  int currentPage = 1;
  int rowsPerPage = 10;
  String selectedRole = "All";
  String searchText = "";

  List<dynamic> users = [];
  bool isLoading = true;

  List<dynamic> filteredUsers = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    setState(() {
      isLoading = true;
    });
    final data = await ApiService.getUsers();

    setState(() {
      users = data["users"] ?? [];
      filteredUsers = List.from(users);
      isLoading = false;
    });
  }

  void searchUsers(String value) {
    searchText = value;
    applyFilters();
  }

  void filterByRole(String role) {
    selectedRole = role;
    applyFilters();
  }

  void applyFilters() {
    setState(() {
      currentPage = 1;

      filteredUsers = users.where((user) {
        final fullName = (user["full_name"] ?? "").toString().toLowerCase();
        final email = (user["email"] ?? "").toString().toLowerCase();
        final role = (user["role_name"] ?? "").toString();

        final matchesSearch =
            fullName.contains(searchText.toLowerCase()) ||
            email.contains(searchText.toLowerCase());
        final matchesRole = selectedRole == "All" || role == selectedRole;

        return matchesSearch && matchesRole;
      }).toList();
    });
  }

  int get totalPages {
    if (filteredUsers.isEmpty) return 1;
    return (filteredUsers.length / rowsPerPage).ceil();
  }

  Future<void> refreshUsers() async {
    await loadUsers();
  }

  List<dynamic> get paginatedUsers {
    final start = (currentPage - 1) * rowsPerPage;

    if (start >= filteredUsers.length) return [];

    final end = (start + rowsPerPage > filteredUsers.length)
        ? filteredUsers.length
        : start + rowsPerPage;

    return filteredUsers.sublist(start, end);
  }

  String formatUaeDateTime(dynamic date) {
    if (date == null || date.toString().isEmpty) {
      return "-";
    }

    try {
      // Parse the UTC date from your API
      DateTime utcDate = DateTime.parse(date.toString()).toUtc();

      // Convert to UAE time (UTC+4)
      DateTime uaeDate = utcDate.add(const Duration(hours: 4));

      // Example: 29 Jun 2026 04:35 PM
      return DateFormat("dd MMM yyyy hh:mm a").format(uaeDate);

      // Or if you prefer:
      // return DateFormat("dd/MM/yyyy hh:mm a").format(uaeDate);
    } catch (e) {
      return "-";
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (Responsive.isMobile(context)) {
      return ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return UserCard(user: users[index]);
        },
      );
    }

    // Table height based on row count
    final double calculatedHeight =
        (paginatedUsers.length * 70) + 48; // rows + header

    const double maxTableHeight = 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ================= TABLE =================
        SizedBox(
          height: calculatedHeight > maxTableHeight
              ? maxTableHeight
              : calculatedHeight,
          child: SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                        dataTableTheme: const DataTableThemeData(
                          dividerThickness: 0,
                        ),
                      ),
                      child: DataTable(
                        dividerThickness: 0,
                        horizontalMargin: 0,
                        columnSpacing: 60,
                        headingRowHeight: 48,
                        dataRowMinHeight: 70,
                        dataRowMaxHeight: 70,
                        headingTextStyle: GoogleFonts.inter(
                          color: const Color(0xFF212529),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        columns: const [
                          DataColumn(label: Text("Username")),
                          DataColumn(label: Text("Access / Permission")),
                          DataColumn(label: Text("Status")),
                          DataColumn(label: Text("Last Login")),
                          DataColumn(label: Text("Created On")),
                          DataColumn(label: Text("Action")),
                        ],
                        rows: paginatedUsers.map((user) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      child: Icon(Icons.person),
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          user["full_name"] ?? "",
                                          style: GoogleFonts.inter(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF212529),
                                          ),
                                        ),
                                        Text(
                                          user["email"] ?? "",
                                          style: GoogleFonts.inter(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFF6C757D),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              DataCell(
                                Text(
                                  user["role_name"] ?? "",
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF212529),
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: getStatusBgColor(
                                      user["status_name"],
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    user["status_name"] ?? "",
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF212529),
                                    ),
                                  ),
                                ),
                              ),

                              DataCell(
                                Text(
                                  formatUaeDateTime(user["last_login"]),
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF212529),
                                  ),
                                ),
                              ),

                              DataCell(
                                Text(
                                  formatUaeDateTime(user["created_on"]),
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF212529),
                                  ),
                                ),
                              ),

                              DataCell(
                                PopupMenuButton<String>(
                                  onSelected: (value) {
                                    if (value == "edit") {
                                      print("Edit User");
                                    }

                                    if (value == "delete") {
                                      print("Delete User");
                                    }
                                  },
                                  itemBuilder: (context) => const [
                                    PopupMenuItem(
                                      value: "edit",
                                      child: Text("Edit User"),
                                    ),
                                    PopupMenuItem(
                                      value: "delete",
                                      child: Text("Delete User"),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        /// ================= FOOTER =================
        _paginationFooter(),
      ],
    );
  }

  /// ================= ROW =================
  DataRow _buildRow(Map<String, String> user) {
    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0x101868db),
                child: Icon(Icons.person_rounded, color: Color(0xFF1868db)),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user["name"]!,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF212529),
                    ),
                  ),
                  Text(
                    user["email"]!,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFADB5BD),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0x25ADB5BD),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              user["role"]!,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF212529),
              ),
            ),
          ),
        ),

        DataCell(
          Text(
            user["lastLogin"]!,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF212529),
            ),
          ),
        ),
        DataCell(
          Text(
            user["created"]!,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF212529),
            ),
          ),
        ),

        DataCell(
          PopupMenuButton<String>(
            tooltip: "",
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: Colors.white,
            elevation: 8,
            offset: const Offset(0, 10),
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0x50ADB5BD)),
              ),
              child: const Icon(
                Icons.more_horiz_rounded,
                size: 18,
                color: Color(0xFF212529),
              ),
            ),
            itemBuilder: (context) => const [
              PopupMenuItem(value: "edit", child: Text("Edit User")),
              PopupMenuItem(value: "reset", child: Text("Reset Password")),
              PopupMenuDivider(),
              PopupMenuItem(
                value: "delete",
                child: Text("Delete User", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ================= FOOTER =================
  Widget _paginationFooter() {
    final start = ((currentPage - 1) * rowsPerPage) + 1;

    final end = (start + rowsPerPage - 1) > filteredUsers.length
        ? filteredUsers.length
        : (start + rowsPerPage - 1);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: [
          Text(
            "Showing $start-$end of ${filteredUsers.length} records",
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF212529),
            ),
          ),

          const Spacer(),

          Text(
            "Rows per page",
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF212529),
            ),
          ),

          const SizedBox(width: 10),

          Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0x50ADB5BD)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF212529),
                ),
                value: rowsPerPage,
                borderRadius: BorderRadius.circular(6),
                icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                items: const [
                  DropdownMenuItem(value: 10, child: Text("10")),
                  DropdownMenuItem(value: 20, child: Text("20")),
                  DropdownMenuItem(value: 30, child: Text("30")),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    rowsPerPage = value;
                    currentPage = 1;
                  });
                },
              ),
            ),
          ),

          const SizedBox(width: 30),

          IconButton(
            onPressed: currentPage > 1
                ? () => setState(() => currentPage = 1)
                : null,
            icon: const Icon(Icons.keyboard_double_arrow_left),
          ),

          // Previous
          IconButton(
            onPressed: currentPage > 1
                ? () => setState(() => currentPage--)
                : null,
            icon: const Icon(Icons.chevron_left),
          ),

          // Page Numbers
          ...List.generate(totalPages, (index) {
            final page = index + 1;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: InkWell(
                onTap: () {
                  setState(() {
                    currentPage = page;
                  });
                },
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: currentPage == page
                        ? const Color(0xFF2563EB)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: currentPage == page
                          ? const Color(0xFF2563EB)
                          : const Color(0xFFE5E7EB),
                    ),
                  ),
                  child: Text(
                    "$page",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: currentPage == page
                          ? Colors.white
                          : const Color(0xFF212529),
                    ),
                  ),
                ),
              ),
            );
          }),

          // Next
          IconButton(
            onPressed: currentPage < totalPages
                ? () => setState(() => currentPage++)
                : null,
            icon: const Icon(Icons.chevron_right),
          ),

          // Last Page
          IconButton(
            onPressed: currentPage < totalPages
                ? () => setState(() => currentPage = totalPages)
                : null,
            icon: const Icon(Icons.keyboard_double_arrow_right),
          ),
        ],
      ),
    );
  }
}
