import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../viewmodel/employee_viewmodel.dart';
import 'add_employee_screen.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() =>
      _EmployeeListScreenState();
}

class _EmployeeListScreenState
    extends State<EmployeeListScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
    context
        .read<EmployeeViewModel>()
        .loadEmployee();
    });

  }

  Future<void> logout() async {

    final pref =
    await SharedPreferences
        .getInstance();

    await pref.clear();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
    context,
    "/login",
    (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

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

    title:

    const Text(

    "Employees",

    style: TextStyle(

    fontWeight:
    FontWeight.bold,

    ),

    ),

    actions: [

    Padding(

    padding:
    const EdgeInsets.only(
    right: 12,
    ),

    child:

    IconButton(

    tooltip:
    "Logout",

    onPressed:
    logout,

    icon:

    Container(

    padding:
    const EdgeInsets.all(
    8,
    ),

    decoration:

    BoxDecoration(

    color:
    Colors.red
        .shade50,

    shape:
    BoxShape.circle,

    ),

    child:

    Icon(

    Icons.logout,

    color:
    Colors.red
        .shade700,

    ),

    ),

    ),

    ),

    ],

    ),

    body:

    Consumer<EmployeeViewModel>(

    builder:
    (
    context,
    provider,
    child,
    ) {

    if (provider.filteredEmployee.isEmpty) {

    return Center(

    child:

    Column(

    mainAxisAlignment:
    MainAxisAlignment.center,

    children: [

    Icon(

    provider
        .employees
        .isEmpty

    ? Icons.people_alt_outlined

        : Icons.search_off,

    size: 90,

    color:

    Theme.of(
    context,
    )

        .colorScheme
        .primary,

    ),

    const SizedBox(
    height: 18,
    ),

    Text(

    provider
        .employees
        .isEmpty

    ? "No Employee Found"

        : "No Search Results",

    style:

    Theme.of(
    context,
    )

        .textTheme
        .titleLarge

        ?.copyWith(

    fontWeight:
    FontWeight.bold,

    ),

    ),

    const SizedBox(
    height: 8,
    ),

    Text(

    provider
        .employees
        .isEmpty

    ? "Tap Add Employee to create one"

        : "Try another employee name",

    textAlign:
    TextAlign.center,

    style:

    TextStyle(

    color:
    Colors
        .grey
        .shade600,

    ),

    ),

    ],

    ),

    );
    }

    return Column(

    children: [

    Padding(

    padding:
    const EdgeInsets.all(
    14,
    ),

    child:

    TextField(

    onChanged:
    provider.search,

    decoration:

    InputDecoration(

    hintText:
    "Search Employee",

    prefixIcon:
    const Icon(
    Icons.search,
    ),

    filled:
    true,

    fillColor:

    Theme.of(
    context,
    )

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

    ),

    ),

    ),

    Expanded(

    child:

    ListView.builder(

    padding:
    const EdgeInsets.only(
    bottom: 90,
    ),

    itemCount:

    provider
        .filteredEmployee
        .length,

    itemBuilder:
    (
    context,
    index,
    ) {

    final employee =

    provider
        .filteredEmployee[index];

    return Card(

    elevation: 3,

    margin:

    const EdgeInsets.symmetric(

    horizontal: 12,

    vertical: 6,

    ),

    shape:

    RoundedRectangleBorder(

    borderRadius:

    BorderRadius.circular(
    18,
    ),

    ),

    child:

    ListTile(

    contentPadding:

    const EdgeInsets.all(
    14,
    ),

    leading:

    CircleAvatar(

    radius: 24,

    backgroundColor:

    Theme.of(
    context,
    )

        .colorScheme
        .primaryContainer,

    child:

    Text(

    employee["name"]
        .toString()[0]
        .toUpperCase(),

    style:

    TextStyle(

    color:

    Theme.of(
    context,
    )

        .colorScheme
        .primary,

    fontWeight:
    FontWeight.bold,

    ),

    ),

    ),

    title:

    Text(

    employee["name"],

    style:

    const TextStyle(

    fontSize: 18,

    fontWeight:
    FontWeight.bold,

    ),

    ),

    subtitle:

    Padding(

    padding:
    const EdgeInsets.only(
    top: 8,
    ),

    child:

    Column(

    crossAxisAlignment:
    CrossAxisAlignment.start,

    children: [

    Text(
    employee["department"],
    ),

    Text(
    employee["designation"],
    ),

    Text(
    employee["phone"],
    ),

    ],

    ),

    ),

    trailing:

    Row(

    mainAxisSize:
    MainAxisSize.min,

    children: [

    IconButton(

    icon:

    Icon(

    Icons.edit,

    color:
    Colors.blue.shade700,

    ),

    onPressed: () {

    Navigator.push(

    context,

    MaterialPageRoute(

    builder:
    (_) =>

    AddEmployeeScreen(
    employee:
    employee,
    ),

    ),

    );
    },

    ),

    IconButton(

    icon:

    Icon(

    Icons.delete,

    color:
    Colors.red.shade600,

    ),

    onPressed: () async {

    await provider
        .deleteEmployee(
    employee["id"],
    );
    },

    ),

    ],

    ),

    ),

    );
    },

    ),

    ),

    ],

    );
    },

    ),

    floatingActionButton:

    FloatingActionButton.extended(

    backgroundColor:

    Theme.of(context)
        .colorScheme
        .primary,

    foregroundColor:
    Colors.white,

    elevation: 8,

    icon:
    const Icon(
    Icons.person_add_alt_1,
    ),

    label:

    const Text(

    "Add Employee",

    style:

    TextStyle(

    fontWeight:
    FontWeight.bold,

    ),

    ),

    shape:

    RoundedRectangleBorder(

    borderRadius:
    BorderRadius.circular(
    20,
    ),

    ),

    onPressed: () {

    Navigator.push(

    context,

    MaterialPageRoute(

    builder:
    (_) =>
    const AddEmployeeScreen(),

    ),

    );
    },

    ),

    );

  }
}
