import 'package:flutter/material.dart';
import '../models/trip_data_model.dart';
import 'trip_card.dart';
import 'count_badge.dart';

class DaySection extends StatefulWidget {
  final String dayTitle;
  final List<TripData> trips;

  const DaySection({
    super.key,
    required this.dayTitle,
    required this.trips,
  });

  @override
  State<DaySection> createState() => _DaySectionState();
}

class _DaySectionState extends State<DaySection> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => expanded = !expanded),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.dayTitle,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              Row(
                children: [
                  CountBadge(count: widget.trips.length),
                  const SizedBox(width: 6),
                  Icon(
                    expanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: Colors.white54,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (expanded)
          Column(
            children:
            widget.trips.map((t) => TripCard(trip: t)).toList(),
          ),
        const SizedBox(height: 24),
      ],
    );
  }
}
