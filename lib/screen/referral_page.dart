import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/referral_controller.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
class ReferralPage extends StatefulWidget {
  const ReferralPage({Key? key}) : super(key: key);

  @override
  State<ReferralPage> createState() => _ReferralPageState();
}

class _ReferralPageState extends State<ReferralPage> {
  ReferaalController controller = Get.put(ReferaalController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: Text(
          "My Team",
          style: TextStyle(
              color: Colors.yellowAccent.shade700,
              fontWeight: FontWeight.bold,
              fontSize: 22),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: 10),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios),
          ),
        ),
        leadingWidth: 28,
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
            onPressed: () {
              controller.getReferralHistory();
              // do something
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
            ),
            onPressed: () {
              // do something
            },
          ),
        ],
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   backgroundColor: Colors.black,
      //   selectedItemColor: CommonColors.yellowColor,
      //   unselectedItemColor: CommonColors.yellowColor,
      //   type: BottomNavigationBarType.fixed,
      //   items: const <BottomNavigationBarItem>[
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home_sharp),
      //       label: 'Home',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.dashboard),
      //       label: 'Dashboard',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person),
      //       label: 'Profile',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.logout),
      //       label: 'Logout',
      //     ),
      //
      //   ],
      // ),
      body:Obx(() =>controller.isError.isTrue ? Common.errorData():
      controller.isLoading.value? const Center(child: CircularProgressIndicator())
          :SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(

            children: [
              SizedBox(height: 20,),
              // Container(
              //   height: 70,
              //   padding: EdgeInsets.symmetric(horizontal: 15),
              //   decoration: BoxDecoration(
              //       color: CommonColors.greyColor,
              //       borderRadius: BorderRadius.circular(2)
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Row(
              //         children: [
              //           Text(
              //             "Sort ",
              //             style: whiteText(16),
              //           ),
              //           Icon(
              //             Icons.sort,
              //             color: Colors.green,
              //           )
              //         ],
              //       ),
              //       searchBox()
              //     ],
              //   ),
              // ),
              // SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 70,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child:GridView.count(
                      crossAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 2.8,
                      scrollDirection: Axis.vertical,
                      children: [
                        Container(

                          width: MediaQuery.of(context).size.width * 0.5,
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
                              Text(controller.totalCount.toString(),
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold
                                ),),
                              SizedBox(height: 5,),
                              Text("Total team",
                                style: TextStyle(
                                    color: CommonColors.yellowColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                ),),
                            ],
                          ),
                        ),
                        Container(

                          height: 18,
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
                              Text(controller.activeCount.toString(),
                                style: TextStyle(
                                    color: CommonColors.green,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold
                                ),),
                              SizedBox(height: 5,),
                              Text("Active",
                                style: TextStyle(
                                    color: CommonColors.yellowColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                ),),
                            ],
                          ),
                        ),
                      ]
                  ),
                ),


              ),
              SizedBox(height: 8,),
              Align(
                alignment: Alignment.center,
                child: Text("My Team List",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: CommonColors.yellowColor
                ),),
              ),
              SizedBox(height: 8,),
              Expanded(
                child:Container(
                  padding: EdgeInsets.only(left: 15,right: 15,bottom: 10),
                  decoration: BoxDecoration(
                      color: CommonColors.greyColor,
                      borderRadius: BorderRadius.circular(10)
                  ),

                    child: controller.isListLoading.isTrue  ? Center(
                        child: CircularProgressIndicator(
                          color: CommonColors.yellowColor,
                        )
                    ):controller.referralList.isEmpty ?
                    Center(
                      child: Text(
                        "No Team found..",
                        style: TextStyle(
                            color: CommonColors.yellowColor.withOpacity(.6),
                            fontSize: 24,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ):ListView.separated(
                      padding: EdgeInsets.only(top: 10),
                      itemCount: controller.referralList.length,
                      itemBuilder: (context, index) {
                        return productInformationCell(index);
                      },
                      separatorBuilder: (context, index) {
                        return Divider(thickness: 1,color: Colors.white.withOpacity(0.8),);
                      },
                    )



              ),
              // Container(
              //   padding: EdgeInsets.only(left: 15,right: 15,bottom: 10),
              //   decoration: BoxDecoration(
              //       color: CommonColors.greyColor,
              //       borderRadius: BorderRadius.circular(10)
              //   ),
              //
              //   child: Column(
              //     children: [
              //       // SizedBox(height: 20,),
              //       // Row(
              //       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       //   children: [
              //       //     Text("Sr.No",style: yellowText(16),),
              //       //     Text("Name Of Business",style: yellowText(16),),
              //       //     Text("Sr.No",style: TextStyle(
              //       //       color: Colors.transparent,
              //       //       fontSize: 16,
              //       //
              //       //     ),),
              //       //   ],
              //       // ),
              //       // Divider(color: Colors.yellow[800],thickness: 3,),
              //
              //       SizedBox(height: 15,),
              //       Expanded(
              //         flex: 100,
              //
              //         child: controller.isListLoading.isFalse  ? Center(
              //           child: CircularProgressIndicator(
              //             color: CommonColors.yellowColor,
              //           )
              //         ):controller.referralList.isEmpty ?
              //             Center(
              //               child: Text(
              //                 "No Team found..",
              //                 style: TextStyle(
              //                   color: CommonColors.yellowColor,
              //                   fontSize: 24,
              //                   fontWeight: FontWeight.bold
              //                 ),
              //               ),
              //             ):ListView.separated(
              //           itemCount: controller.referralList.length,
              //           itemBuilder: (context, index) {
              //             return productInformationCell(index);
              //           },
              //           separatorBuilder: (context, index) {
              //             return Divider(thickness: 2,color: Colors.white.withOpacity(0.6),);
              //           },
              //         ),
              //       ),
              //
              //
              //     ],
              //   ),
              // )
              )
            ],
          ),
        ),
      )),
    );
  }

  Widget productInformationCell(int index){
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: CommonColors.yellowColor.withOpacity(.15),
      ),

      child: Column(
        children: [
          SizedBox(height: 5,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Name : ",style: yellowText(18),),
                Row(
                  children: [
                    Text("${controller.referralList[index].name}",style: whiteText(18),),
                    SizedBox(width: 10,),
                    // Image.asset("assets/images/up_arrow.png",height: 18,color: Colors.green,),
                  ],
                )
              ],

            ),
          ),
          SizedBox(height: 5,),

          Container(


            height: 110,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.black,
            ),
            width: MediaQuery.of(context).size.width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text("Status : ",style: yellowText(16),),
                    SizedBox(width: 10,),
                    controller.referralList[index].isActive ?? false ?
                     Text("Active",style: TextStyle(
                        color: CommonColors.green,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)
                      ,):Text("Inactive",style: TextStyle(
                        color: Colors.redAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)
                      ,)
                    ,
                  ],
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text("User Name : ",style: yellowText(14),),
                        //SizedBox(width: 10,),
                        Text("${controller.referralList[index].userName}",style: whiteText(14),),
                      ],
                    ),

                  ],
                ),

                // SizedBox(height: 6,),



                // Row(
                //   children: [
                //     Text("Rank : ",style: yellowText(14),),
                //     SizedBox(width: 10,),
                //     Text("${controller.referralList[index].rank}",style: whiteText(14),),
                //   ],
                // ),
                SizedBox(height: 6,),

                Row(children: [
                  Row(
                    children: [
                      Text("Rank : ",style: yellowText(14),),
                      SizedBox(width: 10,),
                      Text("${controller.referralList[index].rank}",style: whiteText(14),),
                    ],
                  ),
                  // Row(
                  //   children: [
                  //     Text("Date",style: blurredyellowText(14),),
                  //     SizedBox(width: 10,),
                  //     Text("${controller.referralList[index].totalTeam}",style: blurredwhiteText(14),),
                  //   ],
                  // ),
                  SizedBox(width: 40,),
                  Row(
                    children: [
                      Text("Total Team",style: yellowText(14),),
                      SizedBox(width: 10,),
                      Text("${controller.referralList[index].totalTeam}",style: whiteText(14),),
                    ],
                  ),
                ],)

              ],
            ),

          )
        ],
      ),
    );
  }
  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle blurredwhiteText(double size) {
    return TextStyle(
        color: Colors.white.withOpacity(0.7),
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle blurredyellowText(double size) {
    return TextStyle(
        color: Colors.yellow[800]?.withOpacity(0.7),
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle yellowText(double size) {
    return TextStyle(
        color: Colors.yellow[800],
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  Widget searchBox(){
    return Container(
      width: MediaQuery.of(context).size.width* 0.6,
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white.withOpacity(0.6),
          width: 2.0,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
                decoration: InputDecoration(
                    hintText: 'Search...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                        fontWeight: FontWeight.bold)
                ),
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)
            ),

          ),



          IconButton(
            icon: Icon(Icons.search,color: Colors.white,),
            onPressed: () {
              // Implement your search functionality here
            },
          ),
        ],
      ),
    );
  }
}
