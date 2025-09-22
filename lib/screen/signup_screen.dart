import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:m_a_q/controllers/sign_up_controller.dart';
import 'package:get/get.dart';
import 'package:m_a_q/utils/common_colors.dart';
import 'package:m_a_q/utils/utility.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  SignUpController controller = Get.put(SignUpController());
  final form2 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(


        backgroundColor: Colors.black,
        body: Obx(
                () => SafeArea(
                child: SingleChildScrollView(
                  child:Padding(

                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Align(
                          alignment: Alignment.center,
                          child: Container(
                              height: 80,
                              child: Image.asset("assets/images/maq.png")),
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        Text(
                          "Sign Up",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 26
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Form(
                          key: form2,
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                //Name field.....
                                TextFormField(
                                    keyboardType: TextInputType.text,
                                    controller: controller.nameController,
                                    validator: (value) {
                                      if (controller.nameController.text.isEmpty) {
                                        return 'Name is required';
                                      }
                                    },
                                    style:const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                    decoration:  InputDecoration(
                                      labelText: "Name",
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
                                      prefixIcon: Icon(Icons.person,color: Colors.grey.shade500,),
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1, //<-- SEE HERE
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                    )
                                ),
                                //Email field........
                                TextFormField(
                                    keyboardType: TextInputType.emailAddress,
                                    controller: controller.emailController,
                                    validator: (value) {
                                      if (controller.emailController.text.isEmpty) {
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
                                TextFormField(
                                    keyboardType: TextInputType.text,
                                    controller: controller.userNameController,
                                    validator: (value) {
                                      if (controller.userNameController.text.isEmpty) {
                                        return 'Username is required';
                                      }
                                    },
                                    style:const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                    decoration:  InputDecoration(
                                      labelText: "User Name",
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
                                      prefixIcon: Icon(Icons.person,color: Colors.grey.shade500,),
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          width: 1, //<-- SEE HERE
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                    )
                                ),

                                //Password field....
                                TextFormField(
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (controller.passController.text.isEmpty) {
                                        return 'Password is required';
                                      }
                                      return Utility.validatePasswordd(controller.passController.text);
                                    },
                                    style:const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                    controller: controller.passController,
                                    obscureText: controller.obsecuretext.value,
                                    decoration:  InputDecoration(
                                      labelText: "Password",
                                      labelStyle: TextStyle(
                                          color: Colors.white.withOpacity(.5),
                                          fontWeight: FontWeight.bold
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

                                //Confirm Password field....
                                TextFormField(
                                    keyboardType: TextInputType.text,
                                    validator: (value) {

                                      if (controller.passController.text.trim() != controller.confrimPassController.text.trim()) {
                                        return 'Password is not matching !';
                                      }
                                    },
                                    style:const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                    controller: controller.confrimPassController,
                                    obscureText: controller.obsecuretext.value,
                                    decoration:  InputDecoration(
                                      labelText: "Confirm Password",
                                      labelStyle: TextStyle(
                                          color: Colors.white.withOpacity(.5),
                                          fontWeight: FontWeight.bold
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
                                Stack(
                                  children: [
                                    TextFormField(
                                        keyboardType: TextInputType.text,
                                        // validator: (value) {
                                        //
                                        //   if (controller.passController.text.isEmpty) {
                                        //     return 'Referral id is missing !';
                                        //   }
                                        // },
                                        style:const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold
                                        ),
                                        controller: controller.referralController,
                                        decoration:  InputDecoration(
                                          labelText: "Referral Code",
                                          labelStyle: TextStyle(
                                              color: Colors.white.withOpacity(.5),
                                              fontWeight: FontWeight.bold
                                          ),



                                          prefixIcon: Icon(Icons.phone_android_sharp,color: Colors.grey.shade500,),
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
                                        )
                                    ),
                                    Visibility(
                                      visible: controller.toShowCheck.isTrue,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 8.0),
                                          child: ElevatedButton(
                                              onPressed: (){
                                                controller.checkReferral();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor: CommonColors.yellowColor,
                                                  fixedSize: const Size(70, 25)

                                              ),
                                              child: const Text(
                                                "Check",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,

                                                ),
                                              )
                                          ),
                                        ),
                                      ),
                                    ),
                                    Visibility(
                                      visible: controller.isReferralValid.isTrue ,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 8.0),
                                          child: ElevatedButton(
                                              onPressed: (){
                                                //controller.checkReferral();
                                              },
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor: CommonColors.green,
                                                  fixedSize: const Size(70, 25)

                                              ),
                                              child: Icon(Icons.done)
                                          ),
                                        ),
                                      ),
                                    ),

                                  ]

                                ),
                                const SizedBox(height: 8,width: 8,),
                                // Row(
                                //   children: [
                                //     Text(
                                //       "Please enter refferal code ",
                                //       style: TextStyle(
                                //         color: Colors.yellowAccent.withOpacity(0.6),
                                //         fontSize: 12,
                                //         fontWeight: FontWeight.bold,
                                //       ),
                                //     ),
                                //     InkWell(
                                //       onTap: (){
                                //         controller.referralController.text = "c145AoRg21638015";
                                //       },
                                //       child: Text(
                                //         "c145AoRg21638015 ",
                                //         style: TextStyle(
                                //           color: Colors.green,
                                //           fontSize: 14,
                                //           fontWeight: FontWeight.bold,
                                //         ),
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                // SizedBox(
                                //   height: 10,
                                // ),
                                // Align(
                                //   alignment: Alignment.centerRight,
                                //   child: GestureDetector(
                                //     onTap: controller.showForgetDialog(context),
                                //     child: Text(
                                //       "Forget Password ?",
                                //       style: TextStyle(
                                //           color: Colors.white.withOpacity(0.9),
                                //           fontWeight: FontWeight.bold,
                                //           fontSize: 16
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                // Text(
                                //   "in case of unavailability",
                                //   style: TextStyle(
                                //     color: Colors.yellowAccent.withOpacity(0.6),
                                //     fontSize: 12,
                                //     fontWeight: FontWeight.bold,
                                //   ),
                                // ),

                                const SizedBox(height: 20,),

                                Align(
                                  alignment: Alignment.center,
                                  child: ElevatedButton(
                                      onPressed: (){
                                        if(controller.isReferralValid.isFalse){
                                          return;
                                        }
                                        if(form2.currentState!.validate()){
                                          controller.signup();
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor:controller.isReferralValid.isFalse ? Colors.white: Colors.pink[900],
                                          fixedSize: const Size(140, 50)

                                      ),
                                      child:  Text(
                                        "Sign Up",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: controller.isReferralValid.isFalse ? Colors.black.withOpacity(.5): Colors.white,

                                        ),
                                      )),
                                ),
                                const SizedBox(height: 20,),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    const Text(
                                      "Already have an account?",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: controller.login,
                                      child: Text(
                                        " Login",
                                        style: TextStyle(
                                          color: Colors.purple[800],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],

                                ),

                                // SizedBox(height: 20,),
                                //
                                // Row(
                                //   mainAxisSize: MainAxisSize.max,
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   children: [
                                //     Container(
                                //         width: 120,
                                //         child: Divider(color: Colors.yellow.withOpacity(0.6),thickness: 1,)
                                //     ),
                                //     const Padding(
                                //       padding: EdgeInsets.symmetric(horizontal: 5),
                                //       child: Text(
                                //         "OR",
                                //         style: TextStyle(
                                //           color: Colors.white,
                                //           fontWeight: FontWeight.bold,
                                //           fontSize: 16,
                                //         ),
                                //       ),
                                //     ),
                                //     Container(
                                //         width: 120,
                                //         child: Divider(color: Colors.yellow.withOpacity(0.6),thickness: 1,)
                                //     ),
                                //   ],
                                // ),
                                //
                                // SizedBox(height: 25,),

                                // Align(
                                //   alignment: Alignment.center,
                                //   child: Container(
                                //     width: 250,
                                //     child: OutlinedButton(
                                //         onPressed: controller.googeSignUp,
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

  Widget _commonPadding() {
    return const Padding(padding: EdgeInsets.symmetric(vertical: 10));
  }
}


