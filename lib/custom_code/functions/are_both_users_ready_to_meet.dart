import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';

bool areBothUsersReadyToMeet(
  List<SelectUserResponseStruct>? responseList,
  DocumentReference? userA,
  DocumentReference? userB,
) {
  if (responseList == null || userA == null || userB == null) {
    return false;
  }
  final bool userAReady = responseList.any(
    (r) => r.userReference == userA && r.responseType == 'Ready to meet',
  );
  final bool userBReady = responseList.any(
    (r) => r.userReference == userB && r.responseType == 'Ready to meet',
  );
  return userAReady && userBReady;
}
