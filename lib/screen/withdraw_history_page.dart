

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/withdrawak_controller.dart';
import '../utils/common.dart';
import '../utils/common_colors.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
class WithdrawHistoryPage extends StatefulWidget {
  const WithdrawHistoryPage({Key? key}) : super(key: key);

  @override
  State<WithdrawHistoryPage> createState() => _WithdrawHistoryPageState();
}

class _WithdrawHistoryPageState extends State<WithdrawHistoryPage> {
  WithdrawalController controller = Get.put(WithdrawalController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        centerTitle: false,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey[850],
        title: Text(
          "Withdraw",
          style: TextStyle(
              color: Colors.yellowAccent.shade700,
              fontWeight: FontWeight.bold,
              fontSize: 22),
        ),
        // leading: Padding(
        //   padding: EdgeInsets.only(left: 10),
        //   child: IconButton(
        //     onPressed: () {
        //       Get.back();
        //     },
        //     icon: const Icon(Icons.arrow_back_ios),
        //   ),
        // ),
        leadingWidth: 28,
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
            onPressed: () {
              controller.getWithdrawHistory();
              // do something
            },
          ),
          // IconButton(
          //   icon: const Icon(
          //     Icons.menu,
          //     color: Colors.white,
          //   ),
          //   onPressed: () {
          //     // do something
          //   },
          // ),
        ],
      ),
      bottomNavigationBar: Common.bottomNav(0),
      body:Obx(() =>controller.isError.isTrue ? Common.errorData():
      controller.isLoading.value? const Center(child: CircularProgressIndicator()) :  SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(

            children: [
              SizedBox(height: 20,),
              Container(

                padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color:CommonColors.greyColor,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    walletAddress("Wallet Address", controller.mData["withdrawableWalletAddress"] ?? "---"),
                    rankData("Balance Amount","\$ ${controller.mData["totalBalanceAmount"].toStringAsFixed(2)}"),
                    rankData("Withdraw Amount","\$ ${controller.mData["totalWithdraw"].toStringAsFixed(2)}"),
                    rankData("Total Earning","\$ ${controller.mData["totalIncentive"].toStringAsFixed(2)}"),


                    // withDrawBox(),
                    const SizedBox(height: 10,),
                    controller.mData["isWalletAddressSet"] == true ? ElevatedButton(
                        onPressed: (){
                          //Get.to(SignupScreen);
                          controller.withDraw();
                        },
                        style: ElevatedButton.styleFrom(

                            backgroundColor: CommonColors.yellowColor,
                            fixedSize: Size(140, 50)

                        ),

                        child: Text(
                          "Withdraw",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.white

                          ),
                        )) :
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                                onPressed: (){
                                  //Get.to(SignupScreen);
                                  controller.withDraw();
                                },
                                style: ElevatedButton.styleFrom(

                                    backgroundColor: CommonColors.yellowColor,
                                    fixedSize: Size(120, 40)

                                ),

                                child: const Text(
                                  "Withdraw",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Colors.white

                                  ),
                                )),
                            const SizedBox(width: 10,),
                            Visibility(
                              //visible: true,
                              visible: (controller.mData["isTransactionPasswordSet"] == true && controller.mData["isWalletAddressSet"] == true)?false :true,
                              child: ElevatedButton(
                                  onPressed: (){
                                    //Get.to(SignupScreen);
                                    controller.setData();
                                  },
                                  style: ElevatedButton.styleFrom(

                                      backgroundColor: CommonColors.yellowColor,
                                      fixedSize: Size(140, 40)

                                  ),

                                  child: Text(
                                    controller.mData["isTransactionPasswordSet"] == false ?"Setup Wallet":"Setup Wallet",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: Colors.white

                                    ),
                                  )),
                            ),
                          ],
                        ),

                    SizedBox(height: 10,),
                    Align(
                      alignment: Alignment.centerLeft,
                        child: Text("Notes*",style: whiteText(18),)),
                    SizedBox(height: 6,),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text("* You are permitted to make one withdrawal within a 24-hour",style: TextStyle(
                            color: Colors.white.withOpacity(.7),
                            fontSize: 16
                        ),)),
                    SizedBox(height: 6,),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text("* Transaction Charges - Approx 1 USDT",style: TextStyle(
                          color: Colors.white.withOpacity(.7),
                          fontSize: 16
                        ),)),
                    SizedBox(height: 6,),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text("* To set the transaction password go to  - - Dashboard >> Security",style: TextStyle(
                            color: Colors.white.withOpacity(.7),
                            fontSize: 16
                        ),)),
                    SizedBox(height: 10,),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Text("Withdraw History", style: whiteText(24),),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Sort ",
                          style: whiteText(16),
                        ),
                        Icon(
                          Icons.sort,
                          color: Colors.green,
                        )
                      ],
                    ),
                    Visibility(
                      visible: false,
                        child: searchBox())
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                decoration: BoxDecoration(
                    color: CommonColors.greyColor,
                    borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(children: [
                          Text("Withdraw",style: yellowText(13),),
                          Text("Amount",style: yellowText(13),)
                        ]),
                        Column(children: [
                          Text("Remaining",style: yellowText(13),),
                          Text("Amount",style: yellowText(13),)
                        ]),
                        Text("Date        ",style: yellowText(13),),




                      ],
                    ),
                    Divider(color: Colors.yellow[800],thickness: 2,),

                    SizedBox(height: 6,),
                    Container(
                      height: 180,
                      child:controller.withdrawHistory.isEmpty ?
                      Center(child: Text("No data found..",style: TextStyle(
                      color: CommonColors.yellowColor.withOpacity(.6),
                          fontSize: 18,
                          fontWeight: FontWeight.bold),))
                          : ListView.separated(
                        itemCount: controller.withdrawHistory.length,
                        itemBuilder: (context, index) {
                          return commissionHisCell(index);
                        },
                        separatorBuilder: (context, index) {
                          return Divider(thickness: 2,color: Colors.white.withOpacity(0.6),);
                        },
                      ),
                    ),


                  ],
                ),
              )

            ],
          ),
        ),
      ),
    ));
  }

  Widget withDrawalCell(String name,String image ,int value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Container(

        height: 100,
        width: MediaQuery.of(context).size.width,

        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: CommonColors.greyColor,
            borderRadius: BorderRadius.circular(8)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: yellowText(16),
                ),
                SizedBox(height: 8,),
                Text(
                  value.toString(),
                  style: whiteText(32),
                ),

              ],
            ),
            Image.asset(image,height: 60,)
          ],
        ),
      ),
    );
  }

  Widget walletAddress(String name ,String value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 5),
      child:Stack(
        children: <Widget>[
          Container(

            height: 90,
            width: MediaQuery.of(context).size.width,

            padding: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withOpacity(.6))
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: yellowText(18),
                ),
                SizedBox(height: 8,),
                Text(
                  value.toString(),
                  style: whiteText(10),
                ),

              ],
            ),
          ),
          Visibility(
            visible: value == "---" ?false:true,
            child: Positioned(
              right: 16,
              top: 16,
              child: GestureDetector(
                onTap: () async {
                  if(value == "---")return;
                  await Clipboard.setData(ClipboardData(text: value));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Center(child: Text("Wallet address Copied")),backgroundColor: CommonColors.yellowColor,duration: Duration(milliseconds: 500),));

                },
                child:  Align(
                  alignment: Alignment.topRight,


                  child: Icon(Icons.copy, color: CommonColors.green,size: 26,),

                ),
              ),
            ),
          ),
        ])

    );
  }
  Widget rankData(String name ,String value){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 5),
      child: Container(

        height: 90,
        width: MediaQuery.of(context).size.width,

        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(.6))
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              name,
              style: yellowText(18),
            ),
            SizedBox(height: 8,),
            Text(
              value.toString(),
              style: whiteText(20),
            ),

          ],
        ),
      ),
    );
  }

  //{totalIncentive: 20.500000000000007,
  // totalWithdraw: 21.500000000000007,
  // totalBalanceAmount: 21,
  // withdrawableWalletAddress: 0xC1FC9a292032530dC062b35dAD4E8141286a5Ca0,
  // isWalletAddressSet: true,
  // isTransactionPasswordSet: true,
  // count: 1, totalPagesCount: 1,
  // message: Date found,
  // data: {result: [{withdrawHistoryId: 1, userId: 1324, name: null, userName: Test1,
  // walletAddress: 0xC1FC9a292032530dC062b35dAD4E8141286a5Ca0,
  // amount: 21.500000000000007, remainingAmount: 0, date: 27/09/2023,
  // status: APPROVED, transactionHash: 0xab73ea03770eac7ad50d74d4ab4c4a65c0ed34c0cef678354c692cc35c5f03eb,
  // isPending: false}]}}

  Widget commissionHisCell(int index){
    return Container(
        padding: EdgeInsets.only(left: 2,right: 10,top: 10,bottom: 10),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [



              Column(children: [
                Text("${controller.withdrawHistory[index].amount} USDT",style: whiteText(13),),
                Text("${controller.withdrawHistory[index].status}",
                  style: controller.withdrawHistory[index].status == "Pending"?commonText(Colors.red):commonText(CommonColors.green)),
              ],),

              Text("${controller.withdrawHistory[index].remainingAmount} USDT",style: whiteText(13),),
              Text("${controller.withdrawHistory[index].dateTime}",style: whiteText(13),),

            ]
        ));
  }
  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }

  TextStyle commonText(Color color) {
    return TextStyle(
        color: color,
        fontSize: 13,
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
                style: const TextStyle(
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
  Widget withDrawBox(){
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
                    hintText: 'Withdraw Amount',
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                        fontWeight: FontWeight.bold)
                ),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)
            ),

          ),


        ],
      ),
    );
  }
}
