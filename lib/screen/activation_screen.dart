import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/activation_controller.dart';
import 'package:m_a_q/screen/wallet_history_screen.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../utils/common.dart';

class ActivationPage extends StatefulWidget {
  const ActivationPage({Key? key}) : super(key: key);

  @override
  State<ActivationPage> createState() => _ActivationPageState();
}

class _ActivationPageState extends State<ActivationPage> {
  ActivationController controller =Get.put(ActivationController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.grey[850],
          title: Text(
            "Activation",
            style: TextStyle(
                color: Colors.yellowAccent.shade700,
                fontWeight: FontWeight.bold,
                fontSize: 24),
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
            Obx(() =>controller.isError.isFalse ? IconButton(
              icon: const Icon(
                Icons.notifications,
                color: Colors.white,
              ),
              onPressed: () {

                //controller.getDashboardData();
                // do something
              },
            ):  IconButton(
              icon:  Icon(
                Icons.refresh,
                color: CommonColors.yellowColor,
              ),
              onPressed: () {

                controller.getActivationData();
                // do something
              },
            )),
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

    body:Obx(() => controller.isError.isTrue ? Common.errorData():
    controller.isLoading.value? const Center(child: CircularProgressIndicator()) :  SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 25,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: CommonColors.greyColor,
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
//                       Align(
//
//                         alignment: Alignment.centerRight,
//
//                         child: Padding(
//                           padding: const EdgeInsets.only(top: 10.0,right: 14),
//                           child: ElevatedButton(
//                               onPressed: (){
// Get.to(()=>WalletHistoryPage());
//                               },
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: CommonColors.yellowColor,
//                                   fixedSize: Size(160, 50)
//
//                               ),
//                               child: Text(
//                                 "Wallet history",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//
//                                 ),
//                               )),
//                         ),
//                       ),
                      SizedBox(
                        height: 20,
                      ),
                      Text("Wallet Address",style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22
                      ),),
                      SizedBox(
                        height: 8,
                      ),

                      QrImageView(
                        data: controller.controllerr.text,
                        size: 90,
                        foregroundColor: Colors.white,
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
                              fontSize: 12),

                          decoration: InputDecoration(

                            suffixIcon: IconButton(onPressed: () async {
                              await Clipboard.setData(ClipboardData(text: controller.controllerr.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Center(child: const Text("Wallet address Copied")),
                                    backgroundColor: CommonColors.yellowColor,
                                    duration: Duration(milliseconds: 500),));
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
                    SizedBox(height: 6,),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 10),
                      child: Container(

                        height: 60,

                        padding: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                            color: CommonColors.greyColor,
                            borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withOpacity(.4)
                          )
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Balance Amount",
                                  style: yellowText(14),
                                ),
                                SizedBox(height: 8,),
                                Text(
                                   "${controller.balance ?? "0.00"} USDT",
                                  style: whiteText(18),
                                ),

                              ],
                            ),
                            Image.asset("assets/images/commission_black.png",height: 40,)
                          ],
                        ),
                      ),
                    ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Visibility(
                              visible: controller.isWalletAvailable,
                              child: amountSelection(),
                            ),


                          ],
                        ),
                      ),
                      SizedBox(height: 2,),
                      Visibility(
                        visible: controller.isWalletAvailable,
                        child: GestureDetector(

                          child: Container(
                              width: MediaQuery.of(context).size.width*0.51,
                              height: 45,
                              decoration: BoxDecoration(
                                  color:CommonColors.yellowColor,
                                  borderRadius: BorderRadius.circular(10)
                              ),
                              child: const Center(
                                child: Text(
                                  "Activate",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Colors.white

                                  ),
                                ),
                              )

                          ),
                          onTap: (){
                            controller.activate();
                          },
                        ),
                      ),
                      SizedBox(height: 16,),
                      // Image.asset(
                      //   "assets/images/qr_code.png",
                      //   height: 90,
                      //   width: 90,
                      //   color: Colors.white,
                      // ),


                      // SizedBox(
                      //   height: 8,
                      // ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     Container(
                      //       width: 220,
                      //       child: TextField(
                      //         style: TextStyle(
                      //             color: Colors.white,
                      //             fontWeight: FontWeight.bold,
                      //             fontSize: 16),
                      //         decoration: InputDecoration(
                      //           hintText: "Referral Link",
                      //           hintStyle: TextStyle(
                      //               color: Colors.white.withOpacity(.7),
                      //               fontWeight: FontWeight.bold,
                      //               fontSize: 16),
                      //           enabledBorder: OutlineInputBorder(
                      //             borderSide:
                      //                 BorderSide(width: 3, color: Colors.white),
                      //             //<-- SEE HERE
                      //             borderRadius: BorderRadius.circular(10.0),
                      //           ),
                      //           focusedBorder: OutlineInputBorder(
                      //             borderSide:
                      //                 BorderSide(width: 3, color: Colors.white),
                      //             //<-- SEE HERE
                      //             borderRadius: BorderRadius.circular(10.0),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //     SizedBox(
                      //       width: 10,
                      //     ),
                      //     Container(
                      //       height: 55,
                      //       child: ElevatedButton(
                      //         onPressed: () {},
                      //         style: ElevatedButton.styleFrom(
                      //             backgroundColor: Colors.purple[900]),
                      //         child: Row(
                      //           mainAxisSize: MainAxisSize.min,
                      //           children: [
                      //             Icon(
                      //               // <-- Icon
                      //               Icons.copy,
                      //               size: 24.0,
                      //             ), // <-- Text
                      //             SizedBox(
                      //               width: 5,
                      //             ),
                      //             Text(
                      //               'Copy',
                      //               style: TextStyle(
                      //                   fontWeight: FontWeight.bold,
                      //                   fontSize: 14),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     )
                      //   ],
                      // )
                    ],
                  ),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
                child: Container(
                  height: 240,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: CommonColors.greyColor,
                      borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Text("Precaution",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              color: Colors.white)),
                      SizedBox(
                        height: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("1. ", style: commonStyle()),
                                Container(
                                  width: MediaQuery.of(context).size.width * .8,
                                  child: Text(
                                      "Please do not deposit any non-USDT assets to the address above.",
                                      style: commonStyle(),
                                      maxLines: 2),
                                ),
                              ],
                            ),
                            _commonPadding(),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "2. ",
                                  style: commonStyle(),
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width * .8,
                                  child: Text(
                                      "Ensure you use BEP20 to deposit or assets might be lost.",
                                      style: commonStyle(),
                                      maxLines: 2),
                                ),
                              ],
                            ),

                            // Text("2. Redeem up to 50% of your total loyalty points in a single transaction.",
                            //     style:
                            //     CommonTextStyles.textStyle_product_small_title_two,
                            //     maxLines: 2),
                            _commonPadding(),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("3. ", style: commonStyle()),
                                Container(
                                  width: MediaQuery.of(context).size.width * .8,
                                  child: Text(
                                      "The deposit may take a short while to arrive.",
                                      style: commonStyle(),
                                      maxLines: 2),
                                ),
                              ],
                            ),
                            _commonPadding(),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("4. ", style: commonStyle()),
                                Container(
                                  width: MediaQuery.of(context).size.width * .8,
                                  child: Text(
                                      "Funds may not be withdrawn from inactive accounts.",
                                      style: commonStyle(),
                                      maxLines: 2),
                                ),
                              ],
                            ),
                            // Text("3. If you use a discount, loyalty points redemption is not applicable.",
                            //     style:
                            //     CommonTextStyles.textStyle_product_small_title_two),
                            // _commonPadding(),
                            // Text("4. on discount dresses loyalty point not redeem.",
                            //     style:
                            //     CommonTextStyles.textStyle_product_small_title_two),
                            // _commonPadding(),
                            // Text("5. Loyalty Points earned in that particular renting.",
                            //     style:
                            //     CommonTextStyles.textStyle_product_small_title_two),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding:
                EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                      color: CommonColors.greyColor,
                      borderRadius: BorderRadius.all(Radius.circular(2))),
                  child: Padding(
                    padding:  EdgeInsets.symmetric(
                        horizontal: 5.0, vertical: 5),
                    child: ListView.separated(
                      itemCount: controller.activationListList.length,
                      itemBuilder: (context, index) {
                        return _activationData(true,index);
                      },
                      separatorBuilder: (context, index) {
                        return Divider(thickness: 1,color: Colors.white.withOpacity(0.6),);
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }

  TextStyle yellowText(double size) {
    return TextStyle(
        color: Colors.yellow[800],
        fontSize: size,
        fontWeight: FontWeight.bold);
  }


  Widget _commonPadding() {
    return SizedBox(
      height: 7,
    );
  }


  Widget _activationData(bool visible,int index){
    return Container(
        height: visible? 100: 48,
        width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            SizedBox(height: 10,),

            Row(


              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Activated Amount",
                  style: TextStyle(
                      color: Colors.yellowAccent.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 17),
                ),
                Text(
                  ("\$${controller.activationListList[index].amount ?? 0}"),
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17),
                ),
                // Padding(
                //   padding: EdgeInsets.only(left: 40),
                //   child:Image.asset("assets/images/up_arrow.png",color: Colors.green,height: 20,),
                // )
              ],
            ),
            //Divider(color: Colors.white,thickness: 1,),
            SizedBox(height: 5,),

            Visibility(
                visible: visible,
                child: _activationDetail(context,index))

          ],
        )
    );
  }

  TextStyle whiteText(double size) {
    return TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.bold);
  }
  Widget _activationDetail(BuildContext context,int index){
    return Container(

      margin: EdgeInsets.only(top: 6),
      padding: EdgeInsets.symmetric(horizontal: 4,vertical: 10),
      decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(10)
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,


        children: [
          Column(
            children: [
              Text("Date",style: TextStyle(
                  color: CommonColors.yellowColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ),),
              SizedBox(height: 4,),
              Text(controller.activationListList[index].date ?? "____",style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ))
            ],
          ),
          Column(
            children: [
              Text("Activation Amount",style: TextStyle(
                  color: CommonColors.yellowColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ),),
              SizedBox(height: 4,),
              Text("\$${controller.activationListList[index].totalEarningAmount ?? 0}",style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ))
            ],
          ),
          Column(
            children: [
              Text("Status",style: TextStyle(
                  color: CommonColors.yellowColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ),),
              SizedBox(height: 4,),
              Text(controller.activationListList[index].isActive! ? "Activated": "Inactive",style: TextStyle(
                  color:controller.activationListList[index].isActive! ? Colors.green:Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
              ))
            ],
          ),


        ],
      ),
    );
  }


  Widget selector(){
    return Row(
      children:[
        Text("Activation amount : ",style: whiteText(14),),
        GestureDetector(

          child: Container(
              width: MediaQuery.of(context).size.width*0.22,
              height: 36,
              decoration: BoxDecoration(
                  color: CommonColors.green.withOpacity(.7),
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Center(
                child: Text(
                  "20 USDT",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white

                  ),
                ),
              )

          ),
          onTap: (){
            controller.activate();
          },
        ),
        SizedBox(width: 10,),
        GestureDetector(

          child: Container(
              width: MediaQuery.of(context).size.width*0.22,
              height: 36,
              decoration: BoxDecoration(
                  color: CommonColors.green.withOpacity(.7),
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Center(
                child: Text(
                  "100 USDT",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white

                  ),
                ),
              )

          ),
          onTap: (){
            controller.activate();
          },
        ),
      ] ,
    );
  }

  Widget amountSelection() {
    return Row(
      children: [
        Text("Activation amount : ",style: whiteText(14),),
        Obx(
              () => Radio<String>(
            value: "\$20",
            activeColor: CommonColors.yellowColor,
            
           fillColor: MaterialStateColor.resolveWith((states) => CommonColors.yellowColor),
            groupValue: controller.selectedAmount.value,
            onChanged: (value) {
              print("Value :${value}");
              controller.setSelectedGenders(value!);
            },
          ),
        ),
        Text('\$20',style: whiteText(14),),

        Visibility(
          visible: controller.isEnableActivationAmount,
          child: Obx(
                () => Radio<String>(
              value: "\$100",
                  activeColor: CommonColors.yellowColor,

                  fillColor: MaterialStateColor.resolveWith((states) => CommonColors.yellowColor),
              groupValue: controller.selectedAmount.value,
              onChanged: (value) {
                print("Value :${value}");
                controller.setSelectedGenders(value!);
              },
            ),
          ),
        ),
        Visibility(
          visible: controller.isEnableActivationAmount,
            child: Text('\$100',style: whiteText(14),)),


      ],
    );
  }

  TextStyle commonStyle() {
    return TextStyle(
        color: Colors.white.withOpacity(.7),
        fontSize: 16,
        fontWeight: FontWeight.bold);
  }
}
