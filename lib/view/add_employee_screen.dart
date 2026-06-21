import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/employee_viewmodel.dart';

class AddEmployeeScreen extends StatefulWidget {
  final Map<String, dynamic>? employee;

  const AddEmployeeScreen({
    super.key,
    this.employee,
  });

  @override
  State<AddEmployeeScreen> createState() =>
      _AddEmployeeScreenState();
}

class _AddEmployeeScreenState
    extends State<AddEmployeeScreen> {
  final formKey =
  GlobalKey<FormState>();

  final name =
  TextEditingController();

  final department =
  TextEditingController();

  final designation =
  TextEditingController();

  final phone =
  TextEditingController();

  bool get isEdit =>
      widget.employee != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      name.text =
      widget.employee!["name"];

      department.text =
      widget.employee![
      "department"];

      designation.text =
      widget.employee![
      "designation"];

      phone.text =
      widget.employee![
      "phone"];
    }
  }

  @override
  void dispose() {
    name.dispose();
    department.dispose();
    designation.dispose();
    phone.dispose();

    super.dispose();
  }

  Future<void> save() async {
    if (!formKey.currentState!
        .validate()) {
      return;
    }

    final data = {
      "name":
      name.text.trim(),

      "department":
      department.text
          .trim(),

      "designation":
      designation.text
          .trim(),

      "phone":
      phone.text.trim(),
    };

    final vm =
    context.read<
        EmployeeViewModel>();

    if (isEdit) {
      await vm.updateEmployee(
        widget.employee!["id"],
        data,
      );
    } else {
      await vm.addEmployee(
        data,
      );
    }

    if (!mounted) return;

    Navigator.pop(context);
  }

  InputDecoration fieldStyle(
      String label,
      IconData icon,
      ) {
    return InputDecoration(
      labelText: label,

      prefixIcon:
      Icon(icon),

      filled: true,

      fillColor:

      Theme.of(context)
          .colorScheme
          .surfaceContainerHighest,

      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        BorderSide.none,
      ),

      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        BorderSide(
          color:

          Theme.of(context)
              .colorScheme
              .primary,

          width: 2,
        ),
      ),

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor:

      Theme.of(context)
          .colorScheme
          .surface,

      appBar: AppBar(
        centerTitle: true,

        elevation: 0,

        backgroundColor:

        Theme.of(context)
            .colorScheme
            .primaryContainer,

        title: Text(
          isEdit
              ? "Edit Employee"
              : "Add Employee",

          style:
          const TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          18,
        ),

        child: Form(
          key: formKey,

          child:
          SingleChildScrollView(
            child: Column(
              children: [

                TextFormField(
                  controller:
                  name,

                  decoration:
                  fieldStyle(
                    "Employee Name",
                    Icons.person,
                  ),

                  validator:
                      (v) =>
                  v!
                      .isEmpty
                      ? "Enter Name"
                      : null,
                ),

                const SizedBox(
                  height: 18,
                ),

                TextFormField(
                  controller:
                  department,

                  decoration:
                  fieldStyle(
                    "Department",
                    Icons.business,
                  ),

                  validator:
                      (v) =>
                  v!
                      .isEmpty
                      ? "Enter Department"
                      : null,
                ),

                const SizedBox(
                  height: 18,
                ),

                TextFormField(
                  controller:
                  designation,

                  decoration:
                  fieldStyle(
                    "Designation",
                    Icons.badge,
                  ),

                  validator:
                      (v) =>
                  v!
                      .isEmpty
                      ? "Enter Designation"
                      : null,
                ),

                const SizedBox(
                  height: 18,
                ),

                TextFormField(
                  controller:
                  phone,

                  keyboardType:
                  TextInputType
                      .phone,

                  decoration:
                  fieldStyle(
                    "Phone Number",
                    Icons.phone,
                  ),

                  validator:
                      (v) {
                    if (v ==
                        null ||
                        v.length !=
                            10) {
                      return "Enter valid phone";
                    }

                    return null;
                  },
                ),

                const SizedBox(
                  height: 32,
                ),

                SizedBox(
                  width:
                  double.infinity,

                  height: 58,

                  child:
                  ElevatedButton(

                    style:

                    ElevatedButton
                        .styleFrom(

                      backgroundColor:

                      Theme.of(
                          context)
                          .colorScheme
                          .primary,

                      foregroundColor:
                      Colors.white,

                      elevation:
                      6,

                      shape:

                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),

                      ),
                    ),

                    onPressed:
                    save,

                    child:
                    Text(

                      isEdit
                          ? "UPDATE EMPLOYEE"
                          : "SAVE EMPLOYEE",

                      style:
                      const TextStyle(

                        fontSize:
                        16,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}