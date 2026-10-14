import 'package:managed_configurations/managed_configurations.dart';

/// Reads the MDM-pushed managed configuration to determine whether this
/// device is enrolled/managed (e.g. a school-issued device under MDM policy).
class MdmService {
  static Future<bool> isManaged() async {
    try {
      final config = await ManagedConfigurations().getManagedConfigurations;
      final studentId = config?['enrollmentNumber']?.toString();
      return studentId != null && studentId.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
