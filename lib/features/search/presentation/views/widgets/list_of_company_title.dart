import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/search/presentation/views/widgets/choose_company_bottom_sheet.dart';
import 'package:gap/gap.dart';

class ListOfCompanyTitle extends StatelessWidget {
  const ListOfCompanyTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Tapper(
      onTap: () {
        Navigator.of(context).pop();
        showModalBottomSheet(
          backgroundColor: Theme.of(context).colorScheme.onSurface,
          isScrollControlled: true,
          context: context,
          builder: (context) {
            return SizedBox(
              height: MediaQuery.sizeOf(context).height * .6,
              child: const ChooseCompanyBottomSheet(),
            );
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 21.0),
        child: Row(
          children: [
            SvgPicture.asset(Assets.iconsListOfCompaniesInd),
            const Gap(18),
            Text(
              "List of Company",
              style: AppStyles.style14Medium(context),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 16,
            )
          ],
        ),
      ),
    );
  }
}
