import 'package:get/get.dart';
import 'package:studenttablegetx/database/models/db_model.dart';
import 'package:studenttablegetx/database/models/db_functions.dart'; // Controller

class DetailsController extends GetxController {
  late StudentModel student;
  final currentStudent = Rxn<StudentModel>();

  void initialize(StudentModel stu) {
    student = stu;
    currentStudent.value = stu;
  }

  Future<void> deleteStudentRecord() async {
    await Get.find<DbController>().deleteStudent(student);
    Get.back(); // close dialog
    Get.back(); // go back
  }
}
