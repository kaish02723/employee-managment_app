import 'package:flutter/cupertino.dart';

import '../services/database_service.dart';

class EmployeeViewModel extends ChangeNotifier {

  List<Map<String,dynamic>> employees=[];

  List<Map<String,dynamic>>
  filteredEmployee=[];

  void search(String value){

    if(value.isEmpty){

      filteredEmployee=
          List.from(employees);

    }else{

      filteredEmployee=
          employees.where((e){

            return e["name"]
                .toString()
                .toLowerCase()
                .contains(
              value.toLowerCase(),
            );

          }).toList();

    }

    notifyListeners();
  }

  Future<void> loadEmployee() async {

    employees =
    await DatabaseService.getEmployees();

    filteredEmployee =
        List.from(employees);

    notifyListeners();
  }

  Future<void> addEmployee(
      Map<String,dynamic> data
      ) async{
    await DatabaseService.insert(data);

    await loadEmployee();
  }

  Future<void> deleteEmployee(
      int id
      ) async{
    await DatabaseService.delete(id);

    await loadEmployee();
  }

  Future<void> updateEmployee(
      int id,
      Map<String,dynamic> data
      ) async{
    await DatabaseService.update(id,data);

    await loadEmployee();
  }

}