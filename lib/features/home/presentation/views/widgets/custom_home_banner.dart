import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_styles.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/home/presentation/views/widgets/banner_button.dart';
import 'package:gap/gap.dart';

class CustomHomeBanner extends StatelessWidget {
  const CustomHomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).colorScheme.onSurface,
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomLeft,
            child: SvgPicture.asset(
              Assets.imagesBannerBackground1,
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: SvgPicture.asset(
              Assets.imagesBannerBackground2,
              fit: BoxFit.cover,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildImage(),
              const Gap(4),
              _buildContent(context),
              const Gap(8),
            ],
          )
        ],
      ),
    );
  }

  Expanded _buildContent(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "Explore our 100 Jobs to find your dream job remotelyDiscover Here !",
              style: AppStyles.style13SemiBoldItalic(context),
            ),
            const Spacer(),
            BannerButton(ontap: () {}, text: "See Jobs")
          ],
        ),
      ),
    );
  }

  Expanded _buildImage() {
    return Expanded(
      flex: 2,
      child: Image.asset(
        Assets.imagesBanner,
        fit: BoxFit.cover,
      ),
    );
  }
}
