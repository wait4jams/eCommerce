import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecomm_395/ui/pages/bloc/productBloc/product_event.dart';
import 'package:ecomm_395/ui/pages/detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/constant/app_routes.dart';
import '../customWidget/product_card.dart';
import 'bloc/productBloc/product_bloc.dart';
import 'bloc/productBloc/product_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ProductBloc>().add(FetchProductEvent());
  }
  final List<String> bannerImages = [
   "assets/images/banner.jpg",
    "assets/images/banner.jpg",
    "assets/images/banner.jpg",
    "assets/images/banner.jpg",
  ];
  List<Map<String, dynamic>> productData = [
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Wireless Headphones",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Woman Sweter",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Wireless Headphones",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Woman Sweter",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Wireless Headphones",

    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Woman Sweter",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Wireless Headphones",
    },
    {
      "productImgUrl": "assets/images/mobile.jpg",
      "productText": "Woman Sweter",
    },
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 40,left: 15,right: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffE5E5E5),
                    ),
                    child: Center(
                      child: Image.asset("assets/icons/application.png",height: MediaQuery.of(context).size.height*0.05,
                      width: MediaQuery.of(context).size.width*0.05,
                      ),
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                      color: Color(0xffE5E5E5),
                    ),
                    child: Center(
                      child: Image.asset("assets/icons/notification.png",height: MediaQuery.of(context).size.height*0.05,
                      width: MediaQuery.of(context).size.width*0.05,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 25,),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffE5E5E5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    suffixIcon:Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 40,
                          width: 2,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          child:Center(
                            child:Image.asset("assets/icons/filter.png",fit: BoxFit.contain,height: MediaQuery.of(context).size.height*0.065,
                            width: MediaQuery.of(context).size.width*0.05,),
                          ),
                        ),
          
                      ],
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
          
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Container(
                margin: EdgeInsets.only(left: 5, top: 10, bottom: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 180,
                      child: Stack(
                        children: [
                          CarouselSlider.builder(
                            itemCount: bannerImages.length,
                            itemBuilder: (_, index, __) {
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    image: AssetImage(bannerImages[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                            options: CarouselOptions(
                              onPageChanged: (index, _) {
                                selectedIndex = index;
                                setState(() {});
                              },
                              autoPlay: true,
                              viewportFraction: 1,
                              height: 200,
                              autoPlayCurve: Curves.fastOutSlowIn,
                              autoPlayInterval: Duration(seconds: 4),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: SizedBox(
                              height: 40,
                              child: DotsIndicator(
                                dotsCount: bannerImages.length,
                                position: selectedIndex.toDouble(),
                                animate: true,
                                decorator: DotsDecorator(
                                  activeSize: Size(18, 8),
                                  size: Size(8, 8),
                                  activeShape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  color: Colors.transparent,
                                  activeColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                    side: BorderSide(
                                      color: Colors.black,
                                      width: 1,
                                    ),
                                  ),
                                  spacing: EdgeInsets.only(
                                    right: 3,
                                    top: 11,
                                    bottom: 11,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: productData.length,
                    itemBuilder:(_,index){
                  return Container(
                    margin: EdgeInsets.only(right: 10),
                    width: 60,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(productData[index]["productImgUrl"],height: 60,width: 60,
                          fit: BoxFit.cover,
                          ),
                          ),
                        SizedBox(height: 5,),
                        Text(productData[index]["productText"],overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        ),
          
                      ],
                    ),
                  );
                }),
              ),
              SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Special for You",style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),),
                  Text("See All",style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),),
                ],
              ),
              SizedBox(height: 15,),
              Container(
                margin: EdgeInsets.only(top: 10, bottom: 150),
                width: double.infinity,
                child: BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {

                      if(state is ProductLoadingState){
                        return Center(child: CircularProgressIndicator(color: Colors.orange,),);
                      }

                      if(state is ProductErrorState){
                        return Center(child: Text(state.errMsg),);
                      }

                      if(state is ProductSuccessState){
                        return GridView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                          SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 200,
                            mainAxisSpacing: 11,
                            crossAxisSpacing: 11,
                            childAspectRatio: 8/10
                          ),
                          itemCount: state.productList.length,
                          itemBuilder: (_, index) {
                            return ProductCard(
                              onTap: () {
                                // Handle product card tap
                                //Navigator.pushNamed(context, AppRoutes.detail_page, arguments: state.mProductList[index]);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailPage(
                                      currentProduct:
                                      state.productList[index],
                                    ),
                                  ),
                                );
                              },
                              imgPath: state.productList[index].image!,
                              name: state.productList[index].name!,
                              price: state.productList[index].price!,
                            );
                          },
                        );
                      }

                      return Container();

                    }
                ),
              ),
          
            ],
          ),
        ),
      ),
    );
  }
}
