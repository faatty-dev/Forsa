import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/jobs_data.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/custom_job_card.dart';

class PopularJobsList extends StatelessWidget {
  const PopularJobsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: kPopularjobs
            .asMap()
            .entries
            .map(
              (e) => Padding(
                padding: EdgeInsets.only(left: e.key == 0 ? 24 : 8),
                child: CustomJobCard(jobModel: e.value),
              ),
            )
            .toList(),
      ),
    );
    // return PageView.builder(
    //   controller: PageController(viewportFraction: .85),
    //   padEnds: false,
    //   scrollDirection: Axis.horizontal,
    //   itemCount: jobs.length,
    //   itemBuilder: (context, index) {
    //     return Padding(
    //       padding: const EdgeInsets.only(right: 8.0),
    //       child: CustomJobCard(jobModel: jobs[index]),
    //     );
    //   },
    // );
  }
}
