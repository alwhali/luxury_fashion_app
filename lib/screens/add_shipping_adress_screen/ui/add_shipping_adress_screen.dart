import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_header_of_body.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_input_field.dart';
import 'package:luxury_fashion_app/models/address_model.dart';

class AddShippingAdressScreen extends StatefulWidget {
  const AddShippingAdressScreen({super.key, this._addressModel});
  final AddressModel? _addressModel;

  @override
  State<AddShippingAdressScreen> createState() =>
      _AddShippingAdressScreenState();
}

class _AddShippingAdressScreenState extends State<AddShippingAdressScreen> {
  @override
  void initState() {
    super.initState();

    if (widget._addressModel != null) {
      firstNameCon.text = widget._addressModel?.firstName ?? "";
      lastNameCon.text = widget._addressModel?.lastName ?? "";
      adressCon.text = widget._addressModel?.address ?? "";
      cityCon.text = widget._addressModel?.city ?? "";
      stateCon.text = widget._addressModel?.state ?? "";
      zipCodeCon.text = widget._addressModel?.zipCode ?? "";
      phoneCon.text = widget._addressModel?.phone ?? "";
    }
  }

  TextEditingController firstNameCon = TextEditingController();

  TextEditingController lastNameCon = TextEditingController();

  TextEditingController adressCon = TextEditingController();

  TextEditingController cityCon = TextEditingController();

  TextEditingController stateCon = TextEditingController();

  TextEditingController zipCodeCon = TextEditingController();

  TextEditingController phoneCon = TextEditingController();

  @override
  void dispose() {
    super.dispose();

    firstNameCon.dispose();
    lastNameCon.dispose();
    adressCon.dispose();
    cityCon.dispose();
    stateCon.dispose();
    zipCodeCon.dispose();
    phoneCon.dispose();
  }

  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: const CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(34),
                    CustomHeaderOfBodyWidget(title: 'Add shipping adress'),
                    const Gap(26),
                    AddAdressTextFieldsWidget(
                      formKey: _globalKey,
                      firstNameCon: firstNameCon,
                      lastNameCon: lastNameCon,
                      adressCon: adressCon,
                      cityCon: cityCon,
                      stateCon: stateCon,
                      zipCodeCon: zipCodeCon,
                      phoneCon: phoneCon,
                    ),
                  ],
                ),
              ),
            ),
            CustomButton(
              width: screenSize.width,
              text: 'Add now',
              icon: SvgPicture.asset(
                'assets/svgs/plus_icon.svg',
                width: 20,
                height: 20,
                color: AppColors.whiteColor,
              ),
              onPressed: () {
                if (_globalKey.currentState!.validate()) {
                  final data = {
                    'first_Name': firstNameCon.text,
                    'last_Name': lastNameCon.text,
                    'adress': adressCon.text,
                    'city': cityCon.text,
                    'state': stateCon.text,
                    'zipCode': zipCodeCon.text,
                    'phone': phoneCon.text,
                  };
                  AddressModel addressModel = AddressModel.fromMap(data);
                  Navigator.pop(context, addressModel);
                } else {
                  return;
                }
              },
            ),
            // const Gap(16),
          ],
        ),
      ),
    );
  }
}

class AddAdressTextFieldsWidget extends StatelessWidget {
  const AddAdressTextFieldsWidget({
    super.key,
    required this.firstNameCon,
    required this.lastNameCon,
    required this.adressCon,
    required this.cityCon,
    required this.stateCon,
    required this.zipCodeCon,
    required this.phoneCon,
    required this.formKey,
  });
  final formKey;
  final TextEditingController firstNameCon;
  final TextEditingController lastNameCon;
  final TextEditingController adressCon;
  final TextEditingController cityCon;
  final TextEditingController stateCon;
  final TextEditingController zipCodeCon;
  final TextEditingController phoneCon;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: .onUserInteraction,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomInputField(
                  hint: 'First name',
                  controller: firstNameCon,
                ),
              ),
              const Gap(24),
              Expanded(
                child: CustomInputField(
                  hint: 'Last name',
                  controller: lastNameCon,
                ),
              ),
            ],
          ),
          const Gap(20),
          CustomInputField(hint: 'Adress', controller: adressCon),
          const Gap(20),
          CustomInputField(hint: 'City', controller: cityCon),
          const Gap(20),
          Row(
            children: [
              Expanded(
                child: CustomInputField(hint: 'State', controller: stateCon),
              ),
              const Gap(24),
              Expanded(
                child: CustomInputField(
                  hint: 'ZIP code',
                  controller: zipCodeCon,
                ),
              ),
            ],
          ),
          const Gap(20),
          CustomInputField(hint: 'Phone number', controller: phoneCon),
          const Gap(20),
        ],
      ),
    );
  }
}
