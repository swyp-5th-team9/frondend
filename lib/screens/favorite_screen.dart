import 'package:flutter/material.dart';

import '../fake_data.dart';
import '../models.dart';
import '../routes.dart';
import '../session.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/pub_tile.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '찜한 펍',
      body: ListenableBuilder(
        listenable: AppSession.instance,
        builder: (context, _) {
          final pubs = <Pub>[];
          for (final id in AppSession.instance.favoriteIds) {
            final pub = findPub(id);
            if (pub != null) pubs.add(pub);
          }
          if (pubs.isEmpty) {
            return const Center(child: Text('찜한 펍이 없어요'));
          }
          return ListView(
            children: [
              for (final pub in pubs)
                PubTile(
                  pub: pub,
                  onTap: () {
                    Navigator.pushNamed(context, Routes.pub, arguments: pub.id);
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
