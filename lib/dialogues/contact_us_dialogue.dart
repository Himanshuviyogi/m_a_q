import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/dashboard_controller.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:get/get.dart';
class ContactUsDialog extends StatefulWidget {
  const ContactUsDialog({Key? key}) : super(key: key);

  @override
  State<ContactUsDialog> createState() => _ContactUsDialogState();
}

class _ContactUsDialogState extends State<ContactUsDialog> {
  DashboardController controller = Get.put(DashboardController());
  @override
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
              bottom: 20,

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
            child: Form(
              key: changeKey,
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
                            "Contact Us",
                            style:TextStyle(
                                fontSize: 22.0,
                                color: Colors.white,
                                fontWeight: FontWeight.bold

                            )),
                      )//
                  ),
                  SizedBox(height: 10,),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: controller.subjectController,
                        validator: (value) {
                          if (controller.subjectController.text.isEmpty) {
                            return 'Subject is required';
                          }
                        },
                        maxLines: 4,
                        minLines: 1,
                        style:const TextStyle(
                            color: Colors.white,
                            fontSize: 14,

                            fontWeight: FontWeight.bold
                        ),
                        decoration:  InputDecoration(
                          labelText: "Enter Subject",
                          labelStyle: TextStyle(
                            color: Colors.white.withOpacity(.5),
                            //fontWeight: FontWeight.bold
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1, //<-- SEE HERE
                              color: Colors.yellow.shade500,

                            ),
                          ),
                          prefixIcon: Icon(Icons.message,color: CommonColors.yellowColor,),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1, //<-- SEE HERE
                              color: Colors.grey.shade500,
                            ),
                          ),
                        )
                    ),
                  ),

                  SizedBox(height: 10,),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child:TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (controller.messageController.text.isEmpty) {
                            return 'Password is required';
                          }
                          //return Utility.validatePasswordd(controller.dialogPasswordController.text);
                        },
                        style:const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                        maxLines: 6,
                        minLines: 3,

                        controller: controller.messageController,

                        decoration:  InputDecoration(
                          labelText: "Enter message",
                          labelStyle: TextStyle(
                              color: Colors.white.withOpacity(.5),
                              fontWeight: FontWeight.bold
                          ),


                          prefixIcon: Icon(Icons.send,color: CommonColors.yellowColor,),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1, //<-- SEE HERE
                              color: Colors.grey.shade500,
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1, //<-- SEE HERE
                              color: Colors.yellow.shade500,

                            ),
                          ),
                        )),
                  ),

                  const SizedBox(height: 24.0),
                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton(
                        onPressed: (){
                          if(changeKey.currentState?.validate() ==true){
                            controller.contactUs(context);
                          }

                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            fixedSize: Size(140, 50)

                        ),
                        child:  Text(
                          "submit",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,

                          ),
                        ) ),
                  ),
                ],
              ),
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
