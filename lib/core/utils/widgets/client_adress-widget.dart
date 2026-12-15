import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/models/address_model.dart';

class ClientAdressWidget extends StatelessWidget {
  const ClientAdressWidget({super.key, required this.addressModel, this.onTap});
  final AddressModel addressModel;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${addressModel.firstName} ${addressModel.lastName}',
                style: AppStyle.tenorSans18Dark,
              ),
              const Gap(6),
              Text(
                '${addressModel.state}',
                style: AppStyle.tenorSans14GreyLabel,
              ),
              const Gap(6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${addressModel.zipCode} ${addressModel.address}.Street',
                    style: AppStyle.tenorSans14GreyLabel,
                    maxLines: 2,
                  ),
                  const Gap(2),
                  Text(
                    '${addressModel.phone}',
                    style: AppStyle.tenorSans14GreyLabel,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Gap(12),
        GestureDetector(
          onTap: onTap,
          child: Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: AppColors.greyLabelColor,
          ),
        ),
      ],
    );
  }
}
