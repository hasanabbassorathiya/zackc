// ignore_for_file: file_names, library_private_types_in_public_api, avoid_print, unused_local_variable, use_build_context_synchronously

import 'dart:io';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/screens/Security_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_gallery_saver2/image_gallery_saver2.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../api/api_utils.dart';
import '../api/model/CommonResponse.dart';
import '../api/model/recoverykey.dart';
import '../custom/colors.dart';
import '../New_Modules/Custom Widgets/AlertBox/custom_alert_box.dart';
import '../custom/customappbar.dart';
import '../custom/custombuttons.dart';
import '../custom/screenshot.dart';
import '../widgets/darkcolor.dart';
import '../widgets/theme_model.dart';


class RecoveryKey extends StatefulWidget {
  const RecoveryKey({super.key});


  @override
  _RecoveryKeyState createState() => _RecoveryKeyState();
}

class _RecoveryKeyState extends State<RecoveryKey> {

  bool loading = false;
  ApiUtils apiUtils = ApiUtils();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  late FocusNode firstNameNode;
  ScreenshotController screenshotController = ScreenshotController();
  TextEditingController editingControllerFirstName = TextEditingController();
  String phraseimage="",phraseWord="",code = "";
  bool check = false;
  late ThemeModel viewModel;
  File? screenShotImage;
  @override
  void initState() {
    super.initState();
    firstNameNode = FocusNode();
    loading=true;
    fetchRecoveryKey();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
          statusBarColor:DarkColor.app_background,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light),
    );
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {

          viewModel = model1;
          return  SafeArea(
            child: Scaffold(
              backgroundColor:DarkColor.app_background,
              key: _scaffoldKey,
              appBar: customAppbar("Save Your PassPhrase", context),
              body:Stack(
                children: <Widget>[
                  AbsorbPointer(
                    absorbing: loading,
                    child: Opacity(
                      opacity: loading ? 0.5 : 1.0,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Padding(
                          padding: EdgeInsets.all(15.sp),
                          child: recoveryUI(),
                        ),
                      ),
                    ),
                  ),
                  CustomLoader(isloading: loading)
                ],
              ),
            ),
          );
        },
      ),
    );

  }

  recoveryUI(){
    Color getColor(Set<WidgetState> states) {
      const Set<WidgetState> interactiveStates = <WidgetState>{
        WidgetState.pressed,
        WidgetState.hovered,
        WidgetState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return Colors.blue;
      }
      return DarkColor.buttony;
    }
    return Screenshot(
      controller: screenshotController,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(15.sp),
            decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(15.sp),
                color: DarkColor.filltext),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
              phraseWord.toString(),
              style:  GoogleFonts.lexendDeca(
                   color:  AppColors.white,
                  fontSize: 17.sp),
              textAlign: TextAlign.start,
              ),
            ),
          ),

/*
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Enter $code passphrase",
                style:  GoogleFonts.lexendDeca(
                    color:  DarkColor.white,
                    fontSize: 16.sp),
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                controller:
                editingControllerFirstName,
                focusNode: firstNameNode,
                style: GoogleFonts.lexendDeca(
                  fontSize: 17.sp,
                  color:  DarkColor.lim,
                ),
                keyboardType:
                TextInputType.text,
                onFieldSubmitted: (term) {

                },
                cursorColor: DarkColor.white,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Code field is required';
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return 'Code field is required';
                  }
                  return null;
                },
                decoration: InputDecoration(
                    filled: true,
                    fillColor:  DarkColor.filltext,
                    hintText: "Enter $code passphrase",
                    hintStyle:
                    GoogleFonts.lexendDeca(
                      fontSize: 16.sp,

                      color:
                      AppColors.underline,
                    ),
                    border: const OutlineInputBorder(
                      // width: 0.0 produces a thin "hairline" border
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                      borderSide: BorderSide.none,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 17.sp)),
              ),
            ],
          ),
*/
          SizedBox(
            height: 20.sp,
          ),
          Text(
            "User only when you want to recover your account,when lost you device.",
            style:  GoogleFonts.lexendDeca(
                 color:  DarkColor.text11_color,
                fontWeight: FontWeight.w500,
                fontSize: 15.sp),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 10.sp,
          ),
          Text(
            "NOTE: ever share it to anyone,if forgotten,you'll loose you wallet.",
            style:  GoogleFonts.lexendDeca(
                fontWeight: FontWeight.w500,
                color:  DarkColor.text11_color,
                fontSize: 15.sp),
            textAlign: TextAlign.center,
          ),

          SizedBox(
            height: 20.sp,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 100),
            child: Row(
              children: [
                Checkbox(
                  checkColor: Colors.black,
                  fillColor: WidgetStateProperty.resolveWith(getColor),
                  value: check,
                  onChanged: (bool? value) {
                    setState(() {
                      check = value ?? false;
                    });
                  },
                ),
                Text(
                 "I Accept the deal",
                  style:  GoogleFonts.lexendDeca(
                      fontWeight: FontWeight.w500,
                      color:  DarkColor.text11_color,
                      fontSize: 15.sp),
                )
              ],
            ),
          ),
          SizedBox(
            height: 25.sp,),
          CustomLargeButton(
            color:  DarkColor.buttony,
            width: 100.w,
            onTap: (){
              setState(() {
                takeScreenShot(context);
              });
            },
            label:  "Screenshot",
          ),
          SizedBox(
            height: 20.sp,),
          CustomLargeButton(
            color:  DarkColor.buttony,
            width: 100.w,
            onTap: (){
              setState(() {
                if( check == true){
                  setState(() {
                    loading = true;
                    recovery(viewModel);
                  });
                }
                else{
                  loading=false;
                 customAlertBox(context, "Alert",Column(
                   children: [
                     Padding(
                       padding:  EdgeInsets.all(15.sp),
                       child: Center(
                         child: Text(
                           "Select The check box",
                           style: GoogleFonts.lexendDeca(
                             fontSize: 16.sp,
                             color: AppColors.text1_color,
                           ),
                           textAlign: TextAlign.center,
                         ),
                       ),
                     ),
                     SizedBox(
                       height: 15.sp,
                     ),
                     CustomSmallButton(
                       color: DarkColor.buttony,
                       onTap: (){
                         Navigator.pop(context);
                       },
                       label: "Ok",
                     )
                   ],
                 ),
                   20.h,
                 );
                }
              });
            },
            label:  "Submit",
          ),
        ],
      ),
    );
  }



  takeScreenShot(BuildContext context) async{
    screenshotController
        .capture(delay: const Duration(milliseconds: 10),pixelRatio: 1.5)
        .then((File image) async {
      print("Capture Done");
      setState(() {
        screenShotImage = image;
      });
      final result = await ImageGallerySaver2.saveImage(image.readAsBytesSync());
      customSuccessDialog("Screenshot Successfully", () {Navigator.pop(context); }, context);

    }).catchError((onError) {
      print(onError);
    });

  }

  fetchRecoveryKey() {
    apiUtils.getRecoveryKey().then((RecoveryKeyData response) {
      setState(() {
        if (response.status == true && response.response != null) {
          loading = false;
          final passphrase = response.response!.passphrase ?? '';
          List<String> words = passphrase.split(" ").toList();
          code = (response.response!.randomCode ?? '').toString();
          StringBuffer sb = StringBuffer();
          for(int i =0; i < words.length; i++) {
            sb.write("${i+1} . ${words[i]}     ");
          }
          phraseWord = sb.toString();
          // phraseimage=response.result.qrimg;

          print(phraseWord.toString());
          // CustomWidget(context: context)
          //     .showSuccessAlertDialog("Anti-phishing code", response.message);
        } else {
          loading = false;
        showSuccessAlertDialog("Recovery Key", response.message ?? '');
        }
      });
    }).catchError((onError) {
      setState(() {
        loading = false;
       showSuccessAlertDialog("Recovery Key", "Server Not responding");
      });
    });
  }


  recovery(model1) {
    apiUtils.recoveryupdate((editingControllerFirstName.text ?? '').trim(), code).then((CommonResponse commonData) {
      setState(() {
        loading = false;
        if (commonData.status == true) {
          showSuccessAlertDialog(
              "Success", commonData.message.toString(), );
        } else {
          showErrorAlertDialog("Alert",commonData.message.toString(), model1);
        }
      });
    }).catchError((Object error) {
      setState(() {
        loading = false;
      });
    });
  }
  ///Success
  showSuccessAlertDialog(String title, String message) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
              side: BorderSide(color: DarkColor.white,width: 3.sp),
            ),
            backgroundColor: DarkColor.filltext,
            contentPadding: EdgeInsets.zero,
            title:Center(
              child: Text( title.toUpperCase(),
                style: GoogleFonts.lexendDeca(
                  fontSize: 17.sp,
                  color: AppColors.text1_color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.sp,
                ),
                Container(
                  margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                  height: 5.sp,
                  color: DarkColor.line,),
                Padding(
                  padding:  EdgeInsets.all(15.sp),
                  child: Center(
                    child: Text(
                      message,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: AppColors.text1_color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                CustomLargeButton(
                  color:  DarkColor.buttony,
                  width: 30.w,
                  onTap: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SecurityPage(),
                      ),
                    );
                  },
                  label:  "Ok",
                ),
                SizedBox(
                  height: 15.sp,
                ),
              ],
            ),
           );
        });
    // show the dialog
  }

  ///Error
  showErrorAlertDialog(String title, String message, model1) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
              side: BorderSide(color: DarkColor.white,width: 3.sp),
            ),
            backgroundColor: DarkColor.filltext,
            contentPadding: EdgeInsets.zero,
            title:Center(
              child: Text( title.toUpperCase(),
                style: GoogleFonts.lexendDeca(
                  fontSize: 17.sp,
                  color: AppColors.text1_color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.sp,
                ),
                Container(
                  margin: EdgeInsets.only(top: 5.sp, bottom: 5.sp),
                  height: 5.sp,
                  color: DarkColor.line,),
                Padding(
                  padding:  EdgeInsets.all(15.sp),
                  child: Center(
                    child: Text(
                      message,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 16.sp,
                        color: AppColors.text1_color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(
                    height: 15.sp,
                ),
                CustomLargeButton(
                  color:  DarkColor.buttony,
                  width: 30.w,
                  onTap: (){
                    Navigator.of(context).pop(true);
                  },
                  label:  "Try again",
                ),
                SizedBox(
                  height: 15.sp,
                ),
              ],
            ),
          ),
        ));
  }
}
