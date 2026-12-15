import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/screens/checkout_screen/logic/provider.dart';
import 'package:luxury_fashion_app/screens/checkout_screen/ui/checkout_screen.dart'
    show CustomCirculeAvatarForIcon;
import 'package:provider/provider.dart';

class CustomAddRmoveProductWidget extends StatelessWidget {
  const CustomAddRmoveProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final myProvider = context.watch<Counter>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCirculeAvatarForIcon(
          icon: Icons.remove,
          onTap: () {
            if (myProvider.quitity > 1) {
              myProvider.decrement();
            }
          },
        ),

        const Gap(14),
        Text(myProvider.quitity.toString(), style: AppStyle.tenorSans14Black),
        const Gap(14),
        CustomCirculeAvatarForIcon(
          icon: Icons.add,
          onTap: () {
            myProvider.increment();
          },
        ),
      ],
    );
  }
}
