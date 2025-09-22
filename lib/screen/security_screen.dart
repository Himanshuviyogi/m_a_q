import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:m_a_q/controllers/change_email_controller.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/security_controller.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/utils/common_colors.dart';

import '../utils/utility.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({Key? key}) : super(key: key);

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {

  SecurityPageController controller = Get.put(SecurityPageController());
  final form2 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(


        appBar: AppBar(
          backgroundColor: Colors.grey[850],
          title: Image.asset("assets/images/maq.png",height: 30,),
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
          // actions: <Widget>[
          //   IconButton(
          //     icon: const Icon(
          //       Icons.notifications,
          //       color: Colors.white,
          //     ),
          //     onPressed: () {
          //       controller.getReferralHistory();
          //       // do something
          //     },
          //   ),
          //   IconButton(
          //     icon: const Icon(
          //       Icons.menu,
          //       color: Colors.white,
          //     ),
          //     onPressed: () {
          //       // do something
          //     },
          //   ),
          // ],
        ),
    backgroundColor: Colors.black,
    body:  Obx(
            () => SafeArea(
        child: Padding(

          padding: const EdgeInsets.symmetric(
              horizontal: 30, vertical: 30),
          child: Container(
            // height: MediaQuery.of(context).size.height,
            // width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // SizedBox(
                //   height: 80,
                // ),
                // Align(
                //   alignment: Alignment.center,
                //
                //   child: Container(
                //       height: 80,
                //       child: Image.asset("assets/images/maq.png")),
                // ),
                // SizedBox(
                //   height: 60,
                // ),
                const Text(
                  "Transaction Password",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 24
                  ),
                ),
                SizedBox(
                  height: 60,
                ),
                Form(
                  key: form2,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [


                        //Email field........
                        TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (controller.passwordController.text.isEmpty) {
                                return 'Password is required';
                              }
                              return Utility.validatePasswordd(controller.passwordController.text);
                            },
                            style:const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold
                            ),
                            controller: controller.passwordController,
                            obscureText: controller.obsecuretext.value,
                            decoration:  InputDecoration(
                              labelText: "Enter Transaction Password",
                              labelStyle: TextStyle(
                                  color: Colors.white.withOpacity(.5),
                                  fontWeight: FontWeight.bold,
                                fontSize: 14

                              ),

                              suffixIcon:  IconButton(
                                  onPressed: () {
                                    print(controller.obsecuretext.value);

                                    controller.obsecuretext.value =
                                    !controller.obsecuretext.value;
                                  },
                                  icon: Icon(controller.obsecuretext.value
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
                        SizedBox(height: 4,),
                        TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (controller.confirmPasswordController.text.isEmpty) {
                                return 'Password is required';
                              }
                              if(controller.confirmPasswordController.text != controller.passwordController.text){
                                return "Password is not matching";
                              }
                            },
                            style:const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold
                            ),
                            controller: controller.confirmPasswordController,
                            obscureText: controller.obsecuretext.value,
                            decoration:  InputDecoration(
                              labelText: "Confirm Password",
                              labelStyle: TextStyle(
                                  color: Colors.white.withOpacity(.5),
                                  fontWeight: FontWeight.bold
                              ),

                              suffixIcon:  IconButton(
                                  onPressed: () {

                                    controller.obsecuretext.value =
                                    !controller.obsecuretext.value;
                                  },
                                  icon: Icon(controller.obsecuretext.value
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



                        const SizedBox(height: 20,),



                        Align(
                          alignment: Alignment.center,


                          child: ElevatedButton(
                              onPressed: (){
                                if(form2.currentState!.validate()){
                                  controller.sendOtp();
                                }

                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:CommonColors.yellowColor,
                                  fixedSize: Size(140, 50)

                              ),
                              child: const Text(
                                "Submit",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,

                                ),
                              )),
                        ),
                        const SizedBox(height: 20,),

                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   mainAxisSize: MainAxisSize.max,
                        //   children: [
                        //     Text(
                        //       "Have Account?",
                        //       style: TextStyle(
                        //         color: Colors.white,
                        //         fontWeight: FontWeight.bold,
                        //         fontSize: 12,
                        //       ),
                        //     ),
                        //     SizedBox(width: 6,),
                        //     InkWell(
                        //       onTap: (){
                        //         Get.back();
                        //       },
                        //       child: Text(
                        //         " Login",
                        //         style: TextStyle(
                        //           color: Colors.purple[500],
                        //           fontWeight: FontWeight.bold,
                        //           fontSize: 16,
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        //
                        // ),
                        //
                        // SizedBox(height: 20,),



                        //
                        // Align(
                        //   alignment: Alignment.center,
                        //   child: Container(
                        //     width: 250,
                        //     child: OutlinedButton(
                        //         onPressed: controller.googleSignUp,
                        //         style: OutlinedButton.styleFrom(
                        //           shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(26))),
                        //           side: const BorderSide(
                        //             width: 1.0,color: Colors.yellow,
                        //
                        //           ),
                        //
                        //         ),
                        //         child: Container(
                        //           child: Row(
                        //             mainAxisAlignment: MainAxisAlignment.center,
                        //             children: [
                        //               Container(
                        //
                        //
                        //                 child: Image.network(
                        //                     'http://pngimg.com/uploads/google/google_PNG19635.png',
                        //                     fit:BoxFit.cover
                        //                 ),
                        //                 height: 20,
                        //                 width: 20,
                        //                 margin: EdgeInsets.symmetric(horizontal: 10),
                        //               ),
                        //               const Text(
                        //                 "Login with google",
                        //                 style: TextStyle(
                        //                     color: Colors.white,
                        //                     fontWeight: FontWeight.bold,
                        //                     fontSize: 15
                        //                 ),
                        //               )
                        //             ],
                        //           ),
                        //         )),
                        //   ),
                        // )





                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ))));
  }
  //
  // showForgotDialogue(){
  //   Get.dialog(Dialog(
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
  //     elevation: 0.0,
  //     backgroundColor: Colors.transparent,
  //     child: dialogContent(context),
  //   ));
  // }
  //
  // Widget dialogdContent(BuildContext context) {
  //   return Container(
  //
  //
  //
  //     child: Stack(
  //       children: <Widget>[
  //         Container(
  //           width: MediaQuery.of(context).size.width,
  //           padding: const EdgeInsets.only(
  //             top: 18.0,
  //           ),
  //           height: 250,
  //           margin: const EdgeInsets.only(top: 13.0,right: 8.0),
  //           decoration: BoxDecoration(
  //               color: Colors.grey.shade700,
  //               shape: BoxShape.rectangle,
  //               borderRadius: BorderRadius.circular(16.0),
  //               boxShadow: const <BoxShadow>[
  //                 BoxShadow(
  //                   color: Colors.black26,
  //                   blurRadius: 0.0,
  //                   offset: Offset(0.0, 0.0),
  //                 ),
  //               ]),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: <Widget>[
  //               const SizedBox(
  //                 height: 20.0,
  //               ),
  //                Center(
  //                   child: Padding(
  //                     padding: EdgeInsets.all(10.0),
  //                     child: GestureDetector(
  //                       onTap: controller.onSendOtp,
  //                       child: Text(
  //                           "Forget Passwordd",
  //                           style:TextStyle(
  //                               fontSize: 26.0,
  //                               color: Colors.white,
  //                               fontWeight: FontWeight.bold
  //
  //                           )),
  //                     ),
  //                   )//
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //                 child: TextFormField(
  //                     keyboardType: TextInputType.emailAddress,
  //                     controller: controller.dialogEmailController,
  //                     validator: (value) {
  //                       if (controller.dialogEmailController.text.isEmpty) {
  //                         return 'Email is required';
  //                       }
  //                     },
  //                     style:const TextStyle(
  //                         color: Colors.white,
  //                         fontWeight: FontWeight.bold
  //                     ),
  //                     decoration:  InputDecoration(
  //                       labelText: "Email ID",
  //                       labelStyle: TextStyle(
  //                           color: Colors.white.withOpacity(.5),
  //                           fontWeight: FontWeight.bold
  //                       ),
  //                       focusedBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.yellow.shade500,
  //
  //                         ),
  //                       ),
  //                       prefixIcon: Icon(Icons.alternate_email,color: Colors.grey.shade500,),
  //                       enabledBorder: UnderlineInputBorder(
  //                         borderSide: BorderSide(
  //                           width: 1, //<-- SEE HERE
  //                           color: Colors.grey.shade500,
  //                         ),
  //                       ),
  //                     )
  //                 ),
  //               ),
  //               const SizedBox(height: 24.0),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: ElevatedButton(
  //                     onPressed: (){
  //                       Navigator.pop(context);
  //                     },
  //                     style: ElevatedButton.styleFrom(
  //                         backgroundColor: Colors.pink,
  //                         fixedSize: Size(140, 50)
  //
  //                     ),
  //                     child: const Text(
  //                       "Send Otp",
  //                       style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //
  //                       ),
  //                     )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         Positioned(
  //           right: 0.0,
  //           child: GestureDetector(
  //             onTap: (){
  //               Navigator.of(context).pop();
  //             },
  //             child: Align(
  //               alignment: Alignment.topRight,
  //               child: CircleAvatar(
  //                 radius: 14.0,
  //                 backgroundColor: Colors.white,
  //                 child: Icon(Icons.close, color: Colors.green),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _commonPadding() {
    return const Padding(padding: EdgeInsets.symmetric(vertical: 10));
  }
}
