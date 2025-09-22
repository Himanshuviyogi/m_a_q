
import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/dashboard_controller.dart';
import 'package:m_a_q/screen/news_screen.dart';
import 'package:m_a_q/screen/security_screen.dart';
import 'package:m_a_q/screen/tools_screen.dart';
import 'package:m_a_q/screen/wallet_history_screen.dart';
import 'package:m_a_q/utils/common.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:m_a_q/utils/utility.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardController controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            automaticallyImplyLeading: false,

            backgroundColor: CommonColors.greyColor,
            title: Image.asset("assets/images/maq.png",height: 30,),
            centerTitle: false,
            actions:<Widget>[
              Obx(() => Visibility(
                visible: controller.isError.value,

      child: IconButton(
                  icon:  Icon(
                    Icons.refresh,
                    color: CommonColors.yellowColor,
                  ),
                  onPressed: () {

                    controller.getDashboardData();
                    // do something
                  },
                ),
              )),
              // IconButton(
              //   icon: const Icon(
              //     Icons.person,
              //     color: Colors.white,
              //   ),
              //   onPressed: () {
              //     // do something
              //   },
              // ),
              IconButton(
                icon: const Icon(
                  Icons.logout,
                  color: Colors.white,
                ),
                onPressed: () {
                  // do something

                  Utility.showLogoutConfirmationDialog();


                },
              ),
            ],


          ),
          bottomNavigationBar: Common.bottomNav(2),

          body:Obx(() => controller.isError.isTrue ? Common.errorData():
          controller.isLoading.value? const Center(child: CircularProgressIndicator()) : SingleChildScrollView(
            child:Column(
              children: [
                SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Container(
                    padding: EdgeInsets.only(top: 15,left: 15,right: 10,bottom: 15),

                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: CommonColors.greyColor,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child: Stack(
                        children:[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Text("Hello,${controller.data["name"]}",style: commonStyle(),),
                                  // Text(
                                  //   "Advisor",
                                  //   style: TextStyle(
                                  //       color: Colors.green,
                                  //       fontSize: 20,
                                  //       fontWeight: FontWeight.bold),
                                  // ),
                                ],
                              ),
                              SizedBox(height: 5,),
                              Row(
                                children: [
                                  // Text("Rank : ",style: TextStyle(
                                  //     color: Colors.white,
                                  //     fontSize: 20,
                                  //     fontWeight: FontWeight.bold),),
                                  Text("${controller.data["rank"]}",style: TextStyle(
                                      color: CommonColors.yellowColor,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),),
                                  // Icon(
                                  //   Icons.circle,
                                  //   color: Colors.green,
                                  // )
                                ],
                              ),

                              SizedBox(height: 5,),
                              Row(
                                children: [
                                  Text(
                                    "Status : ${controller.isActive ? "Active" : "Inactive" }",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),

                                  ),
                                  SizedBox(width: 6,),
                                  Icon(Icons.circle,color: controller.isActive ? CommonColors.green:Colors.red,size: 16,)
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Username : ${controller.data["userName"]}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),

                                  ),

                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Email : ${controller.data["email"]}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),

                                  ),

                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Packages : ${controller.data["package"]}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),

                                  ),

                                ],
                              ),

                              Row(
                                children: [
                                  Text(
                                    "Auto Renewal : ",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),

                                  ),
                                  Container(
                                    height: 20,
                                    child: Switch(
                                      inactiveTrackColor: Colors.red.shade200,
                                      inactiveThumbColor: Colors.red,

                                      activeColor: Colors.greenAccent,

                                      value: controller.data["isAutoRenewalOn"],
                                      onChanged: (bool value) {
                                        setState(() {

                                        });
                                      },
                                    ),
                                  ),

                                ],
                              ),
                              // Align(
                              //   alignment: Alignment.centerLeft,
                              //   child: Text(
                              //     "Status : ${controller.isActive ? "Active" : "Inactive" }",
                              //     style: TextStyle(
                              //         color: Colors.white,
                              //         fontSize: 16,
                              //         fontWeight: FontWeight.bold),
                              //   ),
                              // ),
//                               SizedBox(height: 20,),
//
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   GestureDetector(
//
//                                     child: Container(
//                                       width: MediaQuery.of(context).size.width*.42,
//                                       height: 45,
//                                       decoration: controller.activeIndex ==0? BoxDecoration(
//                                           borderRadius: BorderRadius.circular(10),
//                                           color: CommonColors.yellowColor
//                                         // border: Border.all(
//                                         //   color: CommonColors.yellowColor, // Yellow border color
//                                         //   width: 2.0, // Border width
//                                         // ),
//                                       ):BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         border: Border.all(
//                                           color: CommonColors.yellowColor, // Yellow border color
//                                           width: 2.0, // Border width
//                                         )),
//                                       child: Center(
//                                         child: Text(
//                                           'Earned Amount',
//                                           style: controller.activeIndex ==0? TextStyle(
//                                             color: Colors.black, // Black text color
//                                             fontSize: 16,
//                                           ):TextStyle(
//                                             color: CommonColors.yellowColor, // Black text color
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     onTap: (){
//                                       controller.activeIndex.value=0;
//                                     },
//                                   ),
//                                   GestureDetector(
//
//                                     child: Container(
//                                       width: MediaQuery.of(context).size.width*.42,
//                                       height: 45,
//                                       decoration: controller.activeIndex ==1? BoxDecoration(
//                                           borderRadius: BorderRadius.circular(10),
//                                           color: CommonColors.yellowColor
//                                         // border: Border.all(
//                                         //   color: CommonColors.yellowColor, // Yellow border color
//                                         //   width: 2.0, // Border width
//                                         // ),
//                                       ):BoxDecoration(
//                                           borderRadius: BorderRadius.circular(10),
//                                           border: Border.all(
//                                             color: CommonColors.yellowColor, // Yellow border color
//                                             width: 2.0, // Border width
//                                           )),
//
//                                       child: Center(
//                                         child: Text(
//                                           'Withdraw Amount',
//                                           style: controller.activeIndex == 1? TextStyle(
//                                             color: Colors.black, // Black text color
//                                             fontSize: 16,
//                                           ):TextStyle(
//                                             color: CommonColors.yellowColor, // Black text color
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     onTap: (){
// controller.activeIndex.value=1;
//                                     },
//                                   ),
//
//                                 ],
//                               ),
//                               SizedBox(height: 20,),
//
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                     horizontal: 18,
//                                     vertical: 18
//                                 ),
//                                 width: MediaQuery.of(context).size.width,
//                                 height: 120,
//                                 decoration: BoxDecoration(
//                                   gradient: LinearGradient(
//                                     colors: [Colors.deepPurple, Colors.blueAccent], // Gradient colors
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                   ),
//                                   borderRadius: BorderRadius.circular(10), // Rounded corners
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//
//                                     Column(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text( controller.activeIndex ==0?"Earned Amount":"Withdraw Amount",style: TextStyle(
//                                             color: Colors.white.withOpacity(.7),
//                                             fontSize: 24,
//                                             fontWeight: FontWeight.bold),),
//                                         Text("${controller.data[controller.activeIndex ==0?"totalEarning":"totalWithdraw"]} USDT",style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 28,
//                                             fontWeight: FontWeight.bold),),
//                                       ],
//                                     ),
//                                     Image.asset("assets/images/usdoller.png",height: 80,)
//                                   ],
//                                 ),
//                               ),

                            ],
                          ),


                          // Align(
                          //   alignment: Alignment.bottomRight,
                          //     child: Image.asset("assets/images/banner.png",height: 120,))
                        ]

                    ),
                  ),
                ),


//name: Test1, userName: Test1, email: Test1@gmail.com, rank: SENIOR ADVISOR, isActive: true,
                SizedBox(
                  height: 14,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15.0,right: 12,bottom: 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Referral link",style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),),
                  ),
                ),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  // width: MediaQuery.of(context).size.width,
                  child: TextField(
                    readOnly: true,
                    controller: controller.controllerr,



                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),

                    decoration: InputDecoration(

                      suffixIcon: IconButton(onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: controller.controllerr.text));
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Referral Copied"),backgroundColor: CommonColors.yellowColor,duration: Duration(milliseconds: 500),));
                      }, icon: Icon(
                        Icons.copy,
                        color: CommonColors.yellowColor,
                      ),

                      ),

                      hintStyle: TextStyle(
                          color: Colors.white.withOpacity(.7),
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                        BorderSide(width: 3, color: Colors.white.withOpacity(.5)),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                        BorderSide(width: 3, color: Colors.white),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 2,
                ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Our Categories",style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),),
                  ),
                ),
                SizedBox(
                  height: 2,
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                    child:GridView.count(
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        childAspectRatio: 2,
                        scrollDirection: Axis.vertical,
                        children: [
                          GestureDetector(
                            onTap:(){
                              controller.transitePage(5);
                            },
                            child: Container(

                              height: 25,
                              width: MediaQuery.of(context).size.width * 0.45,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.6),
                                      offset: const Offset(
                                        1.0,
                                        1.0,
                                      ),
                                      blurRadius: 2.0,
                                      spreadRadius: 1,
                                    ), //BoxShadow
                                    BoxShadow(
                                      color: Colors.black,
                                      offset: const Offset(0.0, 0.0),
                                      blurRadius: 0.0,
                                      spreadRadius: 0.0,
                                    ),
                                  ]
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/new_images/touch-screen.png",
                                    height: 36,
                                  ),
                                  SizedBox(height: 5,),
                                  Text("Activation",
                                    style: TextStyle(
                                        color: CommonColors.yellowColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold
                                    ),),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap:(){
                              Get.to(WalletHistoryPage());
                            },
                            child: Container(

                              height: 25,
                              width: MediaQuery.of(context).size.width * 0.45,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.6),
                                      offset: const Offset(
                                        1.0,
                                        1.0,
                                      ),
                                      blurRadius: 2.0,
                                      spreadRadius: 1,
                                    ), //BoxShadow
                                    BoxShadow(
                                      color: Colors.black,
                                      offset: const Offset(0.0, 0.0),
                                      blurRadius: 0.0,
                                      spreadRadius: 0.0,
                                    ),
                                  ]
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/new_images/wallet.png",
                                    height: 36,
                                  ),
                                  SizedBox(height: 5,),
                                  Text("Wallet History",
                                    style: TextStyle(
                                        color: CommonColors.yellowColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold
                                    ),),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                              onTap:(){
                                controller.transitePage(3);
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/wallet.png",
                                      height: 36,
                                    ),
                                    SizedBox(height: 5,),
                                    Text("Total Team",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                          // GestureDetector(
                          //     onTap:(){
                          //       controller.transitePage(0);
                          //     },
                          //     child:Container(
                          //
                          //       height: 25,
                          //       width: MediaQuery.of(context).size.width * 0.45,
                          //       decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(8),
                          //           boxShadow: [
                          //             BoxShadow(
                          //               color: Colors.white.withOpacity(0.6),
                          //               offset: const Offset(
                          //                 1.0,
                          //                 1.0,
                          //               ),
                          //               blurRadius: 2.0,
                          //               spreadRadius: 1,
                          //             ), //BoxShadow
                          //             BoxShadow(
                          //               color: Colors.black,
                          //               offset: const Offset(0.0, 0.0),
                          //               blurRadius: 0.0,
                          //               spreadRadius: 0.0,
                          //             ),
                          //           ]
                          //       ),
                          //       child: Column(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/withdraw.png",
                          //             height: 36,
                          //           ),
                          //           SizedBox(height: 5,),
                          //           Text("Withdraw",
                          //             style: TextStyle(
                          //                 color: CommonColors.yellowColor,
                          //                 fontSize: 16,
                          //                 fontWeight: FontWeight.bold
                          //             ),),
                          //         ],
                          //       ),
                          //     )),
                          // GestureDetector(
                          //     onTap:(){
                          //       controller.transitePage(2);
                          //     },
                          //     child:Container(
                          //
                          //       height: 25,
                          //       width: MediaQuery.of(context).size.width * 0.45,
                          //       decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(8),
                          //           boxShadow: [
                          //             BoxShadow(
                          //               color: Colors.white.withOpacity(0.6),
                          //               offset: const Offset(
                          //                 1.0,
                          //                 1.0,
                          //               ),
                          //               blurRadius: 2.0,
                          //               spreadRadius: 1,
                          //             ), //BoxShadow
                          //             BoxShadow(
                          //               color: Colors.black,
                          //               offset: const Offset(0.0, 0.0),
                          //               blurRadius: 0.0,
                          //               spreadRadius: 0.0,
                          //             ),
                          //           ]
                          //       ),
                          //       child: Column(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Image.asset(
                          //             "assets/images/commission.png",
                          //             height: 36,
                          //           ),
                          //           SizedBox(height: 5,),
                          //           Text("Incentive",
                          //             style: TextStyle(
                          //                 color: CommonColors.yellowColor,
                          //                 fontSize: 16,
                          //                 fontWeight: FontWeight.bold
                          //             ),),
                          //         ],
                          //       ),
                          //     )),
                          GestureDetector(
                              onTap:(){
                                controller.transitePage(4);
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/product_info.png",
                                      height: 36,
                                    ),
                                    SizedBox(height: 5,),
                                    Text("Product Info",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                          GestureDetector(
                              onTap:(){
                                Get.to(ToolsScreen());
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/category.png",
                                      height: 36,
                                    ),
                                    SizedBox(height: 5,),
                                    Text("Catalogs",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                          GestureDetector(
                              onTap:(){
                                Get.to(NewsScreen());
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/global-news.png",
                                      height: 36,
                                    ),
                                    SizedBox(height: 5,),
                                    Text("News",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                          GestureDetector(
                              onTap:(){

                                Get.to(
                                        ()=>const SecurityScreen(),
                                    arguments: [controller.data["email"]]
                                );
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/verified.png",
                                      height: 36,
                                    ),
                                    SizedBox(height: 5,),
                                    Text("Security",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                          GestureDetector(
                              onTap:(){
                                controller.openContactUsDialogue();
                              },
                              child:Container(

                                height: 25,
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      const BoxShadow(
                                        color: Colors.black,
                                        offset: Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/new_images/contact_mail.png",
                                      height: 36,
                                    ),
                                    const SizedBox(height: 5,),
                                    Text("Contact Us",
                                      style: TextStyle(
                                          color: CommonColors.yellowColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                      ),),
                                  ],
                                ),
                              )),
                        ]
                    ),
                  ),


                ),

                SizedBox(height: 15,),

                const Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Rank Count",style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                    ),),
                  ),
                ),

                SizedBox(height: 15,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Container(
                      width: MediaQuery.of(context).size.width,
                      child:GridView.count(
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 10,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),

                          crossAxisCount: 2,
                          childAspectRatio: 2,
                          scrollDirection: Axis.vertical,
                          children: [
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      const BoxShadow(
                                        color: Colors.black,
                                        offset: Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalAdvisor"]}",
                                      style: whiteText(20),

                                    ),
                                    Text("AS-MAQ Associate",style: commonTextstyle(15.0),),
                                    const SizedBox(height: 10,),
                                    colorSlider(Colors.red, 4.0),
                                  ],
                                )

                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalSeniorAdvisor"]}",
                                      style: whiteText(20),

                                    ),
                                    Text("AF-MAQ Affiliate",style: commonTextstyle(15),),
                                    SizedBox(height: 10,),
                                    colorSlider(Colors.blue, 4.0),
                                  ],
                                )

                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalManager"]}",
                                      style: whiteText(20),

                                    ),
                                    Text("AM-MAQ Ambassador",style: commonTextstyle(14),),
                                    SizedBox(height: 10,),
                                    colorSlider(Colors.purple, 4.0),
                                  ],
                                )

                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      const BoxShadow(
                                        color: Colors.black,
                                        offset: Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalSeniorManager"]}",
                                      style: whiteText(20),

                                    ),
                                    Text("MM-MAQ Millionaire",style: commonTextstyle(15),),
                                    SizedBox(height: 10,),
                                    colorSlider(Colors.yellow, 4.0),
                                  ],
                                )

                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalVicePresident"]}",
                                      style: whiteText(20),

                                    ),
                                    Text("MB- MAQ Billionaire",style: commonTextstyle(15),),
                                    SizedBox(height: 10,),
                                    colorSlider(Colors.green, 4.0),
                                  ],
                                )

                            ),
                            Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                width: MediaQuery.of(context).size.width * 0.45,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.6),
                                        offset: const Offset(
                                          1.0,
                                          1.0,
                                        ),
                                        blurRadius: 2.0,
                                        spreadRadius: 1,
                                      ), //BoxShadow
                                      BoxShadow(
                                        color: Colors.black,
                                        offset: const Offset(0.0, 0.0),
                                        blurRadius: 0.0,
                                        spreadRadius: 0.0,
                                      ),
                                    ]
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${controller.data["totalSeniorVicePresident"]}",
                                      style: whiteText(20),

                                    ),
                                    const Text("MT-MAQ Trillionaire",style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,)),
                                    SizedBox(height: 10,),
                                    colorSlider(Colors.pink, 4.0),
                                  ],
                                )

                            ),

                          ])
                  ),
                ),

                // SizedBox(height: 12,),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 10),
                //   child: Container(
                //       padding: EdgeInsets.symmetric(horizontal: 10),
                //       width: MediaQuery.of(context).size.width,height: 80,
                //       decoration: BoxDecoration(
                //           borderRadius: BorderRadius.circular(8),
                //           boxShadow: [
                //             BoxShadow(
                //               color: Colors.white.withOpacity(0.6),
                //               offset: const Offset(
                //                 1.0,
                //                 1.0,
                //               ),
                //               blurRadius: 2.0,
                //               spreadRadius: 1,
                //             ), //BoxShadow
                //             BoxShadow(
                //               color: Colors.black,
                //               offset: const Offset(0.0, 0.0),
                //               blurRadius: 0.0,
                //               spreadRadius: 0.0,
                //             ),
                //           ]
                //       ),
                //
                //       child: Column(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         children: [
                //           Text(
                //             "${controller.data["totalGlobalPartner"]}",
                //             style: whiteText(20),
                //
                //           ),
                //           const Text("Global partners",style: TextStyle(
                //             color: Colors.white,
                //             fontSize: 16,
                //             fontWeight: FontWeight.bold,)),
                //           SizedBox(height: 10,),
                //           colorSlider(Colors.cyan, 4.0),
                //         ],
                //       )
                //
                //   ),
                //
                // ),

                SizedBox(
                  height: 100,
                )


                //Commission history........
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     color: CommonColors.greyColor,
                //     padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text("Commission History",style: whiteText(20),),
                //         Image.asset("assets/images/up_arrow.png",width: 18,color: Colors.green,)
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(height: 18,),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     color: Colors.yellow[900],
                //     padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text("User",style: whiteText(13),),
                //         Text("Description",style: whiteText(13),),
                //         Text("Date",style: whiteText(13),),
                //         Text("Status",style: whiteText(13),),
                //
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(height: 6,),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     height: 140,
                //     child: ListView.separated(
                //       itemCount: 3,
                //       itemBuilder: (context, index) {
                //         return commissionHisCell();
                //       },
                //       separatorBuilder: (context, index) {
                //         return Divider(thickness: 2,color: Colors.white.withOpacity(0.6),);
                //       },
                //     ),
                //   ),
                // ),
                //
                //
                // //With draw History.........
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     color: CommonColors.greyColor,
                //     padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text("Withdraw History",style: whiteText(20),),
                //         Image.asset("assets/images/up_arrow.png",width: 18,color: Colors.green,)
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(height: 18,),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     color: Colors.yellow[900],
                //     padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text("Date",style: whiteText(16),),
                //         Text("Withdraw Amount",style: whiteText(16),),
                //         Text("Status",style: whiteText(16),),
                //
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(height: 6,),
                // Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //
                //   child: Container(
                //     height: 140,
                //     child: ListView.separated(
                //       itemCount: 3,
                //       itemBuilder: (context, index) {
                //         return withdrawHisCell();
                //       },
                //       separatorBuilder: (context, index) {
                //         return Divider(thickness: 2,color: Colors.white.withOpacity(0.6),);
                //       },
                //     ),
                //   ),
                // ),






              ],
            ),
          ),)
      ),
    );
  }

  Widget withdrawHisCell(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("02/02/2222",style: whiteText(16),),
          Text("20 USDT",style: whiteText(16),),
          Container(
              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green)
              ),
              child: Text("Completed",style: whiteText(14),)
          ),

        ],
      ),
    );
  }

  Widget colorSlider(Color color,double ratio){
    return Stack(
      children: [
        Container(
          height: 7,
          width: MediaQuery.of(context).size.width * 0.45,
          color: color.withOpacity(0.5),

        ),
        Container(
          height: 7,
          color: color,
          width : MediaQuery.of(context).size.width * 0.45/4,

        ),

      ],
    );
  }

  Widget commissionHisCell(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("1",style: whiteText(13),),

          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("Ruchita",style: whiteText(12),),
              Text("20 USDT - Comission",
                style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontWeight: FontWeight.bold,
                    fontSize: 11
                ),),
            ],
          ),
          Text("02/02/2222",style: whiteText(13),),


          Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green)
              ),
              child: Text("Completed",style: whiteText(12),)
          ),

        ],
      ),
    );
  }

  TextStyle commonStyle() {
    return TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold);
  }

  TextStyle commonTextstyle(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }
  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }
}
