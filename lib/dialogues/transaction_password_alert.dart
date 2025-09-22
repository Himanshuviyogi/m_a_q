import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/withdrawak_controller.dart';
import 'package:m_a_q/screen/security_screen.dart';

import '../utils/common_colors.dart';
import '../utils/utility.dart';
class TransactionPasswordAlert extends StatefulWidget {
  const TransactionPasswordAlert({Key? key}) : super(key: key);

  @override
  State<TransactionPasswordAlert> createState() => _TransactionPasswordAlertState();
}

class _TransactionPasswordAlertState extends State<TransactionPasswordAlert> {

  WithdrawalController controller = Get.put(WithdrawalController());
  final changeKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return   Container(
      padding: EdgeInsets.only(bottom: 10),



      child: Stack(
        children: <Widget>[
          Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.only(
                top: 18.0,
                bottom: 20
            ),
            margin: const EdgeInsets.only(top: 13.0,right: 8.0),
            decoration: BoxDecoration(
                color: Colors.grey.shade900,
                shape: BoxShape.rectangle,
                border: Border.all(color: Colors.white.withOpacity(.4)),
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 0.0,
                    offset: Offset(0.0, 0.0),
                  ),
                ]),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(
                  height: 15.0,
                ),
                Align(

                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.all(10.0),
                      child: const Text(
                          "Transaction Password is not saved",
                          textAlign: TextAlign.center,
                          style:TextStyle(
                              fontSize: 20.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold

                          )),
                    )//
                ),
                // SizedBox(height: 10,),


                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child:TextFormField(
                //       keyboardType: TextInputType.emailAddress,
                //       validator: (value) {
                //         if (controller.dialogPasswordController.text.isEmpty) {
                //           return 'Password is required';
                //         }
                //         return Utility.validatePasswordd(controller.dialogPasswordController.text);
                //       },
                //       style:const TextStyle(
                //           color: Colors.white,
                //           fontWeight: FontWeight.bold
                //       ),
                //       controller: controller.dialogPasswordController,
                //       obscureText:controller.obsecureDialoguetext.value,
                //       decoration:  InputDecoration(
                //         labelText: "Transaction Password",
                //         labelStyle: TextStyle(
                //             color: Colors.white.withOpacity(.5),
                //             fontWeight: FontWeight.bold
                //         ),
                //
                //         suffixIcon:  IconButton(
                //             onPressed: () {
                //               print(controller.obsecureDialoguetext.value);
                //
                //               controller.obsecureDialoguetext.value =
                //               !controller.obsecureDialoguetext.value;
                //             },
                //             icon: Icon(controller.obsecureDialoguetext.value
                //                 ? Icons.visibility_off_outlined
                //                 : Icons.visibility)),
                //
                //         prefixIcon: Icon(Icons.lock,color: Colors.grey.shade500,),
                //         enabledBorder: UnderlineInputBorder(
                //           borderSide: BorderSide(
                //             width: 1, //<-- SEE HERE
                //             color: Colors.grey.shade500,
                //           ),
                //         ),
                //         focusedBorder: UnderlineInputBorder(
                //           borderSide: BorderSide(
                //             width: 1, //<-- SEE HERE
                //             color: Colors.yellow.shade500,
                //
                //           ),
                //         ),
                //       )),
                // ),

                const SizedBox(height: 18.0),
                Align(
                  alignment: Alignment.center,
                  child: ElevatedButton(
                      onPressed: (){
                        Get.back();
                        Get.to(SecurityScreen())?.then((value) => controller.getWithdrawHistory());

                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          fixedSize: Size(160, 50)

                      ),
                      child:  const Text(
                        "Set Password",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,

                        ),
                      ) ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 20,
            top: 20,
            child: GestureDetector(
              onTap: (){
                Navigator.of(context).pop();
              },
              child:  Align(
                alignment: Alignment.topRight,
                child: Icon(Icons.close, color: CommonColors.green),

              ),
            ),
          ),
        ],
      ),
    );

  }
}
