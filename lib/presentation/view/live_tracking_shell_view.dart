import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_tracking_app/core/services/providers.dart';
import 'package:live_tracking_app/presentation/viewmodel/live_tracking_view_model.dart';
import 'package:live_tracking_app/presentation/widgets/map_placeholder.dart';
import 'package:live_tracking_app/presentation/widgets/tracking_info_card.dart';

class LiveTrackingShellView extends ConsumerWidget {
  const LiveTrackingShellView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initialCameraPosition = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.initialCameraPosition),
    );

    final riderPosition = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.riderPosition),
    );
    final followRiderCamera = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.followRiderCamera),
    );
    final markers = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.markers),
    );
    final polylines = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.polylines),
    );
    final isLoading = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.isLoading),
    );
    final mapService = ref.watch(mapServiceProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          LiveTrackingMap(
            initialCameraPosition: initialCameraPosition,
            riderPosition: riderPosition,
            followRiderCamera: followRiderCamera,
            markers: markers,
            polylines: polylines,
            mapService: mapService,
            onMapCreated: (controller) {},
          ),
          // Transparent Header
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            right: 16,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x11000000),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      'Live Tracking',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),
          // Bottom Info Card
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: TrackingInfoCard(),
          ),
          if (isLoading)
            const Positioned.fill(
              child: ColoredBox(
                color: Colors.black26,
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFFFF4D00)),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ref
            .read(liveTrackingViewModelProvider.notifier)
            .toggleFollowRiderCamera,
        child: Icon(followRiderCamera ? Icons.gps_fixed : Icons.gps_not_fixed),
      ),
    );
  }
}
