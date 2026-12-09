import 'package:flutter/material.dart';

import '../models.dart';

class PubTile extends StatelessWidget {
  const PubTile({
    super.key,
    required this.pub,
    required this.onTap,
  });

  final Pub pub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final status = pub.openNow ? '영업 중' : '영업 종료';
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text(pub.name),
        subtitle: Text('${pub.region} · ${pub.teams.join(', ')}\n$status'),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
