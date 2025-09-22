import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:m_a_q/controllers/security_controller.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:get/get.dart';
class SecurityOtpScreen extends StatefulWidget {
  const SecurityOtpScreen({Key? key}) : super(key: key);

  @override
  State<SecurityOtpScreen> createState() => _SecurityOtpScreenState();
}

class _SecurityOtpScreenState extends State<SecurityOtpScreen> {
  SecurityPageController controller = Get.put(SecurityPageController());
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
                        "OTP VERIFICATION",
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 26.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),
              const SizedBox(height: 10,),
              const Align(

                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                        "An otp has been sent to your registered email address",
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 14.0,
                            color: Colors.green,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),

              SizedBox(height: 10,),
              const Align(

                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
                    child: Text(
                        "Please enter OTP to verify",
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            fontSize: 16.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold

                        )),
                  )//
              ),
              Column(
                children: [

                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, top: 5.0, bottom: 10.0, right: 10.0),
                    child: PinCodeTextField(
                      autofocus: true,
                      controller: controller.otpController,
                      hideCharacter: false,
                      pinBoxColor: Colors.transparent,
                      highlight: true,
                      pinBoxBorderWidth: 0.5,
                      defaultBorderColor: Colors.deepPurple,
                      pinBoxRadius: 10,

                      keyboardType: TextInputType.number,
                      maskCharacter: '*',
                      maxLength: 6,
                      pinBoxWidth: MediaQuery.of(context).size.width/8,
                      pinBoxHeight: MediaQuery.of(context).size.width/8,
                      pinBoxDecoration:
                      ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                      pinTextStyle:
                      TextStyle(fontSize: 22.0, color: CommonColors.yellowColor),
                      onTextChanged: (value) {},
                    ),
                  ),


                ],
              ),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.center,
                child: Obx(
                      () => ElevatedButton(
                          onPressed: (){

                            if(controller.otpController.text.length>6){
                              Utility.showCustomSnackBar("Invalid Otp", "Please enter valid otp",duration: const Duration(seconds: 1));
                              return;
                            }

                            controller.setSecurityPassword();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow[800],
                              fixedSize: Size(140, 50)

                          ),
                          child: controller.otpVerifying.value == false ? const Text(
                            "submit",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,

                            ),
                          ) : const Center(
                              child: CircularProgressIndicator())
                      ) ),
              ),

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
