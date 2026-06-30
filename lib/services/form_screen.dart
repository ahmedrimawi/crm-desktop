import 'package:flutter/material.dart';
import 'package:flutter_frontend/models/api_service.dart';
import 'package:flutter_frontend/services/chart_screen.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() =>
      _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final salaryController = TextEditingController();
  final departmentController = TextEditingController();

  bool loading = false;

  Future<void> submit() async {

    setState(() {
      loading = true;
    });

    bool success = await ApiService.submitForm(
      nameController.text,
      int.parse(ageController.text),
      double.parse(salaryController.text),
      departmentController.text,
    );

    setState(() {
      loading = false;
    });

    if(success){

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChartScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Form"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
              ),
            ),

            TextField(
              controller: ageController,
              decoration: InputDecoration(
                labelText: "Age",
              ),
            ),

            TextField(
              controller: salaryController,
              decoration: InputDecoration(
                labelText: "Salary",
              ),
            ),

            TextField(
              controller: departmentController,
              decoration: InputDecoration(
                labelText: "Department",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : submit,
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}