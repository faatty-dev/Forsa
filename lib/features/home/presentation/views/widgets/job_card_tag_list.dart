import 'package:flutter/material.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/job_card_list_item.dart';

class JobCardTagList extends StatelessWidget {
  const JobCardTagList({
    super.key,
    required this.tagsList,
    required this.alignment,
  });
  final List<String> tagsList;
  final MainAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: alignment,
        children: tagsList
            .map((ele) => Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: JobCardListItem(tag: ele),
                ))
            .toList(),
      ),
    );
    // return ListView.builder(
    //   scrollDirection: Axis.horizontal,
    //   itemCount: tagsList.length,
    //   itemBuilder: (context, index) {
    //     return Padding(
    //       padding: const EdgeInsets.only(right: 8.0),
    //       child: JobCardListItem(tag: tagsList[index]),
    //     );
    //   },
    // );
  }
}
