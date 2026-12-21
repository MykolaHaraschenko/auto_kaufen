/// Opens the phone app.
// One method on purpose: a seam for tests.
abstract interface class CallService {
  /// Returns `false` if the device can't make calls.
  Future<bool> call(String phoneNumber);
}
