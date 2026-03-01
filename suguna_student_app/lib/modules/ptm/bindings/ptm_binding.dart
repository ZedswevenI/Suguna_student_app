import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_fiis/controllers/my_fiis_controller.dart';

import '../controllers/ptm_controller.dart';

class PtmBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PtmController>(() => PtmController());
  }
}

