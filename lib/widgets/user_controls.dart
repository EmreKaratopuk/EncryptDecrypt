import 'package:encryptdecrypt/providers/crypto_parameters.dart';
import 'package:encryptdecrypt/providers/db.dart';
import 'package:encryptdecrypt/providers/historyRecords.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth.dart';

class UserControls extends StatelessWidget {
  const UserControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30, bottom: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.person_rounded,
                  color: Theme.of(context).colorScheme.surface,
                ),
                const SizedBox(width: 10),
                Text(
                  Auth.getCurrentUser()?.displayName ?? '',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                FutureBuilder(
                  future: FirebaseDB.isUserAdmin(Auth.getCurrentUser()!.uid),
                  builder: (context, AsyncSnapshot<bool> snapshot) {
                    if (snapshot.hasData && snapshot.data!) {
                      return Text(
                        '  |  You are Admin',
                        style: Theme.of(context).textTheme.labelMedium,
                      );
                    }
                    return const SizedBox();
                  },
                )
              ],
            ),
          ),
          // const SizedBox(width: 20),
          InkWell(
            onTap: () async {
              context.read<CryptoParams>().reset();
              await context.read<HistoryRecords>().cancel();
              Auth.signOut();
            },
            child: Container(
              height: 50,
              padding: const EdgeInsets.only(left: 20, right: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Text(
                    'Log out',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.logout_outlined,
                    color: Theme.of(context).colorScheme.surface,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
