import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/app_spacers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController discountCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrayColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacers.appFrameHorizontalPadding),
              child: Stack(
                alignment: .centerStart,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.whiteColor,
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.blackColor,
                      size: 20,
                    ),
                  ),

                  Align(
                    alignment: .center,
                    child: Text("My Cart",
                      style: TextStyle(
                        color: AppColors.blackColor,
                        fontSize: 20,
                        fontWeight: .w600
                      ),
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 20,),

            //cart-items
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: AppSpacers.appFrameHorizontalPadding).add(EdgeInsets.only(bottom: 20)),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Row(
                      crossAxisAlignment: .start,
                      children: [
                        // product-image
                        Container(
                          width: 80,
                          height: 80,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.lightGrayColor,
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Image.asset("assets/images/Black_Earbuds.png"),
                        ),

                        SizedBox(width: 16,),

                        // info
                        Expanded(
                          child: Column(
                            children: [

                              // product name & delete btn
                              Row(
                                mainAxisSize: .min,
                                spacing: 5,
                                crossAxisAlignment: .start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text("Wireless Headphone",
                                          maxLines: 1,
                                          style: TextStyle(
                                            color: AppColors.blackColor,
                                            fontSize: 16,
                                            fontWeight: .w600,
                                            overflow: TextOverflow.ellipsis
                                          ),
                                        ),

                                        Text("Electronics",
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: AppColors.darkGrayColor,
                                              fontSize: 14,
                                              overflow: TextOverflow.ellipsis
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: (){},
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity(
                                      vertical: -4,
                                      horizontal: -4
                                    ),
                                    highlightColor: Colors.transparent,
                                    icon: SvgPicture.asset(
                                      "assets/svgs/trash.svg",
                                      width: 20,
                                      height: 20,
                                      colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
                                    )
                                  )
                                ],
                              ),

                              SizedBox(height: 10,),

                              Row(
                                mainAxisAlignment: .spaceBetween,
                                crossAxisAlignment: .center,
                                children: [
                                  Text("\$120.00",
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: AppColors.blackColor,
                                        fontSize: 16,
                                        fontWeight: .w600,
                                        overflow: TextOverflow.ellipsis
                                    ),
                                  ),

                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightGrayColor,
                                      borderRadius: BorderRadius.circular(1000),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                        width: 1
                                      )
                                    ),
                                    child: Row(
                                      spacing: 16,
                                      mainAxisAlignment: .spaceBetween,
                                      children: [
                                        InkWell(
                                          onTap: (){},
                                          splashFactory: NoSplash.splashFactory,
                                          highlightColor: Colors.transparent,
                                          child: Icon(Icons.remove, color: AppColors.blackColor, size: 18,),
                                        ),

                                        Text("1",
                                          style: TextStyle(
                                              color: AppColors.blackColor,
                                              fontSize: 14,
                                              fontWeight: .w600
                                          ),
                                        ),

                                        InkWell(
                                          onTap: (){},
                                          splashFactory: NoSplash.splashFactory,
                                          highlightColor: Colors.transparent,
                                          child: Icon(Icons.add, color: AppColors.blackColor, size: 18,)
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),

                      ],
                    ),
                  );
                },
                separatorBuilder: (context, _) => SizedBox(height: 20,),
                itemCount: 10
              ),
            ),

            // total bill
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20).add(EdgeInsets.only(top: 20)),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blackColor.withValues(alpha: 0.1),
                    blurRadius: 24,
                    offset: Offset(0, -2)
                  )
                ]
              ),
              child: Column(
                children: [

                  TextField(
                    controller: discountCodeController,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.lightGrayColor,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(1000),
                            borderSide: BorderSide.none
                        ),
                      hintText: "Enter Discount Code",
                      hintStyle: TextStyle(
                        color: AppColors.darkGrayColor
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(left: 5,right: 16.0),
                        child: Center(
                          widthFactor: 1,
                          child: Text("Apply",
                            style:  TextStyle(
                              fontSize: 20,
                              fontWeight: .w600,
                              color: AppColors.primaryColor
                            ),
                          ),
                        ),
                      )
                    ),
                  ),

                  SizedBox(height: 20,),

                  // sub-total
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Subtotal",
                        style: TextStyle(
                          color: AppColors.darkGrayColor,
                          fontSize: 16
                        ),
                      ),

                      Text("\$245.00",
                        style: TextStyle(
                          color: AppColors.blackColor,
                          fontSize: 20,
                          fontWeight: .w600
                        ),
                      )
                    ],
                  ),

                  Divider(
                    color: Colors.grey.shade300,
                    height: 20,
                  ),

                  // total
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Total",
                        style: TextStyle(
                            color: AppColors.blackColor,
                            fontSize: 16
                        ),
                      ),

                      Text("\$245.00",
                        style: TextStyle(
                            color: AppColors.blackColor,
                            fontSize: 20,
                            fontWeight: .w600
                        ),
                      )
                    ],
                  ),
                  
                  SizedBox(height: 30,),
                  
                  // check-out btn
                  SafeArea(
                    top: false,
                    left: false,
                    right: false,
                    child: SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: FilledButton(
                        onPressed: (){},
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryColor
                        ),
                        child: Text("Checkout",
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 18
                          ),
                        )
                      ),
                    ),
                  )
                ],
              ),
            )

          ],
        ),
      ),

    );
  }
}

