// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_tracking_app/presentation/viewmodel/live_tracking_state.dart';
import 'package:live_tracking_app/presentation/viewmodel/live_tracking_view_model.dart';

class TrackingInfoCard extends ConsumerWidget {
  const TrackingInfoCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDelivered = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.isDelivered),
    );
    final etaMinutes = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.etaMinutes),
    );

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ETAHeader(etaMinutes: etaMinutes, isDelivered: isDelivered),
              const SizedBox(height: 20),
              const _CourierProfileCard(),
              const SizedBox(height: 20),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ETAHeader extends StatelessWidget {
  final int etaMinutes;
  final bool isDelivered;
  const _ETAHeader({required this.etaMinutes, required this.isDelivered});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: Row(
        key: ValueKey(isDelivered),
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDelivered
                  ? Colors.green.withOpacity(0.1)
                  : Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isDelivered ? Icons.check_circle : Icons.access_time_filled,
              color: isDelivered ? Colors.green : Colors.blue,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isDelivered ? 'Success!' : 'On the way',
                  style: TextStyle(
                    color: isDelivered ? Colors.green : Colors.blue,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  isDelivered
                      ? 'Your package has been delivered!'
                      : 'Arriving in $etaMinutes minutes',
                  style: TextStyle(
                    color: Colors.grey[900],
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CourierProfileCard extends ConsumerWidget {
  const _CourierProfileCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicleType = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.vehicleType),
    );
    final isDelivered = ref.watch(
      liveTrackingViewModelProvider.select((s) => s.isDelivered),
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey,
                backgroundImage: NetworkImage(
                  'https://randomuser.me/api/portraits/women/44.jpg',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Temitope Orisabiyi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Courier',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => ref
                              .read(liveTrackingViewModelProvider.notifier)
                              .toggleVehicleType(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              switch (vehicleType) {
                                VehicleType.bike => 'Bike',
                                VehicleType.motorcycle => 'Motorcycle',
                                VehicleType.car => 'Car',
                              },
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call, size: 20, color: Colors.white),
                label: const Text(
                  'Call',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF4D00),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order ID',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'ORD-682834513',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              _StatusPill(label: isDelivered ? 'Delivered' : 'On Delivery'),
            ],
          ),
          const SizedBox(height: 24),
          _DeliveryTimeline(isDelivered: isDelivered),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  const _StatusPill({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDelivered = label == 'Delivered';
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isDelivered ? Colors.green : const Color(0xFFFFF2EC),
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDelivered
            ? [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isDelivered ? Icons.verified : Icons.circle,
            size: 14,
            color: isDelivered ? Colors.white : const Color(0xFFFF4D00),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: isDelivered ? Colors.white : const Color(0xFFFF4D00),
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveryTimeline extends StatelessWidget {
  final bool isDelivered;
  const _DeliveryTimeline({required this.isDelivered});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TimelineItem(
          icon: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isDelivered ? Colors.grey : const Color(0xFFFF4D00),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.circle,
              size: 12,
              color: isDelivered ? Colors.grey : const Color(0xFFFF4D00),
            ),
          ),
          title: isDelivered ? 'Delivered' : 'On Delivery',
          subtitle: 'Courier is delivering the package',
          details: isDelivered ? null : 'In transit',
          time: '10:47 AM',
          date: '18 Jan, 2026',
          isActive: !isDelivered,
          showLine: true,
        ),
        _TimelineItem(
          icon: Icon(
            isDelivered ? Icons.check_circle : Icons.location_on_outlined,
            color: isDelivered ? Colors.green : Colors.grey,
            size: 28,
          ),
          title: 'Delivered',
          subtitle: 'Akobo, Ibadan',
          time: isDelivered ? 'Now' : '----------',
          date: isDelivered ? 'Today' : '----------',
          isActive: isDelivered,
          showLine: false,
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  final String? details;
  final String time;
  final String date;
  final bool isActive;
  final bool showLine;

  const _TimelineItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.details,
    required this.time,
    required this.date,
    required this.isActive,
    required this.showLine,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              SizedBox(width: 28, height: 28, child: Center(child: icon)),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 2,
                    decoration: BoxDecoration(
                      color: isActive ? const Color(0xFFFF4D00) : Colors.grey,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: isActive ? Colors.grey[800] : Colors.grey[400],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isActive ? Colors.black87 : Colors.grey[500],
                  ),
                ),
                if (details != null)
                  Text(
                    details!,
                    style: TextStyle(fontSize: 13, color: Colors.grey[400]),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: TextStyle(
                  fontSize: 14,
                  color: isActive ? Colors.grey[800] : Colors.grey[400],
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.black87 : Colors.grey[500],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
