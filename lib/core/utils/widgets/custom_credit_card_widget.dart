// import 'package:flutter/material.dart';
// import 'package:flutter_credit_card/flutter_credit_card.dart';
// import 'package:luxury_fashion_app/core/utils/app_color.dart';
// import 'package:luxury_fashion_app/core/utils/app_style.dart';

// class CustomCreditCardWidget extends StatefulWidget {
//   const CustomCreditCardWidget({
//     super.key,
//     required this.formKey,
//     required this.autovalidateMode,
//   });
//   final GlobalKey<FormState> formKey;
//   final AutovalidateMode autovalidateMode;

//   @override
//   State<CustomCreditCardWidget> createState() => _CustomCreditCardWidgetState();
// }

// class _CustomCreditCardWidgetState extends State<CustomCreditCardWidget> {
//   String cardNumber = '', expiryDate = '', cardHolderName = '', cvvCode = '';
//   bool showBackView = false;
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CreditCardWidget(
//           cardNumber: cardNumber,
//           textStyle: AppStyle.tenorSans16White,
//           expiryDate: expiryDate,
//           cardHolderName: cardHolderName,
//           cvvCode: cvvCode,
//           showBackView: showBackView,
//           isHolderNameVisible: true,
//           cardBgColor: AppColors.blackColor,
//           // backgroundImage: "assets/images/Credit Card to input data.png",

//           frontCardBorder: BoxBorder.all(color: Colors.black),
//           onCreditCardWidgetChange: (CreditCardBrand brand) {},
//         ),
//         CreditCardForm(
//           cardNumber: cardNumber,
//           expiryDate: expiryDate,
//           cardHolderName: cardHolderName,
//           cvvCode: cvvCode,
//           autovalidateMode: widget.autovalidateMode,
//           onCreditCardModelChange: (CreditCardModel model) {
//             setState(() {
//               cardNumber = model.cardNumber;
//               expiryDate = model.expiryDate;
//               cardHolderName = model.cardHolderName;
//               cvvCode = model.cvvCode;
//               showBackView = model.isCvvFocused;
//             });
//           },
//           formKey: widget.formKey,
//         ),
//       ],
//     );
//   }
// }
