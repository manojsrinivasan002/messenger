import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserTile extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  final String? lastMessage;
  final Timestamp? timestamp;
  const UserTile({
    super.key,
    required this.onTap,
    required this.text,
    this.lastMessage,
    this.timestamp,
  });

  String _formatTimestamp(Timestamp? timestamp) {
    if (timestamp == null) return '';

    final date = timestamp.toDate();
    final now = DateTime.now();

    // Using intl for clean formatting
    final DateFormat timeFormat = DateFormat('HH:mm');
    final DateFormat dateFormat = DateFormat('dd/MM');

    if (date.year == now.year && date.month == now.month && date.day == now.day) {
      // Today - show time only
      return timeFormat.format(date);
    } else if (date.year == now.year && date.month == now.month && date.day == now.day - 1) {
      // Yesterday
      return 'Yesterday';
    } else if (date.year == now.year) {
      // This year - show day/month
      return dateFormat.format(date);
    } else {
      // Different year - show day/month/year
      return DateFormat('dd/MM/yy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.surfaceContainer,
          child: Icon(Icons.person, size: 20),
        ),
        title: Text(text),
        subtitle: lastMessage != null
            ? Text(lastMessage!, maxLines: 1, overflow: TextOverflow.ellipsis)
            : null,
        trailing: timestamp != null ? Text(_formatTimestamp(timestamp)) : null,
      ),
    );
  }
}
