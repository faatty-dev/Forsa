import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:forsa_plus/core/utils/app_router.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/core/widgets/tapper.dart';
import 'package:forsa_plus/features/auth/presentation/controllers/navigation_controller.dart';
import 'package:get/get.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  static List<List<String>> items = [
    [Assets.iconsHome, Assets.iconsHomeFilled],
    [Assets.iconsSearch, Assets.iconsSearchFiled],
    [Assets.iconsBookmark, Assets.iconsBookmarkFilled],
    [Assets.iconsUser, Assets.iconsUserFilled]
  ];

  @override
  Widget build(BuildContext context) {
    NavigationController controller = Get.find();
    return Container(
      height: 56,
      decoration: _buildDecoration(context),
      child: Obx(
        () {
          return Row(
            children: items.asMap().entries.map(
              (entry) {
                final index = entry.key;
                final item = entry.value;
                return Expanded(
                  child: Tapper(
                    rippleColor:
                        Theme.of(context).colorScheme.primary.withOpacity(.6),
                    onTap: () {
                      if (index == 3 && controller.haveProfile == false) {
                        Get.toNamed(AppRouter.setUpProfileView);
                      } else {
                        controller.currentPageIndex.value = index;
                      }
                    },
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(scale: animation, child: child);
                      },
                      child: SvgPicture.asset(
                        item[
                            controller.currentPageIndex.value == index ? 1 : 0],
                        colorFilter: ColorFilter.mode(
                          controller.currentPageIndex.value == index
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.secondary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ).toList(),
          );
        },
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      boxShadow: [
        BoxShadow(
          offset: const Offset(0, -8),
          blurRadius: 16,
          color: Theme.of(context).colorScheme.shadow.withOpacity(.03),
        )
      ],
    );
  }
}
