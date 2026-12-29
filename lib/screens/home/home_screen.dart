import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/app_spacers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/category_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _CarousalCurrentIndex = 0;

  final List<CategoryModel> categories = [
    CategoryModel(
      name: "Shoes",
      imageUrl: "https://static-ph.zacdn.com/cms/20130827_SEOZoloraRequest_study1.jpg",
    ),
    CategoryModel(
      name: "Beauty",
      imageUrl:
          "https://www.yiwuagt.com/uploads/Import-cosmetics-from-China.jpg",
    ),
    CategoryModel(
      name: "Women's Fashion",
      imageUrl: "https://cdn.youcan.shop/stores/9210ed0340c7736d0efdaa6cc6be0819/categories/5NCQtDwBWpGAIBnWi5Pm88l5MDr3f74KPMGXXBOs.png",
    ),
    CategoryModel(
      name: "Jewelry",
      imageUrl: "https://assets.ajio.com/cms/LUXE/MOBILE/24042025-M-Luxe-ShopByCategory.jpg",
    ),
    CategoryModel(
      name: "Men's Fashion",
      imageUrl: "https://media.licdn.com/dms/image/v2/D4D12AQGXjjaZZSRqYg/article-cover_image-shrink_720_1280/B4DZ8Xq8vFGkAU-/0/1782808562932?e=2147483647&t=-wSTsIhxRMTGYfLBoiWw6crd6hXk3EqtPwRCGiEdxpg&v=beta",
    ),
    CategoryModel(
      name: "Bags",
      imageUrl: "https://jcpenney.scene7.com/is/image/jcpenneyimages/shop-by-hand-bag-category-c499b1d3-7cd0-4445-a611-393bdca7c6e5?qlt=75&scl=1",
    ),
    CategoryModel(
      name: "Watches",
      imageUrl: "https://www.antoinesaliba.com/imagelib/homesections/29-12-2022-13-17-56-watches.jpg",
    ),
    CategoryModel(
      name: "Sunglasses",
      imageUrl: "https://images.brownthomas.com/bta/article-sunglasses-shopping-2021-lead-2116.jpg?%24default-settings%24=&bri=-2",
    ),
    CategoryModel(
      name: "Skincare",
      imageUrl: "https://www.metaskinstudio.com/cdn/shop/articles/featured-1775289002353.jpg?v=1775289681",
    ),
    CategoryModel(
      name: "Sportswear",
      imageUrl: "https://img.ltwebstatic.com/v4/j/ccc/2025/11/05/ed/176233610964e8a3ca66abe1d37283cd874ad3f8bd_thumbnail_2000x.jpg",
    ),
  ];

  final List<Color> colors = [
      Colors.black,
      Colors.blue,
      Colors.orange,
      Colors.red,
      Colors.green,
  ];

 List<Color> get visibleColors => colors.take(3).toList();

 int get remainingCount => colors.length - 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacers.appFrameHorizontalPadding,
          ),
          child: Column(
            children: [

              // header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.lightGrayColor,
                    child: SvgPicture.asset(
                      "assets/svgs/menu.svg",
                      width: 16,
                      height: 16,
                      colorFilter: ColorFilter.mode(
                        AppColors.blackColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),

                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.lightGrayColor,
                    child: SvgPicture.asset(
                      "assets/svgs/bell.svg",
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        AppColors.blackColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20,),

              // Remaining Content
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    // Search Bar
                    SliverToBoxAdapter(
                      child: TextField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.lightGrayColor,
                          hintText: "Search...",
                          hintStyle: TextStyle(
                            color: AppColors.darkGrayColor,
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(1000),
                          ),
                          prefixIcon: Center(
                            widthFactor: 1,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 16,
                                right: 10,
                              ),
                              child: SvgPicture.asset(
                                "assets/svgs/Search.svg",
                                width: 28,
                                height: 28,
                                colorFilter: ColorFilter.mode(
                                  AppColors.darkGrayColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          suffixIcon: Container(
                            padding: const EdgeInsets.only(right: 20),
                            margin: const EdgeInsets.symmetric(vertical: 10)
                                .add(const EdgeInsets.only(left: 5)),
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: Colors.black,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              spacing: 10,
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(width: 10),
                                SvgPicture.asset(
                                  "assets/svgs/filter.svg",
                                  width: 16,
                                  height: 16,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.blackColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 18),
                        ),
                      ),
                    ),


                    // Carousel
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            color: AppColors.lightGrayColor,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Row(
                                    spacing: 5,
                                    mainAxisSize: MainAxisSize.min,
                                    children: List.generate(5, (index) {
                                      return Container(
                                        width: _CarousalCurrentIndex == index ? 16 : 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: _CarousalCurrentIndex == index
                                              ? AppColors.blackColor
                                              : Colors.transparent,
                                          border: Border.all(
                                            color: AppColors.blackColor,
                                          ),
                                          borderRadius: BorderRadius.circular(1000),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Category List
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 34),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            spacing: 10,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(categories.length, (index) {
                              return SizedBox(
                                width: 90,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        radius: 35,
                                        backgroundImage: NetworkImage(
                                          categories[index].imageUrl,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        categories[index].name,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),


                    // Special For You Header
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 24, bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Special For You",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.blackColor,
                              ),
                            ),
                            Text(
                              "See all",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                                fontWeight: .w500
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Special For You Grid
                   SliverGrid.builder(
                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                       crossAxisCount: 2,
                       mainAxisSpacing: 16,
                       crossAxisSpacing: 16,
                       childAspectRatio: 0.8
                     ),
                     itemCount: 10,
                     itemBuilder: (context, index) {
                       return Container(
                         clipBehavior: Clip.antiAlias,
                         decoration: BoxDecoration(
                           color: AppColors.lightGrayColor,
                           borderRadius: BorderRadius.circular(20),
                         ),
                         child: Stack(
                           children: [
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 16),
                               child: Column(
                                 children: [
                                   Expanded(
                                     child: Center(
                                       child: SizedBox(
                                         height: 100,
                                         width: 100,
                                         child: Image.asset(
                                           "assets/images/Black_Earbuds.png",
                                         ),
                                       ),
                                     ),
                                   ),
                                   Text("Wireless Headphones",
                                     maxLines: 1,
                                     style: TextStyle(
                                       color: AppColors.blackColor,
                                       fontWeight: .w500,
                                       fontSize: 15,
                                       overflow: TextOverflow.ellipsis
                                     ),
                                   ),

                                   SizedBox(height: 5),

                                   Row(
                                     mainAxisAlignment: .spaceBetween,
                                     children: [
                                       Flexible(
                                         child: Text("\$120.00",
                                           maxLines: 1,
                                           style: TextStyle(
                                             color: AppColors.blackColor,
                                             fontWeight: .w500,
                                             fontSize: 14,
                                             overflow: TextOverflow.ellipsis
                                           ),
                                         ),
                                       ),

                                       Row(
                                         children: [
                                           ...List.generate(visibleColors.length, (index) {
                                             return Container(
                                               margin: EdgeInsets.only(right: 3),
                                               padding: visibleColors[index] == visibleColors[0] ? const EdgeInsets.all(1.5) : const EdgeInsets.all(0),
                                               height: 15,
                                               width: 15,
                                               decoration: BoxDecoration(
                                                 border: visibleColors[index] == visibleColors[0] ? Border.all(
                                                   color:  visibleColors[index],
                                                   width: 1
                                                 ) : null,
                                                 shape: BoxShape.circle
                                               ),
                                               child: Container(
                                                 decoration: BoxDecoration(
                                                   color: visibleColors[index],
                                                   shape: BoxShape.circle
                                                 ),
                                               ),
                                             );
                                           }),

                                           if(remainingCount > 0) 
                                            Container(
                                                height: 15,
                                                width: 15,
                                                padding: EdgeInsets.all(2),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors.darkGrayColor,
                                                    width: 1,
                                                  ),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: FittedBox(
                                                  child: Text("+$remainingCount",
                                                    style: TextStyle(
                                                      color: AppColors.blackColor
                                                    ),
                                                  )
                                                ),
                                              )
                                           
                                         ],
                                       )
                                     ],
                                   ),

                                   SizedBox(height: 16),
                                 ],
                               ),
                             ),

                             // Wishlist
                             Align(
                               alignment: Alignment.topRight,
                               child: Container(
                                 width: 40,
                                 height: 40,
                                 decoration: BoxDecoration(
                                   color: AppColors.primaryColor,
                                   borderRadius: BorderRadius.only(
                                     bottomLeft: Radius.circular(16),
                                   ),
                                 ),
                                 child: Center(
                                   child: SvgPicture.asset(
                                     "assets/svgs/fav.svg",
                                     width: 20,
                                     height: 20,
                                   ),
                                 ),
                               ),
                             ),
                           ],
                         ),
                       );
                     }
                   ),

                    // Bottom Spacing
                    SliverToBoxAdapter(
                      child: SizedBox(height: 20),
                    ),
                  ],
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}



