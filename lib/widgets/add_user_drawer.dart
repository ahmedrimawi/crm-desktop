import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_frontend/customs/custom_dropdown.dart';
import 'package:flutter_frontend/customs/custom_text_field.dart';
import 'package:flutter_frontend/models/api_service.dart';
import 'package:google_fonts/google_fonts.dart';

class AddUserDrawer extends StatefulWidget {
  final VoidCallback onClose;
  final VoidCallback onUserCreated;
  final List<dynamic> roles;

  const AddUserDrawer({
    super.key,
    required this.onClose,
    required this.onUserCreated,
    required this.roles,
  });

  @override
  State<AddUserDrawer> createState() => _AddUserDrawerState();
}

class _AddUserDrawerState extends State<AddUserDrawer> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();

  String? selectedRole;
  String? selectedStatus;
  bool isLoading = false;

  // List<dynamic> roles = [];
  int? selectedRoleId;

  @override
  void initState() {
    super.initState();
    // loadRoles();
  }

  // Future<void> loadRoles() async {
  //   final result = await ApiService.getRoles();

  //   setState(() {
  //     roles = result;
  //   });
  // }

  Future<void> showPasswordDialog(String password) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("User Created Successfully"),
          content: Row(
            children: [
              Expanded(
                child: SelectableText(
                  password,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: password));

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Password copied")),
                  );
                },
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // close popup
                widget.onClose(); // close drawer
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Material(
        elevation: 20,
        child: Container(
          width: 450,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Create New User",
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              CustomTextField(
                controller: fullNameController,
                label: "Full Name",
                icon: Icons.person_rounded,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                controller: emailController,
                label: "Email Address",
                icon: Icons.email_rounded,
              ),

              const SizedBox(height: 20),
              widget.roles.isEmpty
                  ? const CircularProgressIndicator()
                  : CustomDropdown<int>(
                      label: "Role",
                      icon: Icons.badge_outlined,
                      value: selectedRoleId,
                      items: widget.roles.map<DropdownMenuItem<int>>((role) {
                        return DropdownMenuItem<int>(
                          value: role["id"],
                          child: Text(role["role_name"]),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedRoleId = value;
                        });
                      },
                    ),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: widget.onClose,
                      child: const Text("Cancel"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (fullNameController.text.isEmpty ||
                                  emailController.text.isEmpty ||
                                  selectedRoleId == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please fill all required fields",
                                    ),
                                  ),
                                );
                                return;
                              }

                              setState(() {
                                isLoading = true;
                              });

                              final result = await ApiService.createUser(
                                fullName: fullNameController.text.trim(),
                                email: emailController.text.trim(),
                                roleId: selectedRoleId!,
                              );

                              setState(() {
                                isLoading = false;
                              });

                              if (result != null && result["success"] == true) {
                                final password = result["generated_password"];

                                await showPasswordDialog(password);
                                widget.onUserCreated();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      result?["detail"] ??
                                          "Failed to create user",
                                    ),
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1868DB),
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text("Save User"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
    );
  }
}
