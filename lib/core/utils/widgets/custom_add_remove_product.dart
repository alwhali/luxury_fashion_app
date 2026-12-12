import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/screens/product_details/logic/provider.dart';
import 'package:luxury_fashion_app/screens/product_details/ui/product_details.dart'
    show CustomCirculeAvatarForIcon;
import 'package:provider/provider.dart';

class CustomAddRmoveProductWidget extends StatelessWidget {
  const new({super.key});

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
