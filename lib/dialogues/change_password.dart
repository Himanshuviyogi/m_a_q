import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:get/get.dart';

import '../utils/common_colors.dart';
import '../utils/utility.dart';
class ChangePasswordDialoge extends StatefulWidget {
  const ChangePasswordDialoge({Key? key}) : super(key: key);

  @override
  State<ChangePasswordDialoge> createState() => _ChangePasswordDialogeState();
}

class _ChangePasswordDialogeState extends State<ChangePasswordDialoge> {

  LoginController controller = Get.put(LoginController());
  final changeKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return   Obx(() => Container(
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

                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.all(10.0),
                        child: const Text(
                            "Change Password",
                            style:TextStyle(
                                fontSize: 26.0,
                                color: Colors.white,
                                fontWeight: FontWeight.bold

                            )),
                      )//
                  ),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child:TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (controller.dialogPasswordController.text.isEmpty) {
                            return 'Password is required';
                          }
                          return Utility.validatePasswordd(controller.dialogPasswordController.text);
                        },
                        style:const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                        controller: controller.dialogPasswordController,
                        obscureText:controller.obsecureDialoguetext.value,
                        decoration:  InputDecoration(
                          labelText: "Password",
                          labelStyle: TextStyle(
                              color: Colors.white.withOpacity(.5),
                              fontWeight: FontWeight.bold
                          ),

                          suffixIcon:  IconButton(
                              onPressed: () {
                                print(controller.obsecureDialoguetext.value);

                                controller.obsecureDialoguetext.value =
                                !controller.obsecureDialoguetext.value;
                              },
                              icon: Icon(controller.obsecureDialoguetext.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility)),

                          prefixIcon: Icon(Icons.lock,color: Colors.grey.shade500,),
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child:TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (controller.dialogPasswordController.text !=controller.dialogConfirmPasswordController.text ) {
                            return 'Password is not matching';
                          }
                        },
                        style:const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                        controller: controller.dialogConfirmPasswordController,
                        obscureText:controller.obsecureDialoguetext.value,
                        decoration:  InputDecoration(
                          labelText: "Confirm Password",
                          labelStyle: TextStyle(
                              color: Colors.white.withOpacity(.5),
                              fontWeight: FontWeight.bold
                          ),

                          suffixIcon:  IconButton(
                              onPressed: () {
                                print(controller.obsecureDialoguetext.value);

                                controller.obsecureDialoguetext.value =
                                !controller.obsecureDialoguetext.value;
                              },
                              icon: Icon(controller.obsecureDialoguetext.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility)),

                          prefixIcon: Icon(Icons.lock,color: Colors.grey.shade500,),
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
                            controller.changePassword(context);
                          }

                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            fixedSize: Size(140, 50)

                        ),
                        child:  controller.isChangingPassword.value == false ? const Text(
                          "submit",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,

                          ),
                        ) : Center(
                            child: CircularProgressIndicator())),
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
    ));

  }
}
