import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/wallet_history_controller.dart';
import 'package:m_a_q/utils/utility.dart';

import '../utils/common.dart';
import '../utils/common_colors.dart';
class WalletHistoryPage extends StatefulWidget {
  const WalletHistoryPage({Key? key}) : super(key: key);

  @override
  State<WalletHistoryPage> createState() => _WalletHistoryPageState();
}

class _WalletHistoryPageState extends State<WalletHistoryPage> {

  WalletHistoryController controller = Get.put(WalletHistoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          automaticallyImplyLeading: true,
          backgroundColor: Colors.grey[850],
          title: Text(
            "Wallet History",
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

        body:Obx(() =>controller.isError.isTrue ? Common.errorData():
        controller.isLoading.value? const Center(child: CircularProgressIndicator()) :  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(

              children: [
                SizedBox(height: 40,),
                Container(
                  height: 100,
                  padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color:CommonColors.greyColor,
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text("Balance Amount", style: yellowText(20),),
                      Text("\$${controller.mData?["balanceAmount"] ??"0" } USDT", style: whiteText(20),),

                    ],
                  ),
                ),
                SizedBox(height: 20,),
                // Padding(
                //   padding: const EdgeInsets.only(left: 8.0),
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
                //       Visibility(
                //           visible: false,
                //           child: searchBox())
                //     ],
                //   ),
                // ),
                // SizedBox(height: 10,),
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
                          Text("Date      ",style: yellowText(13),),
                          Text("Amount",style: yellowText(13),),
                          Text("Amount Status",style: yellowText(13),),


                        ],
                      ),
                      Divider(color: Colors.yellow[800],thickness: 2,),

                      SizedBox(height: 6,),
                      Container(
                        height: 350,
                        child:controller.walletHistory.isEmpty ?
                        Center(child: Text("No data found..",style: TextStyle(
                            color: CommonColors.yellowColor.withOpacity(.6),
                            fontSize: 18,
                            fontWeight: FontWeight.bold),))
                            : ListView.separated(
                          itemCount: controller.walletHistory.length,
                          itemBuilder: (context, index) {
                            return commissionHisCell(index);
                          },
                          separatorBuilder: (context, index) {
                            return Divider(thickness: 1,color: Colors.yellow.withOpacity(0.6),);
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

  Widget commissionHisCell(int index){
    return Container(
        padding: EdgeInsets.only(left: 2,right: 10,top: 10,bottom: 10),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [


              Text(controller.getTransnactionDate(index),style: whiteText(13),),
              Column(children: [
                Text("${controller.walletHistory[index].amount} USDT",style: whiteText(13),),
                Text("${controller.walletHistory[index].status}",style: commonText(Colors.white.withOpacity(.6)),)
              ],),

              Text("${controller.walletHistory[index].amountStatus}",
                  style: controller.walletHistory[index].amountStatus == "Incentive" || controller.walletHistory[index].amountStatus == "Deposit"?commonText(CommonColors.green):commonText(Colors.red)),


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
