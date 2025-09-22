import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:get/get.dart';
class ForgetEmailDialog extends StatefulWidget {
  const ForgetEmailDialog({Key? key}) : super(key: key);

  @override
  State<ForgetEmailDialog> createState() => _ForgetEmailDialogState();
}

class _ForgetEmailDialogState extends State<ForgetEmailDialog> {
  LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.only(
            top: 18.0,
            bottom: 10
          ),
          margin: const EdgeInsets.only(top: 13.0,right: 8.0),
          decoration: BoxDecoration(
              color: Colors.grey.shade700,
              shape: BoxShape.rectangle,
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
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const SizedBox(
                height: 15.0,
              ),
              const Align(

                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                        "FORGOT PASSWORD",
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 26.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.dialogEmailController,
                    validator: (value) {
                      if (controller.dialogEmailController.text.isEmpty) {
                        return 'Email is required';
                      }
                    },
                    style:const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                    ),
                    decoration:  InputDecoration(
                      labelText: "Email ID",
                      labelStyle: TextStyle(
                          color: Colors.white.withOpacity(.5),
                          fontWeight: FontWeight.bold
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 1, //<-- SEE HERE
                          color: Colors.yellow.shade500,

                        ),
                      ),
                      prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 1, //<-- SEE HERE
                          color: Colors.grey.shade500,
                        ),
                      ),
                    )
                ),
              ),
              const SizedBox(height: 24.0),



              Align(
                alignment: Alignment.center,
                child: Obx(
                      () => ElevatedButton(
                          onPressed: (){

                            if(controller.dialogEmailController.text.isEmpty){
                              Utility.showCustomSnackBar("Empty Email !", "Please enter valid email",duration: const Duration(seconds: 1));
                              return;
                            }
                            if(Utility.validateEmail(controller.dialogEmailController.text)==false){
                              Utility.showCustomSnackBar("Invalid Email !", "Please enter valid email",duration: const Duration(seconds: 1));
                              return;
                            }


                            controller.sendOtp();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow[800],
                              fixedSize: Size(140, 50)

                          ),
                          child: controller.isSendingOtp.value == false ? const Text(
                            "Get Otp",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,

                            ),
                          ) : Center(
                              child: CircularProgressIndicator())
                      ) ),
              ),
              // Align(
              //
              //     alignment: Alignment.center,
              //     child: GestureDetector(
              //       onTap: (){
              //         controller.resendOtp();
              //       },
              //       child: Padding(
              //         padding: EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
              //         child: GestureDetector(
              //           onTap:(){
              //             controller.resendOtp();
              //           },
              //
              //           child:  Text(
              //               "Resend Otp",
              //               textAlign: TextAlign.center,
              //               style:TextStyle(
              //                   fontSize: 16.0,
              //                   color: Colors.deepPurple[700],
              //                   fontWeight: FontWeight.bold
              //
              //               )),
              //         ),
              //       ),
              //     )//
              // ),
            ],
          ),
        ),
        Positioned(
          right: 15,
          top: 16,
          child: GestureDetector(
            onTap: (){
              Navigator.of(context).pop();
            },
            child: const Align(
              alignment: Alignment.topRight,


              child: Icon(Icons.close, color: Colors.green),

            ),
          ),
        ),
      ],
    );
  }
}
