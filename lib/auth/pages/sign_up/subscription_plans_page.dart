// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:java_go/config/async_widget.dart';
// import 'package:java_go/config/common/button.dart';
// import 'package:java_go/config/common/extensions.dart';
// import 'package:java_go/config/widgets/app_text_field.dart';
// import 'package:java_go/config/widgets/page_loading_widget.dart';
// import 'package:java_go/home/notifier/cafe_info_notifier/cafe_info_notifier.dart';
// import 'package:java_go/home/notifier/subscription_notifier/subscription_notifier.dart';

// import '../../../subscription/core/purchase_constant.dart';
// import '../../../subscription/domain/purchase_entity.dart';
// import '../../../subscription/presentation/purchase_provider.dart';

// class SubscriptionPlansPage extends ConsumerStatefulWidget {
//   const SubscriptionPlansPage(
//       {super.key,
//       this.isFromExpiredPage = false,
//       this.oldPromoCode = null,
//       this.canOfferApply = false,
//       required this.showScaffold});
//   final bool isFromExpiredPage;
//   final String? oldPromoCode;
//   final bool canOfferApply;
//   final bool showScaffold;
//   @override
//   ConsumerState createState() => _SubscriptionPlansPageState();
// }

// class _SubscriptionPlansPageState extends ConsumerState<SubscriptionPlansPage> {
//   final promoCodeController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     final subscriptionState = ref.watch(cafeInfoNotifierProvider);
//     final productsState = ref.watch(purchaseNotifierProvider);
//     ref.listen<PurchaseStatus?>(
//       purchaseStatusProvider,
//       (previous, current) {
//         if (current != null && current.shouldShowNotification) {
//           _handlePurchaseStatusChange(current);
//         }
//       },
//     );

//     final content = SingleChildScrollView(
//       padding: widget.isFromExpiredPage ? const EdgeInsets.all(0) : const EdgeInsets.all(20),
//       child: Stack(
//         children: [
//           Column(
//             children: [
//               if (widget.isFromExpiredPage) ...[
//                 AppBar(
//                   backgroundColor: Color(0xffF5F3F0),
//                   title: Text("Choose your subscription plan"),
//                 ),
//                 30.verticalSpace
//               ],
//               AsyncWidget(
//                   onRetry: () => ref.invalidate(purchaseNotifierProvider),
//                   value: productsState.products,
//                   data: (products) {
//                     return Column(
//                       children: [
//                         if (widget.oldPromoCode != null)
//                           AsyncWidget(
//                               value: ref.watch(
//                                   getPromoCodeDetailsProvider(promoCode: widget.oldPromoCode!)),
//                               data: (promoCodeData) {
//                                 return Wrap(
//                                   spacing: 20,
//                                   runSpacing: 20,
//                                   alignment: WrapAlignment.center,
//                                   children: [
//                                     // Early Adopters Box
//                                     Opacity(
//                                       opacity: 0.5,
//                                       child: AbsorbPointer(
//                                         absorbing: true,
//                                         child: Container(
//                                           padding: const EdgeInsets.all(16),
//                                           width: 300,
//                                           height: 570.h,
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(16),
//                                             color: Colors.white,
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.grey.shade300,
//                                                 blurRadius: 12,
//                                                 offset: Offset(0, 6),
//                                               )
//                                             ],
//                                           ),
//                                           child: Column(
//                                             children: [
//                                               Text("Early Adopters",
//                                                   style: TextStyle(
//                                                       fontWeight: FontWeight.bold, fontSize: 18)),
//                                               SizedBox(height: 70),
//                                               Text(
//                                                 "If you've received an early access code, enter it below to unlock your exclusive discount.",
//                                                 textAlign: TextAlign.center,
//                                                 style: TextStyle(
//                                                     fontSize: 13, fontWeight: FontWeight.w600),
//                                               ),
//                                               10.verticalSpace,
//                                               Text(
//                                                 "Includes one year free followed by a discounted renewal rate.",
//                                                 textAlign: TextAlign.center,
//                                                 style: TextStyle(
//                                                     fontSize: 13, fontWeight: FontWeight.w600),
//                                               ),
//                                               10.verticalSpace,
//                                               Align(
//                                                 alignment: Alignment.centerLeft,
//                                                 child: Text(
//                                                   "Early adopters also receive:",
//                                                   textAlign: TextAlign.start,
//                                                   style: TextStyle(fontSize: 13),
//                                                 ),
//                                               ),
//                                               10.verticalSpace,
//                                               Align(
//                                                 alignment: Alignment.centerLeft,
//                                                 child: Text(
//                                                   "• Priority onboarding and support",
//                                                   textAlign: TextAlign.start,
//                                                   style: TextStyle(fontSize: 13),
//                                                 ),
//                                               ),
//                                               10.verticalSpace,
//                                               Align(
//                                                 alignment: Alignment.centerLeft,
//                                                 child: Text(
//                                                   "• Free marketing to local offices and social media features",
//                                                   textAlign: TextAlign.start,
//                                                   style: TextStyle(fontSize: 13),
//                                                 ),
//                                               ),
//                                               10.verticalSpace,
//                                               Align(
//                                                 alignment: Alignment.centerLeft,
//                                                 child: Text(
//                                                   "• Participation in the Tree Plant Plan (a tree planted for your cafe after 3 months)",
//                                                   textAlign: TextAlign.start,
//                                                   style: TextStyle(fontSize: 13),
//                                                 ),
//                                               ),
//                                               10.verticalSpace,
//                                               SizedBox(height: 30),
//                                               AppTextField(
//                                                   controller: promoCodeController,
//                                                   height: 50,
//                                                   hint: 'Enter code'),
//                                               SizedBox(height: 70),
//                                               SizedBox(
//                                                 width: 150,
//                                                 child: PrimaryButton(
//                                                   borderRadius: 40,
//                                                   title: 'Apply Code',
//                                                   onClick: () {
//                                                     if (promoCodeController.text.isEmpty) {
//                                                       context.showSnackBar(
//                                                           "Please enter a promo code");
//                                                     }
//                                                     final code = promoCodeController.text.trim();
//                                                     ref
//                                                         .read(cafeInfoNotifierProvider.notifier)
//                                                         .applyPromoCode(code);
//                                                   },
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),

//                                     // Annual Plan
//                                     _PlansCard(
//                                       discountPercentage:
//                                           widget.canOfferApply ? promoCodeData.discount : "0",
//                                       plan: planList[0],
//                                     ),

//                                     // Monthly Plan
//                                     _PlansCard(
//                                       discountPercentage:
//                                           widget.canOfferApply ? promoCodeData.discount : "0",
//                                       plan: planList[1],
//                                     ),
//                                   ],
//                                 );
//                               })
//                         else
//                           Wrap(
//                             spacing: 20,
//                             runSpacing: 20,
//                             alignment: WrapAlignment.center,
//                             children: [
//                               // Early Adopters Box
//                               Container(
//                                 padding: const EdgeInsets.all(16),
//                                 width: 300,
//                                 height: 570.h,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(16),
//                                   color: Colors.white,
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.grey.shade300,
//                                       blurRadius: 12,
//                                       offset: Offset(0, 6),
//                                     )
//                                   ],
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     Text("Early Adopters",
//                                         style:
//                                             TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//                                     SizedBox(height: 70),
//                                     Text(
//                                       "If you've received an early access code, enter it below to unlock your exclusive discount.",
//                                       textAlign: TextAlign.center,
//                                       style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//                                     ),
//                                     10.verticalSpace,
//                                     Text(
//                                       "Includes one year free followed by a discounted renewal rate.",
//                                       textAlign: TextAlign.center,
//                                       style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//                                     ),
//                                     10.verticalSpace,
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//                                       child: Text(
//                                         "Early adopters also receive:",
//                                         textAlign: TextAlign.start,
//                                         style: TextStyle(fontSize: 13),
//                                       ),
//                                     ),
//                                     10.verticalSpace,
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//                                       child: Text(
//                                         "• Priority onboarding and support",
//                                         textAlign: TextAlign.start,
//                                         style: TextStyle(fontSize: 13),
//                                       ),
//                                     ),
//                                     10.verticalSpace,
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//                                       child: Text(
//                                         "• Free marketing to local offices and social media features",
//                                         textAlign: TextAlign.start,
//                                         style: TextStyle(fontSize: 13),
//                                       ),
//                                     ),
//                                     10.verticalSpace,
//                                     Align(
//                                       alignment: Alignment.centerLeft,
//                                       child: Text(
//                                         "• Participation in the Tree Plant Plan (a tree planted for your cafe after 3 months)",
//                                         textAlign: TextAlign.start,
//                                         style: TextStyle(fontSize: 13),
//                                       ),
//                                     ),
//                                     10.verticalSpace,
//                                     SizedBox(height: 30),
//                                     AppTextField(
//                                         controller: promoCodeController,
//                                         height: 50,
//                                         hint: 'Enter code'),
//                                     Spacer(),
//                                     SizedBox(
//                                       width: 150,
//                                       child: PrimaryButton(
//                                         borderRadius: 40,
//                                         title: 'Apply Code',
//                                         onClick: () {
//                                           if (promoCodeController.text.isEmpty) {
//                                             context.showSnackBar("Please enter a promo code");
//                                           }
//                                           final code = promoCodeController.text.trim();
//                                           ref
//                                               .read(cafeInfoNotifierProvider.notifier)
//                                               .applyPromoCode(code);
//                                         },
//                                       ),
//                                     ),
//                                     28.verticalSpace,
//                                   ],
//                                 ),
//                               ),

//                               // Annual Plan
//                               _PlansCard(
//                                 discountPercentage: "0",
//                                 plan: planList[0],
//                               ),

//                               // Monthly Plan
//                               _PlansCard(
//                                 discountPercentage: "0",
//                                 plan: planList[1],
//                               ),
//                             ],
//                           ),
//                       ],
//                     );
//                   }),
//             ],
//           ),
//           if (widget.isFromExpiredPage)
//             if (subscriptionState.isLoading) PageLoadingWidget()
//         ],
//       ),
//     );

//     if (widget.showScaffold) {
//       return Scaffold(
//         backgroundColor: const Color(0xffF5F3F0),
//         body: content,
//       );
//     } else {
//       return Material(
//         color: Color(0xffF5F3F0),
//         child: content,
//       );
//     }
//   }

//   void _handlePurchaseStatusChange(PurchaseStatus status) {
//     final context = this.context;
//     final planType = status.productId == "monthly_subscription_plan" ? "Monthly" : 'Yearly';
//     switch (status.state) {
//       case PurchaseState.purchased:
//         ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(true, planType, "");

//         // Show success snackbar
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 const Icon(Icons.check_circle, color: Colors.white),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Text(status.message ?? 'Purchase successful!'),
//                 ),
//               ],
//             ),
//             backgroundColor: Colors.green,
//             duration: const Duration(seconds: 2),
//             behavior: SnackBarBehavior.floating,
//           ),
//         );

//         // Navigate back after successful purchase
//         Future.delayed(const Duration(milliseconds: 800), () {
//           if (mounted) {
//             Navigator.of(context).pop(true);
//           }
//         });
//         break;

//       case PurchaseState.restored:
//         ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(true, planType, "");
//         // Show restore success snackbar
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 const Icon(Icons.restore, color: Colors.white),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Text(status.message ?? 'Purchases restored!'),
//                 ),
//               ],
//             ),
//             backgroundColor: Colors.blue,
//             duration: const Duration(seconds: 2),
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//         break;

//       case PurchaseState.failed:
//         // Show error snackbar
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 const Icon(Icons.error_outline, color: Colors.white),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Text(status.message ?? 'Purchase failed'),
//                 ),
//               ],
//             ),
//             backgroundColor: Colors.red,
//             duration: const Duration(seconds: 3),
//             behavior: SnackBarBehavior.floating,
//             action: status.productId != null
//                 ? SnackBarAction(
//                     label: 'Retry',
//                     textColor: Colors.white,
//                     onPressed: () {
//                       ref
//                           .read(purchaseNotifierProvider.notifier)
//                           .purchaseSubscription(status.productId!);
//                     },
//                   )
//                 : null,
//           ),
//         );
//         break;

//       case PurchaseState.canceled:
//         // Show canceled snackbar
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 const Icon(Icons.cancel_outlined, color: Colors.white),
//                 const SizedBox(width: 12),
//                 const Expanded(
//                   child: Text('Purchase canceled'),
//                 ),
//               ],
//             ),
//             backgroundColor: Colors.orange,
//             duration: const Duration(seconds: 2),
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//         break;

//       case PurchaseState.pending:
//         // Optionally show pending state in snackbar
//         break;
//     }

//     // Reset purchase status after handling
//     ref.read(purchaseNotifierProvider.notifier).resetPurchaseStatus();
//   }

//   String promoCode = '';
//   bool isPromoApplied = false;

//   List<PlanModel> planList = [
//     PlanModel(
//       title: "Annual Plan",
//       description:
//           // "Save with our discounted annual subscription and enjoy full access to Java Go’s cafe tools.\n Ideal for cafés aiming to increase footfall and strengthen customer loyalty.",
//           "Save with our discounted annual subscription and get full access to Java Go’s cafe tools.\n Perfect for cafes aiming to boost footfall and customer loyalty.",
//       // planPrice: 274.99,
//       planPrice: 23,
//       priceText: "£23/Month Billed Annually",
//       subText: "£279/Year",
//       // subText: "£22.9/Month",
//       // bullet1: "• Appear on the Java Go app café map and search filters",
//       bullet1: "• Appear on the Java Go app cafe list and map",
//       // bullet2: "• Offer click and collect and digital loyalty cards",
//       bullet2: "• Offer click and collect and digital loyalty cards",
//       // bullet3: "• Accept single and group coffee run orders",
//       bullet3: "• Accept single and group coffee run orders",
//       bullet4:
//           // "• Receive detailed insights and analytics on customer behaviour",
//           "• Benefit from the Tree Plant Plan for long-term members",
//       // bullet5:
//       //     "• Get featured in local marketing campaigns and app highlights",
//       // bullet6: "• Benefit from the Tree Plant Plan for long-term members"),
//     ),
//     PlanModel(
//       title: "Monthly Plan",
//       description:
//           "Start with flexibility and pay monthly with the option to cancel anytime. \n Perfect for cafés looking to test and grow their digital presence.",
//       planPrice: 28.0,
//       priceText: "£28/month",
//       bullet1: "• Appear on the Java Go app café list and map",
//       bullet2: "• Enable click and collect and digital loyalty card features",
//       bullet3: "• Accept group and single coffee run orders",
//       bullet4: "• Access standard analytics dashboard and support",
//     ),
//   ];
// }

// class _PlansCard extends ConsumerStatefulWidget {
//   const _PlansCard({required this.plan, this.discountPercentage});
//   final PlanModel plan;
//   final String? discountPercentage;
//   @override
//   ConsumerState<_PlansCard> createState() => _PlansCardState();
// }

// class _PlansCardState extends ConsumerState<_PlansCard> {
//   @override
//   Widget build(BuildContext context) {
//     final plan = widget.plan;
//     final discount = double.tryParse(widget.discountPercentage?.toString() ?? '0') ?? 0;
//     final finalAmount = plan.discountedPrice(discount);
//     return Container(
//       padding: const EdgeInsets.all(16),
//       width: 300,
//       height: 570.h,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 12,
//             offset: Offset(0, 6),
//           )
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(plan.title,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               )),
//           SizedBox(height: 70),
//           Text(plan.description,
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
//           20.verticalSpace,
//           Text(plan.bullet1!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           10.verticalSpace,
//           Text(plan.bullet2!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           10.verticalSpace,
//           Text(plan.bullet3!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           10.verticalSpace,
//           Text(plan.bullet4!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           if (plan.title != "Monthly Plan") ...[
//             10.verticalSpace,
//             Text(plan.bullet5 ?? '', textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           ],
//           if (plan.title != "Monthly Plan") ...[
//             10.verticalSpace,
//             Text(plan.bullet6 ?? '', textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
//           ],
//           20.verticalSpace,
//           Spacer(),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text("£${plan.planPrice}",
//                   style: TextStyle(
//                       decoration: widget.discountPercentage != "0"
//                           ? TextDecoration.lineThrough
//                           : TextDecoration.none,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold)),
//               if (widget.discountPercentage != "0") 10.horizontalSpace,
//               if (widget.discountPercentage != "0")
//                 Text('£${finalAmount.toStringAsFixed(2)}',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//               if (plan.title == "Monthly Plan")
//                 Text("/month", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
//               else
//                 Text("/month", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
//             ],
//           ),
//           // if (plan.subText != null)
//           //   Text(plan.subText!,
//           //       style: TextStyle(fontSize: 12, color: Color(0xff461C10))),
//           // if (plan.subText == null)
//           20.verticalSpace,
//           SizedBox(
//             width: 150,
//             child: PrimaryButton(
//               borderRadius: 40,
//               title: 'Select',
//               onClick: () {
//                 final ids = PurchaseConstants.subscriptionIds[plan.title == "Monthly Plan" ? 0 : 1];
//                 ref.read(purchaseNotifierProvider.notifier).purchaseSubscription(ids);
//                 // ref
//                 //     .read(cafeInfoNotifierProvider.notifier)
//                 //     .purchaseSubscription(
//                 //         amount: finalAmount,
//                 //         planType: plan.title == "Monthly Plan"
//                 //             ? "Monthly"
//                 //             : "Yearly");
//               },
//             ),
//           ),
//           28.verticalSpace,
//         ],
//       ),
//     );
//   }
// }

// class PlanModel {
//   final String title;
//   final String description;
//   final double planPrice;
//   final String priceText;
//   final String? subText;
//   final String? bullet1;
//   final String? bullet2;
//   final String? bullet3;
//   final String? bullet4;
//   final String? bullet5;
//   final String? bullet6;

//   PlanModel(
//       {required this.title,
//       required this.description,
//       required this.planPrice,
//       this.subText,
//       required this.priceText,
//       this.bullet1,
//       this.bullet2,
//       this.bullet3,
//       this.bullet4,
//       this.bullet5,
//       this.bullet6});

//   double discountedPrice(double discountPercentage) {
//     if (discountPercentage <= 0) return planPrice;
//     return planPrice * (1 - discountPercentage / 100);
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:java_go/auth/pages/steps/stepper_widget.dart';
import 'package:java_go/config/async_widget.dart';
import 'package:java_go/config/common/button.dart';
import 'package:java_go/config/common/extensions.dart';
import 'package:java_go/config/widgets/app_text_field.dart';
import 'package:java_go/config/widgets/page_loading_widget.dart';
import 'package:java_go/home/notifier/cafe_info_notifier/cafe_info_notifier.dart';
import 'package:java_go/home/notifier/subscription_notifier/subscription_notifier.dart';
import 'package:java_go/home/state/cafe_info_state/cafe_info_state.dart';

import '../../../subscription/core/purchase_constant.dart';
import '../../../subscription/domain/purchase_entity.dart';
import '../../../subscription/presentation/purchase_provider.dart';

class SubscriptionPlansPage extends ConsumerStatefulWidget {
  const SubscriptionPlansPage(
      {super.key,
      this.isFromExpiredPage = false,
      this.oldPromoCode = null,
      this.canOfferApply = false,
      required this.showScaffold});
  final bool isFromExpiredPage;
  final String? oldPromoCode;
  final bool canOfferApply;
  final bool showScaffold;
  @override
  ConsumerState createState() => _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends ConsumerState<SubscriptionPlansPage> {
  final promoCodeController = TextEditingController();
  bool _showNextButton = false;
  @override
  void initState() {
    super.initState();

    // Listen for promo code application success
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.listenManual(cafeInfoNotifierProvider, (previous, next) async {
        switch (next) {
          case AsyncData<CafeInfoState?> data when data.value != null:
            final cafeState = data.value;

            // Check if promo code was successfully applied
            if (cafeState?.cafeEvent == CafeEvent.applyPromoCode) {
              // Show success message
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.white),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text('Promo code applied successfully!'),
                        ),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );

                // Show Next Button
                // setState(() {
                //   _showNextButton = true;
                // });
                // Future.delayed(const Duration(milliseconds: 800), () {
                //   if (mounted) {
                //     Navigator.of(context).pop(true);
                //   }
                // });
              }
            }
            break;

          case AsyncError error:
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.white),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(error.error.toString()),
                      ),
                    ],
                  ),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
            break;
        }
      });
    });
  }

  String _getDefaultExpirationDate(String planType) {
    final now = DateTime.now();
    if (planType.toLowerCase() == 'monthly') {
      return now.add(Duration(days: 30)).toIso8601String();
    } else {
      return now.add(Duration(days: 365)).toIso8601String();
    }
  }

  @override
  Widget build(BuildContext context) {
    final subscriptionState = ref.watch(cafeInfoNotifierProvider);
    final productsState = ref.watch(purchaseNotifierProvider);
    ref.listen<PurchaseStatus?>(
      purchaseStatusProvider,
      (previous, current) {
        if (current != null && current.shouldShowNotification) {
          _handlePurchaseStatusChange(current);
        }
      },
    );

    final content = SingleChildScrollView(
      padding: widget.isFromExpiredPage ? const EdgeInsets.all(0) : const EdgeInsets.all(20),
      child: Stack(
        children: [
          Column(
            children: [
              if (widget.isFromExpiredPage) ...[
                AppBar(
                  backgroundColor: Color(0xffF5F3F0),
                  title: Text("Choose your subscription plan"),
                ),
                30.verticalSpace
              ],
              //             AsyncWidget(
              //               onRetry: () => ref.invalidate(purchaseNotifierProvider),
              //               value: productsState.products,
              //               data: (products) {
              //                 return Column(
              //                   children: [
              //                     //                     if (widget.oldPromoCode != null)
              //                     //                       AsyncWidget(
              //                     //                           value: ref.watch(
              //                     //                               getPromoCodeDetailsProvider(promoCode: widget.oldPromoCode!)),
              //                     //                           data: (promoCodeData) {
              //                     //                             return Wrap(
              //                     //                               spacing: 20,
              //                     //                               runSpacing: 20,
              //                     //                               alignment: WrapAlignment.center,
              //                     //                               children: [
              //                     //                                 // Early Adopters Box
              //                     //                                 Opacity(
              //                     //                                   opacity: 0.5,
              //                     //                                   child: AbsorbPointer(
              //                     //                                     absorbing: true,
              //                     //                                     child: Container(
              //                     //                                       padding: const EdgeInsets.all(16),
              //                     //                                       width: 300,
              //                     //                                       height: 650.h,
              //                     //                                       decoration: BoxDecoration(
              //                     //                                         borderRadius: BorderRadius.circular(16),
              //                     //                                         color: Colors.white,
              //                     //                                         boxShadow: [
              //                     //                                           BoxShadow(
              //                     //                                             color: Colors.grey.shade300,
              //                     //                                             blurRadius: 12,
              //                     //                                             offset: Offset(0, 6),
              //                     //                                           )
              //                     //                                         ],
              //                     //                                       ),
              //                     //                                       child: Column(
              //                     //                                         children: [
              //                     //                                           Text("Early Adopters",
              //                     //                                               style: TextStyle(
              //                     //                                                   fontWeight: FontWeight.bold, fontSize: 18)),
              //                     //                                           SizedBox(height: 70),
              //                     //                                           Text(
              //                     //                                             "If you've received an early access code, enter it below to unlock your exclusive discount.",
              //                     //                                             textAlign: TextAlign.center,
              //                     //                                             style: TextStyle(
              //                     //                                                 fontSize: 13, fontWeight: FontWeight.w600),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           Text(
              //                     //                                             "Includes one year free followed by a discounted renewal rate.",
              //                     //                                             textAlign: TextAlign.center,
              //                     //                                             style: TextStyle(
              //                     //                                                 fontSize: 13, fontWeight: FontWeight.w600),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           Align(
              //                     //                                             alignment: Alignment.centerLeft,
              //                     //                                             child: Text(
              //                     //                                               "Early adopters also receive:",
              //                     //                                               textAlign: TextAlign.start,
              //                     //                                               style: TextStyle(fontSize: 13),
              //                     //                                             ),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           Align(
              //                     //                                             alignment: Alignment.centerLeft,
              //                     //                                             child: Text(
              //                     //                                               "• Priority onboarding and support",
              //                     //                                               textAlign: TextAlign.start,
              //                     //                                               style: TextStyle(fontSize: 13),
              //                     //                                             ),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           Align(
              //                     //                                             alignment: Alignment.centerLeft,
              //                     //                                             child: Text(
              //                     //                                               "• Free marketing to local offices and social media features",
              //                     //                                               textAlign: TextAlign.start,
              //                     //                                               style: TextStyle(fontSize: 13),
              //                     //                                             ),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           Align(
              //                     //                                             alignment: Alignment.centerLeft,
              //                     //                                             child: Text(
              //                     //                                               "• Participation in the Tree Plant Plan (a tree planted for your cafe after 3 months)",
              //                     //                                               textAlign: TextAlign.start,
              //                     //                                               style: TextStyle(fontSize: 13),
              //                     //                                             ),
              //                     //                                           ),
              //                     //                                           10.verticalSpace,
              //                     //                                           SizedBox(height: 30),
              //                     //                                           AppTextField(
              //                     //                                               controller: promoCodeController,
              //                     //                                               height: 50,
              //                     //                                               hint: 'Enter code'),
              //                     //                                           SizedBox(height: 70),
              //                     //                                           SizedBox(
              //                     //                                             width: 150,
              //                     //                                             child: PrimaryButton(
              //                     //                                               borderRadius: 40,
              //                     //                                               title: 'Apply Code',
              //                     //                                               onClick: () {
              //                     //                                                 if (promoCodeController.text.isEmpty) {
              //                     //                                                   context.showSnackBar(
              //                     //                                                       "Please enter a promo code");
              //                     //                                                 }
              //                     //                                                 final code = promoCodeController.text.trim();
              //                     //                                                 ref
              //                     //                                                     .read(cafeInfoNotifierProvider.notifier)
              //                     //                                                     .applyPromoCode(code);
              //                     //                                               },
              //                     //                                             ),
              //                     //                                           )
              //                     //                                         ],
              //                     //                                       ),
              //                     //                                     ),
              //                     //                                   ),
              //                     //                                 ),

              //                     //                                 // Annual Plan
              //                     //                                 _PlansCard(
              //                     //                                   discountPercentage:
              //                     //                                       widget.canOfferApply ? promoCodeData.discount : "0",
              //                     //                                   plan: planList[0],
              //                     //                                 ),

              //                     //                                 // Monthly Plan
              //                     //                                 _PlansCard(
              //                     //                                   discountPercentage:
              //                     //                                       widget.canOfferApply ? promoCodeData.discount : "0",
              //                     //                                   plan: planList[1],
              //                     //                                 ),
              //                     //                               ],
              //                     //                             );
              //                     //                           })
              //                     //                     else
              //                     //                       Wrap(
              //                     //                         spacing: 20,
              //                     //                         runSpacing: 20,
              //                     //                         alignment: WrapAlignment.center,
              //                     //                         children: [
              //                     //                           // Early Adopters Box
              //                     //                           Container(
              //                     //                             padding: const EdgeInsets.all(16),
              //                     //                             width: 300,
              //                     //                             height: 640.h,
              //                     //                             decoration: BoxDecoration(
              //                     //                               borderRadius: BorderRadius.circular(16),
              //                     //                               color: Colors.white,
              //                     //                               boxShadow: [
              //                     //                                 BoxShadow(
              //                     //                                   color: Colors.grey.shade300,
              //                     //                                   blurRadius: 12,
              //                     //                                   offset: Offset(0, 6),
              //                     //                                 )
              //                     //                               ],
              //                     //                             ),
              //                     //                             child: Column(
              //                     //                               children: [
              //                     //                                 Text("Early Adopters",
              //                     //                                     style:
              //                     //                                         TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              //                     //                                 SizedBox(height: 70),
              //                     //                                 Text(
              //                     //                                   "If you've received an early access code, enter it below to unlock your exclusive discount.",
              //                     //                                   textAlign: TextAlign.center,
              //                     //                                   style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 Text(
              //                     //                                   "Includes one year free followed by a discounted renewal rate.",
              //                     //                                   textAlign: TextAlign.center,
              //                     //                                   style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 Align(
              //                     //                                   alignment: Alignment.centerLeft,
              //                     //                                   child: Text(
              //                     //                                     "Early adopters also receive:",
              //                     //                                     textAlign: TextAlign.start,
              //                     //                                     style: TextStyle(fontSize: 13),
              //                     //                                   ),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 Align(
              //                     //                                   alignment: Alignment.centerLeft,
              //                     //                                   child: Text(
              //                     //                                     "• Priority onboarding and support",
              //                     //                                     textAlign: TextAlign.start,
              //                     //                                     style: TextStyle(fontSize: 13),
              //                     //                                   ),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 Align(
              //                     //                                   alignment: Alignment.centerLeft,
              //                     //                                   child: Text(
              //                     //                                     "• Free marketing to local offices and social media features",
              //                     //                                     textAlign: TextAlign.start,
              //                     //                                     style: TextStyle(fontSize: 13),
              //                     //                                   ),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 Align(
              //                     //                                   alignment: Alignment.centerLeft,
              //                     //                                   child: Text(
              //                     //                                     "• Participation in the Tree Plant Plan (a tree planted for your cafe after 3 months)",
              //                     //                                     textAlign: TextAlign.start,
              //                     //                                     style: TextStyle(fontSize: 13),
              //                     //                                   ),
              //                     //                                 ),
              //                     //                                 10.verticalSpace,
              //                     //                                 SizedBox(height: 30),
              //                     //                                 AppTextField(
              //                     //                                     controller: promoCodeController,
              //                     //                                     height: 50,
              //                     //                                     hint: 'Enter code'),
              //                     //                                 Spacer(),
              //                     //                                 SizedBox(
              //                     //                                   width: 150,
              //                     //                                   child: PrimaryButton(
              //                     //                                     borderRadius: 40,
              //                     //                                     title: 'Apply Code',
              //                     //                                     onClick: () {
              //                     //                                       if (promoCodeController.text.isEmpty) {
              //                     //                                         context.showSnackBar("Please enter a promo code");
              //                     //                                       }
              //                     //                                       final code = promoCodeController.text.trim();
              //                     //                                       ref
              //                     //                                           .read(cafeInfoNotifierProvider.notifier)
              //                     //                                           .applyPromoCode(code);
              //                     //                                     },
              //                     //                                   ),
              //                     //                                 ),
              //                     //                                 28.verticalSpace,
              //                     //                               ],
              //                     //                             ),
              //                     //                           ),

              //                     //                           // Annual Plan
              //                     //                           _PlansCard(
              //                     //                             discountPercentage: "0",
              //                     //                             plan: planList[0],
              //                     //                           ),

              //                     //                           // Monthly Plan
              //                     //                           _PlansCard(
              //                     //                             discountPercentage: "0",
              //                     //                             plan: planList[1],
              //                     //                           ),
              //                     //                         ],
              //                     //                       ),
              //                     //                   ],
              //                     //                 );
              //                     //               }),
              //                     //         ],
              //                     //       ),
              //                     //       if (widget.isFromExpiredPage)
              //                     //         if (subscriptionState.isLoading) PageLoadingWidget()
              //                     //     ],
              //                     //   ),
              //                     // );

              //                     _EarlyAdoptersCard(
              //                       onRedeemCode: () async {
              //                         // Present Apple's native offer code redemption sheet
              //                         await ref
              //                             .read(purchaseNotifierProvider.notifier)
              //                             .presentOfferCodeRedemption();
              //                       },
              //                     ),

              //                     // Annual Plan
              //                     _PlansCard(
              //                       plan: planList[0],
              //                     ),

              //                     // Monthly Plan
              //                     _PlansCard(
              //                       plan: planList[1],
              //                     ),
              //                   ],
              //                 );
              //               },
              //             ),
              //           ],
              //         ),
              //         if (widget.isFromExpiredPage)
              //           if (subscriptionState.isLoading) PageLoadingWidget()
              //       ],
              //     ),
              //   );

              //   if (widget.showScaffold) {
              //     return Scaffold(
              //       backgroundColor: const Color(0xffF5F3F0),
              //       body: content,
              //     );
              //   } else {
              //     return Material(
              //       color: Color(0xffF5F3F0),
              //       child: content,
              //     );
              //   }
              // }

              AsyncWidget(
                onRetry: () => ref.invalidate(purchaseNotifierProvider),
                value: productsState.products,
                data: (products) {
                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _EarlyAdoptersCard(
                        onRedeemCode: () async {
                          // Present Apple's native offer code redemption sheet
                          // await ref
                          //     .read(purchaseNotifierProvider.notifier)
                          //     .presentOfferCodeRedemption();
                          try {
                            // Show loading indicator
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => Center(
                                child: CircularProgressIndicator(
                                  color: Colors.lightBlue,
                                ),
                              ),
                            );

                            await ref
                                .read(purchaseNotifierProvider.notifier)
                                .presentOfferCodeRedemption();

                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                          } catch (e) {
                            if (context.mounted) {
                              Navigator.of(context).pop();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      Icon(Icons.error_outline, color: Colors.white),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          e.toString().replaceAll('Exception: ', ''),
                                        ),
                                      ),
                                    ],
                                  ),
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 4),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        },
                      ),
                      // _EarlyAdoptersCard(
                      //   onRedeemCode: () async {
                      //     try {
                      //       // Show loading indicator
                      //       showDialog(
                      //         context: context,
                      //         barrierDismissible: false,
                      //         builder: (context) => Center(
                      //           child: CircularProgressIndicator(),
                      //         ),
                      //       );

                      //       // Call the redemption function
                      //       await ref
                      //           .read(purchaseNotifierProvider.notifier)
                      //           .presentOfferCodeRedemption();

                      //       // Close loading dialog
                      //       if (context.mounted) {
                      //         Navigator.of(context).pop();
                      //       }
                      //     } catch (e) {
                      //       // Close loading dialog
                      //       if (context.mounted) {
                      //         Navigator.of(context).pop();

                      //         // Show error message
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           SnackBar(
                      //             content: Row(
                      //               children: [
                      //                 Icon(Icons.error_outline, color: Colors.white),
                      //                 SizedBox(width: 12),
                      //                 Expanded(
                      //                   child: Text(
                      //                     e.toString().replaceAll('Exception: ', ''),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //             backgroundColor: Colors.red,
                      //             duration: Duration(seconds: 4),
                      //             behavior: SnackBarBehavior.floating,
                      //           ),
                      //         );
                      //       }
                      //     }
                      //   },
                      // ),

                      // Annual Plan
                      _PlansCard(
                        plan: planList[0],
                      ),

                      // Monthly Plan
                      _PlansCard(
                        plan: planList[1],
                      ),
                    ],
                  );
                },
              ),
              // if (_showNextButton) SizedBox(height: 200.h),
            ],
          ),
          if (widget.isFromExpiredPage)
            if (subscriptionState.isLoading) PageLoadingWidget(),
          // if (_showNextButton == true)
          //   Positioned(
          //     bottom: 30,
          //     right: 30,
          //     child: TweenAnimationBuilder<double>(
          //       tween: Tween(begin: 0.0, end: 1.0),
          //       duration: Duration(milliseconds: 500),
          //       curve: Curves.elasticOut,
          //       builder: (context, value, child) {
          //         return Transform.scale(
          //           scale: value,
          //           child: FloatingActionButton.extended(
          //             onPressed: () {
          //               if (!widget.isFromExpiredPage) {
          //                 final pageController = ref.read(cafePageControllerProvider);
          //                 if (pageController.hasClients) {
          //                   pageController.nextPage(
          //                     duration: Duration(milliseconds: 300),
          //                     curve: Curves.easeInOut,
          //                   );
          //                 }
          //               } else {
          //                 Navigator.of(context).pop(true);
          //               }
          //             },
          //             backgroundColor: Color(0xFF6A442E),
          //             elevation: 8,
          //             icon: Icon(Icons.arrow_forward, color: Colors.white),
          //             label: Text(
          //               'Continue',
          //               style: TextStyle(
          //                 color: Colors.white,
          //                 fontSize: 18,
          //                 fontWeight: FontWeight.w600,
          //               ),
          //             ),
          //           ),
          //         );
          //       },
          //     ),
          //   ),
        ],
      ),
    );
    //          if (_showNextButton == true)
    //   Positioned(
    //     bottom: 30,
    //     right: 30,
    //     child: TweenAnimationBuilder<double>(
    //       tween: Tween(begin: 0.0, end: 1.0),
    //       duration: Duration(milliseconds: 500),
    //       curve: Curves.elasticOut,
    //       builder: (context, value, child) {
    //         return Transform.scale(
    //           scale: value,
    //           child: FloatingActionButton.extended(
    //             onPressed: () {
    //               if (!widget.isFromExpiredPage) {
    //                 final pageController = ref.read(cafePageControllerProvider);
    //                 if (pageController.hasClients) {
    //                   pageController.nextPage(
    //                     duration: Duration(milliseconds: 300),
    //                     curve: Curves.easeInOut,
    //                   );
    //                 }
    //               } else {
    //                 Navigator.of(context).pop(true);
    //               }
    //             },
    //             backgroundColor: Color(0xFF6A442E),
    //             elevation: 8,
    //             icon: Icon(Icons.arrow_forward, color: Colors.white),
    //             label: Text(
    //               'Continue',
    //               style: TextStyle(
    //                 color: Colors.white,
    //                 fontSize: 18,
    //                 fontWeight: FontWeight.w600,
    //               ),
    //             ),
    //           ),
    //         );
    //       },
    //     ),
    //   );
    //     ],
    //   ),
    // );

    if (widget.showScaffold) {
      return Scaffold(
        backgroundColor: const Color(0xffF5F3F0),
        body: content,
      );
    } else {
      return Material(
        color: Color(0xffF5F3F0),
        child: content,
      );
    }
  }

  void _handlePurchaseStatusChange(PurchaseStatus status) {
    final context = this.context;
    final planType = status.productId == "monthly_subscription_plan" ? "Monthly" : 'Yearly';
    switch (status.state) {
      case PurchaseState.purchased:
        ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(
              true,
              planType,
              status.purchaseID ?? "",
              status.expirationDate ?? _getDefaultExpirationDate(planType),
            );

        // Show success snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(status.message ?? 'Purchase successful!'),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
        // setState(() {
        //   _showNextButton = true;
        // });
        // Navigate back after successful purchase
        // Future.delayed(const Duration(milliseconds: 800), () {
        //   if (mounted) {
        //     Navigator.of(context).pop(true);
        //   }
        // });
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            if (!widget.isFromExpiredPage) {
              final pageController = ref.read(cafePageControllerProvider);
              if (pageController.hasClients) {
                pageController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            } else {
              Navigator.of(context).pop(true);
            }
          }
        });
        break;

      case PurchaseState.restored:
        ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(
              true,
              planType,
              status.purchaseID ?? "",
              status.expirationDate ?? _getDefaultExpirationDate(planType),
            );
        // Show restore success snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.restore, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(status.message ?? 'Purchases restored!'),
                ),
              ],
            ),
            backgroundColor: Colors.blue,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
        // setState(() {
        //   _showNextButton = true;
        // });
        // Navigate back after successful purchase
        // Future.delayed(const Duration(milliseconds: 800), () {
        //   if (mounted) {
        //     Navigator.of(context).pop(true);
        //   }
        // });
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            if (!widget.isFromExpiredPage) {
              final pageController = ref.read(cafePageControllerProvider);
              if (pageController.hasClients) {
                pageController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            } else {
              Navigator.of(context).pop(true);
            }
          }
        });

        break;

      case PurchaseState.failed:
        // Show error snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(status.message ?? 'Purchase failed'),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            action: status.productId != null
                ? SnackBarAction(
                    label: 'Retry',
                    textColor: Colors.white,
                    onPressed: () {
                      ref
                          .read(purchaseNotifierProvider.notifier)
                          .purchaseSubscription(status.productId!);
                    },
                  )
                : null,
          ),
        );
        break;
      case PurchaseState.offerRedeemed:
        //     final offerPlanType = status.productId?.contains('monthly') == true ? "Monthly" : "Yearly";
        // ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(true, offerPlanType, "");
        final offerPlanType =
            status.productId == "monthly_subscription_plan" ? "Monthly" : "Yearly";

        ref.read(cafeInfoNotifierProvider.notifier).updateSubscription(
              true,
              offerPlanType,
              status.purchaseID ?? "",
              status.expirationDate ?? _getDefaultExpirationDate(offerPlanType),
            );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.card_giftcard, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Offer code redeemed successfully! 🎉'),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );

        // Navigate to next step
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            if (!widget.isFromExpiredPage) {
              final pageController = ref.read(cafePageControllerProvider);
              if (pageController.hasClients) {
                pageController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              }
            } else {
              Navigator.of(context).pop(true);
            }
          }
        });
        break;

      case PurchaseState.canceled:
        // Show canceled snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.cancel_outlined, color: Colors.white),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Purchase canceled'),
                ),
              ],
            ),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;

      case PurchaseState.pending:
        // Optionally show pending state in snackbar
        break;
    }

    // Reset purchase status after handling
    ref.read(purchaseNotifierProvider.notifier).resetPurchaseStatus();
  }

  String promoCode = '';
  bool isPromoApplied = false;

  List<PlanModel> planList = [
    PlanModel(
      title: "Annual Plan",
      description:
          // "Save with our discounted annual subscription and enjoy full access to Java Go’s cafe tools.\n Ideal for cafés aiming to increase footfall and strengthen customer loyalty.",
          "Save with our discounted annual subscription and get full access to Java Go’s cafe tools.\n Perfect for cafes aiming to boost footfall and customer loyalty.",
      // planPrice: 274.99,
      planPrice: 23,
      priceText: "£23/Month Billed Annually",
      subText: "£279/Year",
      // subText: "£22.9/Month",
      // bullet1: "• Appear on the Java Go app café map and search filters",
      bullet1: "• Appear on the Java Go app cafe list and map",
      // bullet2: "• Offer click and collect and digital loyalty cards",
      bullet2: "• Offer click and collect and digital loyalty cards",
      // bullet3: "• Accept single and group coffee run orders",
      bullet3: "• Accept single and group coffee run orders",
      bullet4:
          // "• Receive detailed insights and analytics on customer behaviour",
          "• Benefit from the Tree Plant Plan for long-term members",
      // bullet5:
      //     "• Get featured in local marketing campaigns and app highlights",
      // bullet6: "• Benefit from the Tree Plant Plan for long-term members"),
    ),
    PlanModel(
      title: "Monthly Plan",
      description:
          "Start with flexibility and pay monthly with the option to cancel anytime. \n Perfect for cafés looking to test and grow their digital presence.",
      planPrice: 28.0,
      priceText: "£28/month",
      bullet1: "• Appear on the Java Go app café list and map",
      bullet2: "• Enable click and collect and digital loyalty card features",
      bullet3: "• Accept group and single coffee run orders",
      bullet4: "• Access standard analytics dashboard and support",
    ),
  ];
}

class _EarlyAdoptersCard extends StatelessWidget {
  final VoidCallback onRedeemCode;

  const _EarlyAdoptersCard({required this.onRedeemCode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: 300,
      height: 650.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 12,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            "Early Adopters",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 70),
          Text(
            "If you've received an early access offer code, tap below to redeem your exclusive discount.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          10.verticalSpace,
          Text(
            "Includes one year free followed by a discounted renewal rate.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Early adopters also receive:",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13),
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "• Priority onboarding and support",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13),
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "• Free marketing to local offices and social media features",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13),
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "• Participation in the Tree Plant Plan (a tree planted for your cafe after 3 months)",
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13),
            ),
          ),
          Spacer(),
          SizedBox(
            width: 200,
            child: PrimaryButton(
              borderRadius: 40,
              title: 'Redeem Code',
              onClick: onRedeemCode,
            ),
          ),
          28.verticalSpace,
        ],
      ),
    );
  }
}

class _PlansCard extends ConsumerStatefulWidget {
  const _PlansCard({required this.plan, this.discountPercentage});
  final PlanModel plan;
  final String? discountPercentage;
  @override
  ConsumerState<_PlansCard> createState() => _PlansCardState();
}

class _PlansCardState extends ConsumerState<_PlansCard> {
  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final discount = double.tryParse(widget.discountPercentage?.toString() ?? '0') ?? 0;
    final finalAmount = plan.discountedPrice(discount);
    return Container(
      padding: const EdgeInsets.all(16),
      width: 300,
      height: 850.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 12,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: Column(
        children: [
          Text(plan.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              )),
          SizedBox(height: 70),
          Text(plan.description,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          20.verticalSpace,
          Text(plan.bullet1!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          10.verticalSpace,
          Text(plan.bullet2!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          10.verticalSpace,
          Text(plan.bullet3!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          10.verticalSpace,
          Text(plan.bullet4!, textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          if (plan.title != "Monthly Plan") ...[
            10.verticalSpace,
            Text(plan.bullet5 ?? '', textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          ],
          if (plan.title != "Monthly Plan") ...[
            10.verticalSpace,
            Text(plan.bullet6 ?? '', textAlign: TextAlign.start, style: TextStyle(fontSize: 14)),
          ],
          20.verticalSpace,
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("£${plan.planPrice}",
                  style: TextStyle(
                      decoration: widget.discountPercentage != "0"
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              if (widget.discountPercentage != "0") 10.horizontalSpace,
              if (widget.discountPercentage != "0")
                Text('£${finalAmount.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              if (plan.title == "Monthly Plan")
                Text("/month", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
              else
                Text("/month", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))
            ],
          ),
          // if (plan.subText != null)
          //   Text(plan.subText!,
          //       style: TextStyle(fontSize: 12, color: Color(0xff461C10))),
          // if (plan.subText == null)
          20.verticalSpace,
          SizedBox(
            width: 150,
            child: PrimaryButton(
              borderRadius: 40,
              title: 'Select',
              onClick: () {
                final ids = PurchaseConstants.subscriptionIds[plan.title == "Monthly Plan" ? 0 : 1];
                ref.read(purchaseNotifierProvider.notifier).purchaseSubscription(ids);
                // ref
                //     .read(cafeInfoNotifierProvider.notifier)
                //     .purchaseSubscription(
                //         amount: finalAmount,
                //         planType: plan.title == "Monthly Plan"
                //             ? "Monthly"
                //             : "Yearly");
              },
            ),
          ),
          28.verticalSpace,
        ],
      ),
    );
  }
}

class PlanModel {
  final String title;
  final String description;
  final double planPrice;
  final String priceText;
  final String? subText;
  final String? bullet1;
  final String? bullet2;
  final String? bullet3;
  final String? bullet4;
  final String? bullet5;
  final String? bullet6;

  PlanModel(
      {required this.title,
      required this.description,
      required this.planPrice,
      this.subText,
      required this.priceText,
      this.bullet1,
      this.bullet2,
      this.bullet3,
      this.bullet4,
      this.bullet5,
      this.bullet6});

  double discountedPrice(double discountPercentage) {
    if (discountPercentage <= 0) return planPrice;
    return planPrice * (1 - discountPercentage / 100);
  }
}
