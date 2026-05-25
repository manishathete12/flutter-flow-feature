// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/backend/sqlite/sqlite_manager.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
import '/custom_code/dio_api_service.dart';

/// ---------------- TicketCard ----------------
class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.category,
    this.banner,
  });

  final String title;
  final String description;
  final String date;
  final String time;
  final String location;
  final String category;
  final String? banner;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------- Banner ----------------
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
            child: Image.network(
              banner ?? '',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Icon(Icons.image_not_supported, size: 40),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ---------------- Category ----------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              category.toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.blueAccent,
              ),
            ),
          ),

          const SizedBox(height: 4),

          // ---------------- Title ----------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 6),

          // ---------------- Description ----------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ---------------- Date | Time | Location ----------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _InfoItem(Icons.event, date),
                _InfoItem(Icons.access_time, time),
                _InfoItem(Icons.location_on, location),
              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

/// ---------------- Helper Widget ----------------
class _InfoItem extends StatelessWidget {
  const _InfoItem(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

/// ---------------- ApiTestWidget ----------------
class ApiTestWidget extends StatefulWidget {
  const ApiTestWidget({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<ApiTestWidget> createState() => _ApiTestWidgetState();
}

class _ApiTestWidgetState extends State<ApiTestWidget> {
  final DioApiService _apiService = DioApiService();

  List<dynamic> events = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      final response =
          await _apiService.getRequest('f693a575-db77-4ebe-a1ac-ffe06304bf65');

      setState(() {
        events = response.data as List<dynamic>;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error != null) {
      return Center(child: Text('Error: $error'));
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final item = events[index] as Map<String, dynamic>;

          return TicketCard(
            title: item['title'] ?? '',
            description: item['description'] ?? '',
            date: item['date'] ?? '',
            time: item['time'] ?? '',
            location: item['location'] ?? '',
            category: item['category'] ?? '',
            banner: item['image'],
          );
        },
      ),
    );
  }
}
