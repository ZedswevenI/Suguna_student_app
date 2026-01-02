import 'package:get/get.dart';

class MyCircularsController extends GetxController {
  var isLoading = false.obs;
  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;
  var batchCode = 'MDUTW46H01'.obs;

  // Circulars grouped by date
  var circularsByDate = <String, List<Map<String, dynamic>>>{}.obs;
  var circularReadStatus =
      <String, bool>{}.obs; // Key: circularId, Value: isRead

  @override
  void onInit() {
    super.onInit();
    loadCirculars();
  }

  Future<void> loadCirculars() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load circulars
      await Future.delayed(const Duration(seconds: 1));

      // Sample data grouped by date
      circularsByDate.value = {
        'Sunday, November 2, 2025': [
          {
            'id': '1',
            'description': 'Important notice regarding upcoming examinations',
            'date': '2025-11-02',
          },
          {
            'id': '2',
            'description': 'Schedule for parent-teacher meeting',
            'date': '2025-11-02',
          },
        ],
        'Tuesday, September 2, 2025': [
          {
            'id': '3',
            'description': 'Holiday announcement for Independence Day',
            'date': '2025-09-02',
          },
        ],
      };

      // Initialize read status
      for (var dateGroup in circularsByDate.values) {
        for (var circular in dateGroup) {
          final id = circular['id']?.toString() ?? '';
          if (id.isNotEmpty) {
            circularReadStatus[id] = false;
          }
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load circulars');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleReadStatus(String circularId) {
    if (circularId.isEmpty) return;
    circularReadStatus[circularId] = !(circularReadStatus[circularId] ?? false);
    // TODO: Implement API call to update read status
  }

  bool isRead(String circularId) {
    if (circularId.isEmpty) return false;
    return circularReadStatus[circularId] ?? false;
  }
}
