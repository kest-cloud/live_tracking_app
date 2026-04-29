import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:live_tracking_app/core/services/map_service.dart';

class LocationStreamService {
  final _controller = StreamController<LatLng>.broadcast();

  Stream<LatLng> streamRouteUpdates() {
    final route = MapService.predefinedRoute;
    if (route.isEmpty) {
      return Stream.empty();
    }
    var segmentIndex = 0;
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.isClosed) {
        timer.cancel();
        return;
      }
      final nextIdx = (segmentIndex + 1) % route.length;
      final end = route[nextIdx];
      if (segmentIndex == route.length - 1) {
        segmentIndex = -1;
        return;
      }

      if (segmentIndex == -2) {
        segmentIndex = -1;
        return;
      }

      if (segmentIndex == -1) {
        segmentIndex = 0;
        final firstPoint = route[0];
        _controller.add(firstPoint);
        return;
      }

      _controller.add(end);
      segmentIndex = nextIdx;
    });

    return _controller.stream;
  }

  void dispose() {
    _controller.close();
  }
}
