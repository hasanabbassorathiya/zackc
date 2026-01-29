import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../widgets/darkcolor.dart';
import 'colors.dart';
import 'custombuttons.dart';

class CustomWidget {
  final BuildContext context;

  CustomWidget({required this.context});

  showSuccessAlertDialog(String title, String message, model1) {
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
                    Navigator.of(context).pop(true);
                  },
                  label: "Ok",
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

  Widget loadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(backgroundColor: AppColors.button1_color),
    );
   }

  Widget noRecordsFound() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      width: MediaQuery.of(context).size.width,
      child: Center(
        child: Text("",
            style: TextStyle(
                fontFamily: "Montserrat",
                color: AppColors.black,
                fontSize: 16)),
      ),
    );
  }
}

TextStyle commonTextStyles(FontWeight weight, Color color, double size,
    {TextDecoration? textDecoration, double? letterSpacing}) {
  return TextStyle(
    color: color,
// Color(0xFF5E616E),
    fontWeight: weight,
    fontSize: size,
    decoration: textDecoration,
    letterSpacing: letterSpacing,
  );
}
