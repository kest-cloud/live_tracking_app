abstract class LocationService {
  Future<bool> ensureLocationPermission();
}

class LocationServiceImpl implements LocationService {
  @override
  Future<bool> ensureLocationPermission() async {
    return true;
  }
}
