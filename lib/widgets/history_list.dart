import 'package:encryptdecrypt/providers/historyRecords.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HistoryList extends StatelessWidget {
  const HistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    bool hasHistory =
        context.watch<HistoryRecords>().getHistoryRecords != null &&
            context.watch<HistoryRecords>().getHistoryRecords!.isNotEmpty;
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('History', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 20),
              !hasHistory
                  ? Text(
                      'No history yet',
                      style: Theme.of(context).textTheme.labelMedium,
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: context
                          .watch<HistoryRecords>()
                          .getHistoryRecords!
                          .length,
                      itemBuilder: (BuildContext context, int index) {
                        Map<String, dynamic> records = context
                            .watch<HistoryRecords>()
                            .getHistoryRecords!
                            .entries
                            .elementAt(index)
                            .value;

                        return ExpansionTile(
                          title: Text(
                            records['message'],
                            overflow: TextOverflow.ellipsis,
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                          collapsedIconColor:
                              Theme.of(context).colorScheme.primary,
                          collapsedTextColor:
                              Theme.of(context).colorScheme.surface,
                          textColor: Theme.of(context).colorScheme.surface,
                          expandedCrossAxisAlignment: CrossAxisAlignment.start,
                          childrenPadding:
                              const EdgeInsets.symmetric(horizontal: 20),
                          shape: Border.all(color: Colors.transparent),
                          expandedAlignment: Alignment.centerLeft,
                          initiallyExpanded: index < 2,
                          children: [
                            detail('Message', records['message'], context),
                            detail('Encryption Key', records['key'], context),
                            detail('Result', records['result'], context),
                            detail('Algorithm', records['algorithm'], context),
                            detail('Mode', records['mode'], context),
                            detail(
                              'Created on',
                              records['createdOn'].toDate().toString(),
                              context,
                            ),
                          ],
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget detail(String detailType, String detail, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Text.rich(
      TextSpan(
        text: '$detailType:',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          decoration: TextDecoration.underline,
        ),
        children: <TextSpan>[
          TextSpan(
            text: '  $detail',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.normal,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    ),
  );
}
