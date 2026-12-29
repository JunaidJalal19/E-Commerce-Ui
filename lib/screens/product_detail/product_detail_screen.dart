import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/app_spacers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final List<Color> productColors = [
    Colors.pink,
    Colors.black,
    Colors.blueAccent,
    Colors.brown,
    Colors.grey,
  ];

  int _productImgCurrentIndex = 0;

  final List<String> detailsBtnList = [
    "Description",
    "Specifications",
    "Reviews",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: CustomScrollView(
        slivers: [

          //product-image & indicator
          SliverAppBar(
            pinned: true,
            stretch: true,
            surfaceTintColor: Colors.transparent,
            backgroundColor: AppColors.lightGrayColor,
            expandedHeight: MediaQuery.sizeOf(context).height * 0.4 + 60,
            leadingWidth: 72,
            leading: Align(
              alignment: .centerStart,
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.whiteColor,
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.blackColor,
                    size: 20,
                  ),
                ),
              ),
            ),
            actionsPadding: EdgeInsets.only(right: 20),
            actions: [
              CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.whiteColor,
                child: SvgPicture.asset(
                  "assets/svgs/share.svg",
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.blackColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),

              SizedBox(width: 20,),

              CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.whiteColor,
                child: SvgPicture.asset(
                  "assets/svgs/fav.svg",
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.blackColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),

            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: [
                StretchMode.zoomBackground,
              ],
              background: Padding(
                padding:  EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: MediaQuery.paddingOf(context).top + kToolbarHeight,
                  bottom: 50
                ),
                child: Column(
                  children: [
                    Flexible(
                      child: Image.asset("assets/images/Black_Earbuds.png"),
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: .center,
                      child: Row(
                        spacing: 5,
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(5, (index) {
                          return Container(
                            width: _productImgCurrentIndex == index ? 16 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _productImgCurrentIndex == index
                                  ? AppColors.blackColor
                                  : Colors.transparent,
                              border: Border.all(color: AppColors.blackColor),
                              borderRadius: BorderRadius.circular(1000),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(30),
              child: Container(
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
              )
            ),
          ),

          // content area
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20).subtract(EdgeInsets.only(top: 20)),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  // product-title
                  Text(
                    "Wireless Headphone",
                    style: TextStyle(
                      color: AppColors.blackColor,
                      fontSize: 22,
                      fontWeight: .w600,
                    ),
                  ),

                  SizedBox(height: 14),

                  // price - rating - seller
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    crossAxisAlignment: .center,
                    children: [
                      Column(
                        crossAxisAlignment: .start,
                        spacing: 8,
                        children: [
                          Text(
                            "\$520.00",
                            style: TextStyle(
                              color: AppColors.blackColor,
                              fontSize: 22,
                              fontWeight: .w600,
                            ),
                          ),

                          Row(
                            crossAxisAlignment: .center,
                            spacing: 8,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(1000),
                                ),
                                child: Row(
                                  spacing: 3,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: AppColors.whiteColor,
                                      size: 13,
                                    ),
                                    Text(
                                      "4.8",
                                      style: TextStyle(
                                        color: AppColors.whiteColor,
                                        fontSize: 12,
                                        fontWeight: .w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "(320 Review)",
                                style: TextStyle(
                                  color: AppColors.darkGrayColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Seller: ",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.blackColor,
                              ),
                            ),

                            TextSpan(
                              text: "Tariqul isalm",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.blackColor,
                                fontWeight: .w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // color - title
                  Text(
                    "Color",
                    style: TextStyle(
                      color: AppColors.blackColor,
                      fontSize: 20,
                      fontWeight: .w600,
                    ),
                  ),

                  SizedBox(height: 16),

                  // color-list
                  Row(
                    children: List.generate(productColors.length, (index) {
                      return Container(
                        margin: EdgeInsets.only(right: 10),
                        width: 30,
                        height: 30,
                        padding: productColors[index] == productColors[1]
                            ? const EdgeInsets.all(2)
                            : const EdgeInsets.all(0),
                        decoration: BoxDecoration(
                          border: productColors[index] == productColors[1]
                              ? Border.all(
                                  color: productColors[index],
                                  width: 1.5,
                                )
                              : null,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: productColors[index],
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 30),

                  // details
                  Row(
                    spacing: 10,
                    children: List.generate(detailsBtnList.length, (index) {
                      return Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: detailsBtnList[index] == detailsBtnList[0]
                                ? AppColors.primaryColor
                                : AppColors.lightGrayColor,
                            borderRadius: BorderRadius.circular(1000),
                          ),
                          child: Center(
                            child: Text(
                              detailsBtnList[index],
                              style: TextStyle(
                                color:
                                    detailsBtnList[index] == detailsBtnList[0]
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 20),

                  // detail-content
                  Text(
                    "lorem ipsum dolor sit amet consectetur adipiscing elit vero et ex lorem assumenda provident distinctio id lorem expedita voluptas autem est amet blanditiis aliquip veniam quo nulla assumenda adipiscing in et occaecat dignissimos at possimus eum lorem omnis omnis excepteur atque irure sit officia nam et similique id praesentium minim pariatur voluptas velit blanditiis provident sunt culpa dolor sunt adipiscing quo omnis mollitia occaecat in optio quidem duis molestias optio culpa in non optio provident sint eos voluptas in cumque dignissimos nisi eos quas et quis consequatur ut occaecat vel anim nam placeat et praesentium dolorum fuga possimus at magna et et duis voluptatum officia aute dolor amet duis aute lorem ut dolore quod dolor",
                    style: TextStyle(
                      color: AppColors.darkGrayColor,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: AppColors.whiteColor,
        child: SafeArea(
          top: false,
          left: false,
          right: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacers.appFrameHorizontalPadding,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              height: 70,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                borderRadius: BorderRadius.circular(1000),
              ),
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Container(
                        height: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1000),
                          border: Border.all(
                            color: AppColors.whiteColor,
                            width: 1
                          )
                        ),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            IconButton(
                              onPressed: (){},
                              icon: Icon(Icons.remove, color: AppColors.whiteColor, size: 20,)
                            ),

                            Text("1",
                              style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontSize: 16,
                                  fontWeight: .w600
                              ),
                            ),

                            IconButton(
                              onPressed: (){},
                              icon: Icon(Icons.add, color: AppColors.whiteColor, size: 20,)
                            )
                          ],
                        ),
                      ),
                    )
                  ),

                  Expanded(
                    child: Container(
                      height: double.infinity,
                      alignment: .center,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(1000)
                      ),
                      child: Text("Add to Cart",
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 16,
                          fontWeight: .w600
                        ),
                      ),
                    )
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
