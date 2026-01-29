//
//
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../api/api_utils.dart';
// import '../../api/model/CommonResponse.dart';
// import '../../api/model/ToCurrency.dart';
// import '../../api/model/confirmmodel.dart';
// import '../../api/model/conversionRate.dart';
// import '../../api/model/convert.dart';
// import '../../custom/colors.dart';
// import '../../custom/custom_widget.dart';
// import '../../custom/customappbar.dart';
// import '../../localization/localizations.dart';
// import '../../widgets/darkcolor.dart';
// import '../../widgets/lightcolor.dart';
// import '../../widgets/theme_model.dart';
// import 'ConversionHistory.dart';
//
// class conversion extends StatefulWidget {
//
//   const conversion({super.key});
//   @override
//   State<conversion> createState() => _basicExchangeState();
//
// }
//
// class _basicExchangeState extends State<conversion> with SingleTickerProviderStateMixin {
//
//
//   ThemeModel viewModel = ThemeModel();
// //  isresult issres;
//   TabController _tabController;
//  // List<LivePriceResult> pairDataVal = [];
//   List<GetAllPair> currencyy = [];
//   List<curlist> toocurrencyy = [];
//  // pairres pairResponse;
//   calamt amtResponse;
//   String convprice = "0";
//   String istoo = "0";
//   //calmart martResponse;
//   //convpricee convertResponse;
//   final convertKey = GlobalKey<FormState>();
//   TextEditingController coinonesellText = new TextEditingController();
//   TextEditingController coinoneText = new TextEditingController();
//   TextEditingController cointwosellText = new TextEditingController();
//   TextEditingController cointwoText = new TextEditingController();
//   FocusNode coinoneFocus = new FocusNode();
//   FocusNode coinonesellFocus = new FocusNode();
//   FocusNode cointwoFocus = new FocusNode();
//   FocusNode cointwosellFocus = new FocusNode();
//   String coinOne;
//   String currencyOne = "";
//   String currencyimgOne = "";
//   String coinTwo;
//   String currencyTwo = "USDT";
//   String currencyimgTwo = "USDT";
//   String iscurrr = "USDT";
//   String pairId = "";
//   String pairIdd = "";
//   String coinPair = "";
//   bool loading = false;
//   bool readd = false;
//   bool tocurrencies = false;
//   ApiUtils api = new ApiUtils();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _tabController = new TabController( vsync: this,length: 2);
//     loading = true;
//     getConversion(viewModel,"BTC");
//     coinoneText.clear();
//     cointwoText.clear();
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body: Stack(
//         children: [
//           loadTradeUi(),
//           loading
//               ? CustomWidget(context: context)
//               .loadingIndicator()
//               : Container()
//         ],
//       ),
//     );
//   }
//
//
//   Widget loadTradeUi() {
//     return MultiProvider(
//       providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
//       child: Consumer<ThemeModel>(
//         builder: (context, model1, _) {
//           //loginModel = model;
//           viewModel = model1;
//           SystemChrome.setSystemUIOverlayStyle(
//             SystemUiOverlayStyle(
//                 statusBarColor: model1.isDark
//                     ? LightColor.app_background
//                     : DarkColor.app_background,
//                 statusBarIconBrightness:
//                 model1.isDark ? Brightness.dark : Brightness.light),
//           );
//           return Scaffold(
//             backgroundColor:DarkColor.app_background,
//             appBar: customAppbar(model1, 'Crypto Converter', context),
//             body:  Conversion(model1),
//           );
//         },
//       ),
//     );
//
//   }
//
//   Widget Conversion(model1){
//     return SingleChildScrollView(
//       child: Form(
//         key: convertKey,
//         child: Column(
//           children: [
//             const SizedBox(height: 10.0,),
//
//             Container(
//               height: 240,
//               width: MediaQuery.of(context).size.width - 20,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(5.0),
//                 color:  DarkColor.filltext,
//               ),
//               child: Column(
//                 //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const SizedBox(height: 20,),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(right: 20.0),
//                             child: Text(
//                               "From            ",
//                               style:  GoogleFonts.getFont(
//                                   "Fira Sans",
//                                   color: model1
//                                       .isDark
//                                       ? LightColor
//                                       .black
//                                       : DarkColor
//                                       .white,
//                                   fontSize: 14.0),
//                             ),
//                           ),
//                           SizedBox(
//                             width: 120,
//                             child: TextFormField(
//                               //readOnly: readd? false:true,
//                               textAlign: TextAlign.start,
//                               keyboardType: TextInputType.text,
//                               controller: coinoneText,
//                               focusNode: coinoneFocus,
//                               style: GoogleFonts.lexendDeca(
//                                 fontSize: 16.sp,
//                                 color: DarkColor.white,
//                               ),
//                               decoration:
//                               InputDecoration(
//                                 filled: true,
//                                 fillColor:
//                                 DarkColor.filltext,
//                                 hintText:
//                                 "Enter Amount",
//                                 hintStyle: GoogleFonts.lexendDeca(
//                                   fontSize: 15.sp,
//                                   color: AppColors.underline,
//                                 ),
//                                 border: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(Radius.circular(15.0)),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 //     UnderlineInputBorder(
//                                 //   borderSide: BorderSide(
//                                 //       color: AppColors
//                                 //           .text3_color,
//                                 //       width:
//                                 //           1.5),
//                                 //   //  when the TextFormField in focused
//                                 // ),
//                                 // focusedBorder:
//                                 //     UnderlineInputBorder(
//                                 //   borderSide: BorderSide(
//                                 //       width:
//                                 //           0.5,
//                                 //       color: AppColors
//                                 //           .h),
//                                 //   //  when the TextFormField in focused
//                                 // ),
//                                 errorBorder:
//                                 const OutlineInputBorder(
//                                   borderSide: BorderSide(
//                                       width:
//                                       0.5,
//                                       color: Colors
//                                           .red),
//                                   //  when the TextFormField in focused
//                                 ),
//                                 // filled: true,
//                                 isDense: true,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                     vertical:
//                                     15.0,
//                                     horizontal:
//                                     10.0),
//                               ),
//                               onChanged: (valuee){
//                                 Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
//                                 // if(valuee.isNotEmpty){
//                                 //   Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
//                                 // }else{
//                                 //   cointwoText.clear();
//                                 // }
//                               },
//                               // onFieldSubmitted:
//                               //     (term) {
//                               //   emailFocus.unfocus();
//                               //   FocusScope.of(context).requestFocus(passFocus);
//                               // },
//                               // validator:
//                               //     (value) {
//                               //   if (value.isEmpty) {
//                               //     return "From Amount is required";
//                               //   }
//                               //   return null;
//                               // }
//                             ),
//                           )
//                         ],
//                       ),
//                       Column(
//                         children: [
//
//                           // Padding(
//                           //   padding: const EdgeInsets.only(right: 60.0),
//                           //   child: Text(
//                           //     "Balance",
//                           //     style:  GoogleFonts.getFont(
//                           //         "Fira Sans",
//                           //         color: model1
//                           //             .isDark
//                           //             ? LightColor
//                           //             .black
//                           //             : DarkColor
//                           //             .white,
//                           //         fontSize: 14.0),
//                           //   ),
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.only(right: 10.0,top: 10.0,bottom: 10.0),
//                             child: Container(
//                               width: 100.0,
//                               height: 35.0,
//                               decoration: BoxDecoration(
//                                   color: DarkColor.v,
//                                   borderRadius: BorderRadius.circular(10.0)
//                               ),
//
//                               child: GestureDetector(
//                                 // color:   model1.isDark
//                                 //     ? LightColor.lim
//                                 //     : DarkColor.limm,
//                                 // shape: RoundedRectangleBorder(
//                                 //   borderRadius: BorderRadius.circular(5.0),
//                                 // ),
//                                 child: Row(
//                                   //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const SizedBox(width: 10.0,),
//                                     currencyimgOne.toString() == "" ?
//                                     SvgPicture.asset(
//                                       'assets/others/admin.svg',
//                                       color: Colors.white,
//                                       height: 2.h,
//                                       width: 2.w,
//                                     ) :
//
//                                     currencyimgOne.contains('.svg')
//                                         ? SvgPicture.network(
//                                       currencyimgOne.toString(),
//                                       width: 25,
//                                       height: 25,
//                                     )
//                                         : Image.network(
//                                       currencyimgOne.toString(),
//                                       width: 25,
//                                       height: 25,
//                                     ),
//                                     const SizedBox(width: 10.0,),
//                                     Text(
//                                       (currencyOne).toUpperCase(),
//                                       style: TextStyle(
//                                         color: model1.isDark
//                                             ? LightColor.black
//                                             : DarkColor.white,
//                                       ),
//                                     ),
//                                     Icon(
//                                       Icons.expand_more,
//                                       color: model1.isDark
//                                           ? LightColor.black
//                                           : DarkColor.white,
//                                     )
//                                   ],
//                                 ),
//                                 onTap: () {
//                                   showPairList();
//                                 },
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//
//                     ],
//                   ),
//                   const SizedBox(height: 20,),
//                   Row(
//                     // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 20.0,),
//                       Container(
//                           height:0.5,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           color:  LightColor.black
//                       ),
//                       SvgPicture.asset(
//                         'assets/basic/swap.svg',
//                         height: 30,
//                       ),
//                       Container(
//                           height: 0.5,
//                           width: MediaQuery.of(context).size.width / 2.5,
//                           color:  LightColor.black
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20,),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//
//                     children: [
//                       Column(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(right: 30.0),
//                             child: Text(
//                               "To           ",
//                               style:  GoogleFonts.getFont(
//                                   "Fira Sans",
//                                   color: model1
//                                       .isDark
//                                       ? LightColor
//                                       .black
//                                       : DarkColor
//                                       .white,
//                                   fontSize: 14.0),
//                             ),
//                           ),
//                           SizedBox(
//                             width: 120,
//                             child: TextFormField(
//                               readOnly: true,
//                               textAlign:
//                               TextAlign
//                                   .start,
//                               keyboardType:
//                               TextInputType.text,
//                               controller: cointwoText,
//                               focusNode: cointwoFocus,
//                               style: GoogleFonts.lexendDeca(
//                                 fontSize: 16.sp,
//                                 color: DarkColor.white,
//                               ),
//                               decoration:
//                               InputDecoration(
//                                 filled: true,
//                                 fillColor:
//                                 DarkColor.filltext,
//                                 hintText:
//                                 "Enter Amount",
//                                 hintStyle: GoogleFonts.lexendDeca(
//                                   fontSize: 15.sp,
//                                   color: AppColors.underline,
//                                 ),
//                                 border: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(Radius.circular(15.0)),
//                                   borderSide: BorderSide.none,
//                                 ),
//                                 //     UnderlineInputBorder(
//                                 //   borderSide: BorderSide(
//                                 //       color: AppColors
//                                 //           .text3_color,
//                                 //       width:
//                                 //           1.5),
//                                 //   //  when the TextFormField in focused
//                                 // ),
//                                 // focusedBorder:
//                                 //     UnderlineInputBorder(
//                                 //   borderSide: BorderSide(
//                                 //       width:
//                                 //           0.5,
//                                 //       color: AppColors
//                                 //           .h),
//                                 //   //  when the TextFormField in focused
//                                 // ),
//                                 errorBorder:
//                                 const OutlineInputBorder(
//                                   borderSide: BorderSide(
//                                       width:
//                                       0.5,
//                                       color: Colors
//                                           .red),
//                                   //  when the TextFormField in focused
//                                 ),
//                                 // filled: true,
//                                 isDense: true,
//                                 contentPadding:
//                                 const EdgeInsets
//                                     .symmetric(
//                                     vertical:
//                                     15.0,
//                                     horizontal:
//                                     10.0),
//                               ),
//                               onFieldSubmitted:
//                                   (term) {
//                                 // emailFocus.unfocus();
//                                 // FocusScope.of(context).requestFocus(passFocus);
//                               },
//                               // validator:
//                               //     (value) {
//                               //   if (value
//                               //       .isEmpty) {
//                               //     return "To Amount is required";
//                               //   }
//                               //   return null;
//                               // }
//                             ),
//                           )
//
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           // Padding(
//                           //   padding: const EdgeInsets.only(right: 60.0),
//                           //   child: Text(
//                           //     "Balance",
//                           //     style:  GoogleFonts.getFont(
//                           //         "Fira Sans",
//                           //         color: model1
//                           //             .isDark
//                           //             ? LightColor
//                           //             .black
//                           //             : DarkColor
//                           //             .white,
//                           //         fontSize: 14.0),
//                           //   ),
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.only(right: 10.0,top: 10.0,bottom: 10.0),
//                             child: Container(
//                               width: 100.0,
//                               height: 35.0,
//                               decoration: BoxDecoration(
//                                   color: DarkColor.v,
//                                   borderRadius: BorderRadius.circular(10.0)
//                               ),
//                               child: GestureDetector(
//                                 // color:   model1.isDark
//                                 //     ? LightColor.lim
//                                 //     : DarkColor.limm,
//                                 // shape: RoundedRectangleBorder(
//                                 //   borderRadius: BorderRadius.circular(5.0),
//                                 // ),
//                                 child: Row(
//                                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const SizedBox(width: 10.0,),
//
//                                     currencyimgTwo.toString() == "" ||
//                                         currencyimgTwo.toString() == "null" ||
//                                         currencyimgTwo.toString() == null ?
//                                     SvgPicture.asset(
//                                       'assets/others/admin.svg',
//                                       color: Colors.white,
//                                       height: 2.h,
//                                       width: 2.w,
//                                     ) :
//                                     currencyimgTwo.contains('.svg')
//                                         ? SvgPicture.network(
//                                       currencyimgTwo.toString(),
//                                       width: 25,
//                                       height: 25,
//                                     )
//                                         : Image.network(
//                                       currencyimgTwo.toString(),
//                                       width: 25,
//                                       height: 25,
//                                     ),
//                                     const SizedBox(width: 10.0,),
//                                     Text(
//                                       (currencyTwo).toUpperCase(),
//                                       style: TextStyle(
//                                         color: model1.isDark
//                                             ? LightColor.black
//                                             : DarkColor.white,
//                                       ),
//                                     ),
//                                     Icon(
//                                       Icons.expand_more,
//                                       color: model1.isDark
//                                           ? LightColor.black
//                                           : DarkColor.white,
//                                     )
//                                   ],
//                                 ),
//                                 onTap: () {
//                                   //  tocurrencies == true ?
//                                   showsellPairList() ;
//                                   //: SizedBox();
//                                 },
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Align(
//             //   alignment: Alignment.topLeft,
//             //   child: Padding(
//             //     padding: const EdgeInsets.only(left: 30.0,),
//             //     child: Text(
//             //       "From Currency",
//             //       style:  GoogleFonts.getFont(
//             //           "Fira Sans",
//             //           color: model1
//             //               .isDark
//             //               ? LightColor
//             //               .black
//             //               : DarkColor
//             //               .white,
//             //           fontSize: 14.0),
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             //   child: new SizedBox(
//             //     height: 40.0,
//             //     width: MediaQuery.of(context).size.width,
//             //     child:  GestureDetector(
//             //       // color:   model1.isDark
//             //       //     ? LightColor.lim
//             //       //     : DarkColor.limm,
//             //       // shape: RoundedRectangleBorder(
//             //       //   borderRadius: BorderRadius.circular(5.0),
//             //       // ),
//             //       child: Row(
//             //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //         children: [
//             //           Text(
//             //             (currencyOne).toUpperCase(),
//             //             style: TextStyle(
//             //               color: model1.isDark
//             //                   ? LightColor.black
//             //                   : DarkColor.white,
//             //             ),
//             //           ),
//             //           Icon(
//             //             Icons.expand_more,
//             //             color: model1.isDark
//             //                 ? LightColor.black
//             //                 : DarkColor.white,
//             //           )
//             //         ],
//             //       ),
//             //       onTap: () {
//             //         showPairList();
//             //       },
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Align(
//             //   alignment: Alignment.topLeft,
//             //   child: Padding(
//             //     padding: const EdgeInsets.only(left: 30.0,),
//             //     child: Text(
//             //       "To Currency",
//             //       style:  GoogleFonts.getFont(
//             //           "Fira Sans",
//             //           color: model1
//             //               .isDark
//             //               ? LightColor
//             //               .black
//             //               : DarkColor
//             //               .white,
//             //           fontSize: 14.0),
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             //   child: new SizedBox(
//             //     height: 40.0,
//             //     width: MediaQuery.of(context).size.width,
//             //     child:  GestureDetector(
//             //       // color:   model1.isDark
//             //       //     ? LightColor.lim
//             //       //     : DarkColor.limm,
//             //       // shape: RoundedRectangleBorder(
//             //       //   borderRadius: BorderRadius.circular(5.0),
//             //       // ),
//             //       child: Row(
//             //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //         children: [
//             //           Text(
//             //             (currencyTwo).toUpperCase(),
//             //             style: TextStyle(
//             //               color: model1.isDark
//             //                   ? LightColor.black
//             //                   : DarkColor.white,
//             //             ),
//             //           ),
//             //           Icon(
//             //             Icons.expand_more,
//             //             color: model1.isDark
//             //                 ? LightColor.black
//             //                 : DarkColor.white,
//             //           )
//             //         ],
//             //       ),
//             //       onTap: () {
//             //       //  tocurrencies == true ?
//             //         showsellPairList() ;
//             //             //: SizedBox();
//             //       },
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Align(
//             //   alignment: Alignment.topLeft,
//             //   child: Padding(
//             //     padding: const EdgeInsets.only(left: 30.0,),
//             //     child: Text(
//             //       "From Amount",
//             //       style:  GoogleFonts.getFont(
//             //           "Fira Sans",
//             //           color: model1
//             //               .isDark
//             //               ? LightColor
//             //               .black
//             //               : DarkColor
//             //               .white,
//             //           fontSize: 14.0),
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             //   child: TextFormField(
//             //     //readOnly: readd? false:true,
//             //       textAlign: TextAlign.start,
//             //       keyboardType: TextInputType.text,
//             //       controller: coinoneText,
//             //       focusNode: coinoneFocus,
//             //       style: GoogleFonts.lexendDeca(
//             //         fontSize: 16.sp,
//             //         color: DarkColor.white,
//             //       ),
//             //       decoration:
//             //       InputDecoration(
//             //         filled: true,
//             //         fillColor:
//             //       DarkColor.filltext,
//             //         hintText:
//             //         "Enter Amount",
//             //         hintStyle: GoogleFonts.lexendDeca(
//             //           fontSize: 15.sp,
//             //           color: AppColors.underline,
//             //         ),
//             //         border: const OutlineInputBorder(
//             //           borderRadius: BorderRadius.all(Radius.circular(15.0)),
//             //           borderSide: BorderSide.none,
//             //         ),
//             //         //     UnderlineInputBorder(
//             //         //   borderSide: BorderSide(
//             //         //       color: AppColors
//             //         //           .text3_color,
//             //         //       width:
//             //         //           1.5),
//             //         //   //  when the TextFormField in focused
//             //         // ),
//             //         // focusedBorder:
//             //         //     UnderlineInputBorder(
//             //         //   borderSide: BorderSide(
//             //         //       width:
//             //         //           0.5,
//             //         //       color: AppColors
//             //         //           .h),
//             //         //   //  when the TextFormField in focused
//             //         // ),
//             //         errorBorder:
//             //         OutlineInputBorder(
//             //           borderSide: BorderSide(
//             //               width:
//             //               0.5,
//             //               color: Colors
//             //                   .red),
//             //           //  when the TextFormField in focused
//             //         ),
//             //         // filled: true,
//             //         isDense: true,
//             //         contentPadding: new EdgeInsets.symmetric(
//             //             vertical:
//             //             15.0,
//             //             horizontal:
//             //             10.0),
//             //       ),
//             //       onChanged: (valuee){
//             //         print(valuee.toString());
//             //         Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
//             //         // if(valuee.isNotEmpty){
//             //         //   Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
//             //         // }else{
//             //         //   cointwoText.clear();
//             //         // }
//             //       },
//             //       // onFieldSubmitted:
//             //       //     (term) {
//             //       //   emailFocus.unfocus();
//             //       //   FocusScope.of(context).requestFocus(passFocus);
//             //       // },
//             //       validator:
//             //           (value) {
//             //         if (value.isEmpty) {
//             //           return "From Amount is required";
//             //         }
//             //         return null;
//             //       }),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Align(
//             //   alignment: Alignment.topLeft,
//             //   child: Padding(
//             //     padding: const EdgeInsets.only(left: 30.0,),
//             //     child: Text(
//             //       "To Amount",
//             //       style:  GoogleFonts.getFont(
//             //           "Fira Sans",
//             //           color: model1
//             //               .isDark
//             //               ? LightColor
//             //               .black
//             //               : DarkColor
//             //               .white,
//             //           fontSize: 14.0),
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 10.0,),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             //   child: TextFormField(
//             //       readOnly: true,
//             //       textAlign:
//             //       TextAlign
//             //           .start,
//             //       keyboardType:
//             //       TextInputType.text,
//             //       controller: cointwoText,
//             //       focusNode: cointwoFocus,
//             //       style: GoogleFonts.lexendDeca(
//             //         fontSize: 16.sp,
//             //         color: DarkColor.white,
//             //       ),
//             //       decoration:
//             //       InputDecoration(
//             //         filled: true,
//             //         fillColor:
//             //        DarkColor.filltext,
//             //         hintText:
//             //         "Enter Amount",
//             //         hintStyle: GoogleFonts.lexendDeca(
//             //           fontSize: 15.sp,
//             //           color: AppColors.underline,
//             //         ),
//             //         border: const OutlineInputBorder(
//             //           borderRadius: BorderRadius.all(Radius.circular(15.0)),
//             //           borderSide: BorderSide.none,
//             //         ),
//             //         //     UnderlineInputBorder(
//             //         //   borderSide: BorderSide(
//             //         //       color: AppColors
//             //         //           .text3_color,
//             //         //       width:
//             //         //           1.5),
//             //         //   //  when the TextFormField in focused
//             //         // ),
//             //         // focusedBorder:
//             //         //     UnderlineInputBorder(
//             //         //   borderSide: BorderSide(
//             //         //       width:
//             //         //           0.5,
//             //         //       color: AppColors
//             //         //           .h),
//             //         //   //  when the TextFormField in focused
//             //         // ),
//             //         errorBorder:
//             //         OutlineInputBorder(
//             //           borderSide: BorderSide(
//             //               width:
//             //               0.5,
//             //               color: Colors
//             //                   .red),
//             //           //  when the TextFormField in focused
//             //         ),
//             //         // filled: true,
//             //         isDense: true,
//             //         contentPadding:
//             //         new EdgeInsets
//             //             .symmetric(
//             //             vertical:
//             //             15.0,
//             //             horizontal:
//             //             10.0),
//             //       ),
//             //       onFieldSubmitted:
//             //           (term) {
//             //         // emailFocus.unfocus();
//             //         // FocusScope.of(context).requestFocus(passFocus);
//             //       },
//             //       validator:
//             //           (value) {
//             //         if (value
//             //             .isEmpty) {
//             //           return "To Amount is required";
//             //         }
//             //         return null;
//             //       }),
//             // ),
//
//             const SizedBox(height: 30.0,),
//
//             // Text("1 "+currencyOne.toString()+ " = "+amtResponse.livePrice.toString()),
//             //   SizedBox(height: 10.0,),
//
//             Padding(
//               padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//               child: GestureDetector(
//                 onTap: (){
//                   if(convertKey.currentState.validate()){
//                     setState(() {
//                       loading = true;
//                       // var formData = FormData.fromMap({
//                       //   'ticketid': currencyOne.toString(),
//                       //   'message': currencyTwo.toString(),
//                       //   'simage': coinoneText.text.toString(),
//                       // });
//                       SaveConvertt(currencyOne.toString(),currencyTwo.toString(),coinoneText.text.toString(), model1);
//                     });
//                   }
//                 },
//                 child: Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 50.0,
//                   // margin: EdgeInsets.only(left: 10.0, right: 10.0),
//                   //   padding: EdgeInsets.all(20.0),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(colors: [
//                       AppColors.button1_color,
//                       AppColors.button1_color
//                     ], begin: Alignment.topLeft, end: Alignment.topRight),
//                     borderRadius: BorderRadius.circular(10.0),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Convert",
//                       style: TextStyle(
//                           color: AppColors.text1_color,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w400
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30,),
//             Text(
//               "Convert BTC(Bitcoin) to other currencies",
//               style: GoogleFonts.lexendDeca(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.bold,
//                 color: model1.isDark
//                     ? LightColor.black
//                     : LightColor.black,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20,),
//             coinListView()
//
//           ],
//         ),
//       ),
//     );
//   }
//
//
//
//
//
//   Widget Sell(model1){
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           const SizedBox(height: 10.0,),
//           Align(
//             alignment: Alignment.topLeft,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 30.0,),
//               child: Text(
//                 "Select Pair",
//                 style:  GoogleFonts.getFont(
//                     "Fira Sans",
//                     color: model1
//                         .isDark
//                         ? LightColor
//                         .black
//                         : DarkColor
//                         .white,
//                     fontSize: 14.0),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10.0,),
//           Padding(
//             padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             child: SizedBox(
//               height: 40.0,
//               width: MediaQuery.of(context).size.width,
//               child:  GestureDetector(
//                 // color:   model1.isDark
//                 //     ? LightColor.lim
//                 //     : DarkColor.limm,
//                 // shape: RoundedRectangleBorder(
//                 //   borderRadius: BorderRadius.circular(5.0),
//                 // ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       ("$coinOne/$coinTwo").toUpperCase(),
//                       style: TextStyle(
//                         color: model1.isDark
//                             ? LightColor.black
//                             : DarkColor.white,
//                       ),
//                     ),
//                     Icon(
//                       Icons.expand_more,
//                       color: model1.isDark
//                           ? LightColor.black
//                           : DarkColor.white,
//                     )
//                   ],
//                 ),
//                 onTap: () {
//                   showsellPairList();
//                 },
//               ),
//             ),
//           ),
//           const SizedBox(height: 10.0,),
//           Align(
//             alignment: Alignment.topLeft,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 30.0,),
//               child: Text(
//                 coinTwo.toString(),
//                 style:  GoogleFonts.getFont(
//                     "Fira Sans",
//                     color: model1
//                         .isDark
//                         ? LightColor
//                         .black
//                         : DarkColor
//                         .white,
//                     fontSize: 14.0),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10.0,),
//           Padding(
//             padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             child: TextFormField(
//                 textAlign:
//                 TextAlign
//                     .start,
//                 keyboardType:
//                 TextInputType
//                     .text,
//                 controller: coinonesellText,
//                 focusNode: coinonesellFocus,
//                 style: GoogleFonts
//                     .getFont(
//                   "Fira Sans",
//                   fontSize: 18,
//                   //   fontFamily: "TitillumWeb",
//                   // color: model1
//                   //         .isDark
//                   //     ? LightColor
//                   //         .black
//                   //     : DarkColor
//                   //         .white,
//                   color: model1
//                       .isDark
//                       ? LightColor
//                       .black
//                       : DarkColor
//                       .primary,
//                 ),
//                 decoration:
//                 InputDecoration(
//                   filled: true,
//                   fillColor:
//                   DarkColor.filltext,
//                   hintText:
//                   "Enter Amount",
//                   hintStyle: GoogleFonts.getFont(
//                       "Fira Sans",
//                       fontSize:
//                       14,
//                       //   fontFamily: "TitillumWeb",
//                       color: AppColors
//                           .bot2_color),
//                   // enabledBorder:
//                   // OutlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       color: model1.isDark
//                   //           ? LightColor.lim
//                   //           : DarkColor.limm,
//                   //       width:
//                   //       1.0),
//                   // ),
//                   // focusedBorder: OutlineInputBorder(
//                   //     borderSide: BorderSide(
//                   //         color: model1.isDark
//                   //             ? LightColor.lim
//                   //             : DarkColor.limm,
//                   //         width:
//                   //         1.0),
//                   //     borderRadius:
//                   //     BorderRadius.circular(
//                   //         10.0)),
//                   border:
//                   const OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius
//                         .vertical(),
//                   ),
//
//                   //     UnderlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       color: AppColors
//                   //           .text3_color,
//                   //       width:
//                   //           1.5),
//                   //   //  when the TextFormField in focused
//                   // ),
//                   // focusedBorder:
//                   //     UnderlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       width:
//                   //           0.5,
//                   //       color: AppColors
//                   //           .h),
//                   //   //  when the TextFormField in focused
//                   // ),
//                   errorBorder:
//                   const OutlineInputBorder(
//                     borderSide: BorderSide(
//                         width:
//                         0.5,
//                         color: Colors
//                             .red),
//                     //  when the TextFormField in focused
//                   ),
//                   // filled: true,
//                   isDense: true,
//                   contentPadding:
//                   const EdgeInsets
//                       .symmetric(
//                       vertical:
//                       15.0,
//                       horizontal:
//                       10.0),
//                 ),
//                 // onFieldSubmitted:
//                 //     (term) {
//                 //   emailFocus.unfocus();
//                 //   FocusScope.of(context).requestFocus(passFocus);
//                 // },
//                 onChanged: (amount){
//                   cointwosellText.clear();
//                   // Calculatebuyamt(pairIdd.toString(),amount.toString());
//                 },
//                 validator:
//                     (value) {
//                   if (value
//                       .isEmpty) {
//                     return "Please enter email";
//                   }
//                   return null;
//                 }),
//           ),
//           const SizedBox(height: 10.0,),
//           Align(
//             alignment: Alignment.topLeft,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 30.0,),
//               child: Text(
//                 coinOne.toString(),
//                 style:  GoogleFonts.getFont(
//                     "Fira Sans",
//                     color: model1
//                         .isDark
//                         ? LightColor
//                         .black
//                         : DarkColor
//                         .white,
//                     fontSize: 14.0),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10.0,),
//           Padding(
//             padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             child: TextFormField(
//                 textAlign:
//                 TextAlign
//                     .start,
//                 keyboardType:
//                 TextInputType
//                     .text,
//                 controller: cointwosellText,
//                 focusNode: cointwosellFocus,
//                 style: GoogleFonts
//                     .getFont(
//                   "Fira Sans",
//                   fontSize: 18,
//                   //   fontFamily: "TitillumWeb",
//                   // color: model1
//                   //         .isDark
//                   //     ? LightColor
//                   //         .black
//                   //     : DarkColor
//                   //         .white,
//                   color: model1
//                       .isDark
//                       ? LightColor
//                       .black
//                       : DarkColor
//                       .primary,
//                 ),
//                 decoration:
//                 InputDecoration(
//                   filled: true,
//                   fillColor:
//                   DarkColor.filltext,
//                   hintText:
//                   "Enter Amount",
//                   hintStyle: GoogleFonts.getFont(
//                       "Fira Sans",
//                       fontSize:
//                       14,
//                       //   fontFamily: "TitillumWeb",
//                       color: AppColors
//                           .bot2_color),
//                   //  enabledBorder:
//                   // OutlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       color: model1.isDark
//                   //           ? LightColor.lim
//                   //           : DarkColor.limm,
//                   //       width:
//                   //       1.0),
//                   // ),
//                   // focusedBorder: OutlineInputBorder(
//                   //     borderSide: BorderSide(
//                   //         color: model1.isDark
//                   //             ? LightColor.lim
//                   //             : DarkColor.limm,
//                   //         width:
//                   //         1.0),
//                   //     borderRadius:
//                   //     BorderRadius.circular(
//                   //         10.0)),
//                   border:
//                   const OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius
//                         .vertical(),
//                   ),
//
//                   //     UnderlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       color: AppColors
//                   //           .text3_color,
//                   //       width:
//                   //           1.5),
//                   //   //  when the TextFormField in focused
//                   // ),
//                   // focusedBorder:
//                   //     UnderlineInputBorder(
//                   //   borderSide: BorderSide(
//                   //       width:
//                   //           0.5,
//                   //       color: AppColors
//                   //           .h),
//                   //   //  when the TextFormField in focused
//                   // ),
//                   errorBorder:
//                   const OutlineInputBorder(
//                     borderSide: BorderSide(
//                         width:
//                         0.5,
//                         color: Colors
//                             .red),
//                     //  when the TextFormField in focused
//                   ),
//                   // filled: true,
//                   isDense: true,
//                   contentPadding:
//                   const EdgeInsets
//                       .symmetric(
//                       vertical:
//                       15.0,
//                       horizontal:
//                       10.0),
//                 ),
//                 onFieldSubmitted:
//                     (term) {
//                   // emailFocus.unfocus();
//                   // FocusScope.of(context).requestFocus(passFocus);
//                 },
//                 onChanged: (marr){
//                   coinonesellText.clear();
//                   // Calculatesellmarkett(pairIdd.toString(),marr.toString());
//                 },
//                 validator:
//                     (value) {
//                   if (value
//                       .isEmpty) {
//                     return "Please enter email";
//                   }
//                   return null;
//                 }),
//           ),
//           const SizedBox(height: 10.0,),
//           Padding(
//             padding: const EdgeInsets.only(left: 30.0,right: 30.0),
//             child: GestureDetector(
//               onTap: (){
//                 setState(() {
//                   // Instantsell(pairIdd.toString(),cointwosellText.text.toString());
//                 });
//               },
//               child: Container(
//                 width: MediaQuery.of(context).size.width,
//                 height: 35.0,
//                 // margin: EdgeInsets.only(left: 10.0, right: 10.0),
//                 //   padding: EdgeInsets.all(20.0),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(colors: [
//                     AppColors.red,
//                     AppColors.red
//                   ], begin: Alignment.topLeft, end: Alignment.topRight),
//                   // borderRadius: BorderRadius.circular(25.0),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     "Sell",
//                     style: TextStyle(
//                       color: Colors.white,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   showPairList()  {
//     return showDialog(
//         barrierDismissible: true,
//         context: context,
//         builder: (context) {
//           return AlertDialog(
//             backgroundColor: DarkColor.filltext,
//             title: Column(
//               children: <Widget>[
//                 Text(
//                   "Select Coin".toUpperCase(),
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       fontSize: 16,
//                       color: viewModel.isDark
//                           ? LightColor.black
//                           : DarkColor.white,
//                       fontFamily: "regular"),
//                 ),
//                 const SizedBox(
//                   height: 10.0,
//                 ),
//                 Divider(
//                   color: viewModel.isDark
//                       ? LightColor.textfieldborder
//                       : DarkColor.textfieldborder,
//                   height: 2,
//                   thickness: 1.5,
//                   indent: 1,
//                   endIndent: 1,
//                 )
//               ],
//             ),
//             content: SizedBox(
//               width: 280,
//               height: 240,
//               child: _pairListView(),
//             ),
//           );
//         });
//   }
//
//   Widget _pairListView() {
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: currencyy.length,
//       itemBuilder: (context, index) {
//         // String item = pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
//         return InkWell(
//           splashColor: const Color(0xFFFFFFFF),
//           onTap: () {
//             setState(() {
//               Navigator.of(context).pop();
//               tocurrencies = true;
//               //pairId = pairDataVal[index].pairid.toString();
//               currencyOne = currencyy[index].token.toString();
//               currencyimgOne = toocurrencyy[index].imgeUrl.toString();
//               coinoneText.clear();
//               cointwoText.clear();
//               loading = true;
//               ToCurrency(currencyOne.toString());
//               // coinTwo = pairDataVal[index].pairtwo;
//               //  getChangePairData(pairDataVal[index].pairid.toString(),"buy");
//               // type = pairDataVal[index].type.toString();
//               // getOrderBookFromApi(coinOne, coinTwo);
//               //  print(pairId);
//               // coinPair = "$coinOne" + "_$coinTwo";
//               //  orderDataVal = [];
//               //  loading = true;
//               //   socketCall();
//             });
//           },
//           child: Padding(
//             padding: const EdgeInsets.all(15.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 currencyy[index].image.contains('.svg')
//                     ? SvgPicture.network(
//                   currencyy[index].image.toString(),
//                   width: 30,
//                   height: 30,
//                 )
//                     : Image.network(
//                   currencyy[index].image.toString(),
//                   width: 30,
//                   height: 30,
//                 ),
//
//                 Align(
//                   alignment: Alignment.center,
//                   child: Text(
//                     currencyy[index].token.toString(),
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: viewModel.isDark
//                           ? LightColor.black
//                           : DarkColor.white,),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//
//   Widget coinListView() {
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: currencyy.length,
//       itemBuilder: (context, index) {
//         // String item = pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
//         return Container(
//           decoration: BoxDecoration(
//             color: index.isEven ?  DarkColor.filltext : Colors.transparent ,
//
//           ),
//           child: InkWell(
//             splashColor: const Color(0xFFFFFFFF),
//             onTap: () {
//
//             },
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Container(
//                     height: 50,
//                     width: 50,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(10.0),
//                       border: Border.all(
//                           width: 0.4, //
//                           color: AppColors.black//                <--- border width here
//                       ),
//
//                     ),
//
//                     child: currencyy[index].image.contains('.svg')
//                         ? SvgPicture.network(
//                       currencyy[index].image.toString(),
//                       width: 30,
//                       height: 30,
//                     )
//                         : Image.network(
//                       currencyy[index].image.toString(),
//                       width: 30,
//                       height: 30,
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: SizedBox(
//                       width: 150.0,
//                       child: Align(
//                         alignment: Alignment.topLeft,
//                         child: Text(
//                           currencyy[index].name.toString(),
//                           style: TextStyle(
//                             fontSize: 16,
//
//                             color: viewModel.isDark
//                                 ? LightColor.black
//                                 : DarkColor.white,),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 50,),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   showsellPairList() {
//     return showDialog(
//         barrierDismissible: true,
//         context: context,
//         builder: (context) {
//           return AlertDialog(
//             backgroundColor: DarkColor.filltext,
//             title: Column(
//               children: <Widget>[
//                 Text(
//                   "Select Coin".toUpperCase(),
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       fontSize: 16,
//                       color: viewModel.isDark
//                           ? LightColor.black
//                           : DarkColor.white,
//                       fontFamily: "regular"),
//                 ),
//                 const SizedBox(
//                   height: 10.0,
//                 ),
//                 Divider(
//                   color: viewModel.isDark
//                       ? LightColor.textfieldborder
//                       : DarkColor.textfieldborder,
//                   height: 2,
//                   thickness: 1.5,
//                   indent: 1,
//                   endIndent: 1,
//                 )
//               ],
//             ),
//             content: SizedBox(
//               width: 280,
//               height: 240,
//               child: _sellpairListView(),
//             ),
//           );
//         });
//   }
//
//   Widget _sellpairListView() {
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: toocurrencyy.length,
//       itemBuilder: (context, index) {
//         // String item =
//         //     pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
//         return InkWell(
//           splashColor: const Color(0xFFFFFFFF),
//           onTap: () {
//             setState(() {
//               Navigator.of(context).pop();
//               coinoneText.clear();
//               cointwoText.clear();
//
//               readd = true;
//               currencyTwo = toocurrencyy[index].convertToken.toString();
//               currencyimgTwo = toocurrencyy[index].imgeUrl.toString();
//               //    iscurrr = issres.isTocurrencyCointwo.toString();
//               // loading = true;
//               //      ConvertPricee(currencyOne.toString(),currencyTwo.toString(),iscurrr.toString());
//             });
//           },
//           child: Padding(
//             padding: const EdgeInsets.all(15.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 toocurrencyy[index].imgeUrl.contains('.svg')
//                     ? SvgPicture.network(
//                   toocurrencyy[index].imgeUrl.toString(),
//                   width: 30,
//                   height: 30,
//                 )
//                     : Image.network(
//                   toocurrencyy[index].imgeUrl.toString(),
//                   width: 30,
//                   height: 30,
//                 ),
//
//                 const SizedBox(
//                   width: 10.0,
//                 ),
//                 Align(
//                   alignment: Alignment.center,
//                   child: Text(
//                     toocurrencyy[index].convertToken.toString(),
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: viewModel.isDark
//                           ? LightColor.black
//                           : DarkColor.white,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // getTradePairData() {
//   //   api.fetchLivePriceData().then((LivePriceData res) {
//   //     setState(() {
//   //       loading = false;
//   //       pairDataVal = res.result.market;
//   //       coinOne = pairDataVal[0].pairone.toString();
//   //       coinTwo = pairDataVal[0].pairtwo.toString();
//   //       pairId = pairDataVal[0].pairid.toString();
//   //       pairIdd = pairDataVal[0].pairid.toString();
//   //       coinPair = "$coinOne" + "_$coinTwo";
//   //     });
//   //
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//   // getChangePairData(String id, String type) {
//   //   api.changepair(id,type).then((Changepair res) {
//   //     setState(() {
//   //       loading = false;
//   //       pairResponse = res.result;
//   //       print(pairResponse.toString());
//   //     });
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//
//   Calculatesellamt (String coineone, String cointwo, String amount) {
//     api.conversionRate(coineone,cointwo,amount).then((ConversionRate res) {
//       if(res.status){
//         setState(() {
//           loading = false;
//           amtResponse = res.response;
//           cointwoText.text = amtResponse.getConversion.toString();
//           //print(pairResponse.toString());
//         });
//       }
//       else{
//         // CustomWidget(context: context)
//         //     .showSuccessAlertDialog("Alert", res.message);
//       }
//     }).catchError((Object error) => print(error.toString()));
//   }
//
//   // Calculatemarkett(String id, String amount) {
//   //   api.calculatebuyData(id,amount).then((Calculatemarket res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         martResponse = res.result;
//   //         coinoneText.text = martResponse.totalprice.toString();
//   //         print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//   // Instantbuy(String id, String amount) {
//   //   api.instantbuy(id,amount).then((CommonResponse res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         CustomWidget(context: context)
//   //             .showSuccessAlertDialog("Alert", res.message);
//   //         //   martResponse = res.result;
//   //         //  coinoneText.text = martResponse.totalprice.toString();
//   //         //  print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//   // Calculatebuyamt(String id, String amount) {
//   //   api.calculatesell(id,amount).then((Calculateamtt res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         amtResponse = res.result;
//   //         cointwosellText.text = amtResponse.volume.toString();
//   //         print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//   // Calculatesellmarkett(String id, String amount) {
//   //   api.calculatesellData(id,amount).then((Calculatemarket res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         martResponse = res.result;
//   //         coinonesellText.text = martResponse.totalprice.toString();
//   //         print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//   //
//   // Instantsell(String id, String amount) {
//   //   api.instantsell(id,amount).then((CommonResponse res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         CustomWidget(context: context)
//   //             .showSuccessAlertDialog("Alert", res.message);
//   //         //   martResponse = res.result;
//   //         //  coinoneText.text = martResponse.totalprice.toString();
//   //         //  print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) => print(error.toString()));
//   // }
//
//   SaveConvertt(String coinone , String cointwo, String amount, ThemeModel model1) {
//     api.saveconvert(coinone,cointwo,amount).then((Confirmmodel res) {
//       print("ss"+res.toString());
//       setState(() {
//         loading = false;
//         if(res.status){
//           CustomWidget(context: context).showSuccessAlertDialog(
//               "Alert", res.message, model1);
//         }else{
//           CustomWidget(context: context).showSuccessAlertDialog(
//               "Alert", res.message, model1);
//         }
//       });
//     }).catchError((e){
//       setState(() {
//         loading = false;
//         CustomWidget(context: context).showSuccessAlertDialog(
//             "Alert", e.toString(), model1);
//       });
//     });
//   }
//
//   getConversion(ThemeModel model1,String currency) {
//     api.convert(currency).then((Convertmodel res) async {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       setState(() {
//         loading = false;
//         if(res.status){
//           currencyy = res.response.getAllPair;
//           print("osssss"+currencyy.toString());
//           currencyOne = currencyy[0].token.toString();
//           currencyimgOne = currencyy[0].image.toString();
//           loading = true;
//           ToCurrency(currencyOne);
//         }else{
//           if(res.message.toString().contains('Token has Expired')){
//             prefs.clear().whenComplete((){
//               // CustomDialog().alert(
//               //     title: 'Alert',
//               //     message: res.message.toString(),
//               //     context: context,
//               //     model: model1,
//               //     btn: 'Close',
//               //     onTap: (){
//               //       Navigator.pop(context);
//               //       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Login()), (route) => false);
//               //     }
//               // );
//             }).catchError((e){
//               // CustomDialog().alert(
//               //     title: 'Alert',
//               //     message: res.message.toString(),
//               //     context: context,
//               //     model: model1,
//               //     btn: 'Close',
//               //     onTap: (){
//               //       Navigator.pop(context);
//               //       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Login()), (route) => false);
//               //     }
//               // );
//             });
//           }else{
//             // CustomDialog().alert(
//             //     title: 'Alert',
//             //     message: res.message.toString(),
//             //     context: context,
//             //     model: model1,
//             //     btn: 'Close',
//             //     onTap: (){
//             //       Navigator.pop(context);
//             //     }
//             // );
//           }
//         }
//         // currencyTwo = currencyy[0].fromcurr.toString();
//       });
//     }).catchError((e){
//       setState(() {
//         loading = false;
//         // CustomDialog().alert(
//         //     title: 'Error',
//         //     message: e.toString(),
//         //     context: context,
//         //     model: model1,
//         //     btn: 'Close',
//         //     onTap: (){
//         //       Navigator.pop(context);
//         //     }
//         // );
//       });
//     });
//   }
//
//   ToCurrency(String coin) {
//     api.Tocurrency(coin).then((Tocurrencyy res) {
//       setState(() {
//         loading = false;
//       //  issres = res.result;
//         toocurrencyy = res.response;
//         currencyTwo = toocurrencyy.first.convertToken.toString();
//         currencyimgTwo = toocurrencyy[0].imgeUrl.toString();
//         Calculatesellamt(currencyOne,currencyTwo,"1");
//        // istoo = res.result.isTocurrencyCointwo.toString();
//       //  print("oss"+toocurrencyy.toString());
//        // loading = true;
//         //ConvertPricee(coin, toocurrencyy.first.toCurr.toString(), istoo);
//         // currencyOne = currencyy[0].fromcurr.toString();
//         // currencyTwo = currencyy[0].fromcurr.toString();
//       });
//
//     }).catchError((Object error) {
//       setState(() {
//         loading = false;
//       });
//       print(error.toString());
//     });
//   }
//
//   // ConvertPricee(String from, String toCurrency,String istoCurrency) {
//   //   api.convPrice(from,toCurrency,istoCurrency).then((Convertprice res) {
//   //     if(res.success){
//   //       setState(() {
//   //         loading = false;
//   //         convertResponse = res.result;
//   //         convprice = convertResponse.convprice.toString();
//   //         //coinoneText.text = martResponse.totalprice.toString();
//   //         print(pairResponse.toString());
//   //       });
//   //     }
//   //     else{
//   //       setState(() {
//   //         loading = false;
//   //       });
//   //       CustomWidget(context: context)
//   //           .showSuccessAlertDialog("Alert", res.message);
//   //     }
//   //   }).catchError((Object error) {
//   //     setState(() {
//   //       loading = false;
//   //     });
//   //     print(error.toString());
//   //   });
//   // }
//
// }


// ignore_for_file: file_names, camel_case_types, non_constant_identifier_names, avoid_print, prefer_interpolation_to_compose_strings

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../api/api_utils.dart';
import '../../api/model/ToCurrency.dart';
import '../../api/model/confirmmodel.dart';
import '../../api/model/conversionRate.dart';
import '../../api/model/convert.dart';
import '../../custom/colors.dart';
import '../../custom/custom_widget.dart';
import '../../custom/customappbar.dart';
import '../../custom/custombuttons.dart';
import '../../widgets/darkcolor.dart';
import '../../widgets/lightcolor.dart';
import '../../widgets/theme_model.dart';

class conversion extends StatefulWidget {

  const conversion({super.key});
  @override
  State<conversion> createState() => _basicExchangeState();

}

class _basicExchangeState extends State<conversion> with SingleTickerProviderStateMixin {


  ThemeModel viewModel = ThemeModel();
//  isresult issres;
  // List<LivePriceResult> pairDataVal = [];
  List<GetAllPair> currencyy = [];
  List<curlist> toocurrencyy = [];
  // pairres pairResponse;
  calamt? amtResponse;
  String convprice = "0";
  String istoo = "0";
  //calmart martResponse;
  //convpricee convertResponse;
  final convertKey = GlobalKey<FormState>();
  TextEditingController coinonesellText = TextEditingController();
  TextEditingController coinoneText = TextEditingController();
  TextEditingController cointwosellText = TextEditingController();
  TextEditingController cointwoText = TextEditingController();
  FocusNode coinoneFocus = FocusNode();
  FocusNode coinonesellFocus = FocusNode();
  FocusNode cointwoFocus = FocusNode();
  FocusNode cointwosellFocus = FocusNode();
  String coinOne;
  String currencyOne = "USDT";
  String currencyimgOne = "";
  String coinTwo;
  String currencyTwo = "USDT";
  String currencyimgTwo = "";
  String iscurrr = "USDT";
  String pairId = "";
  String pairIdd = "";
  String coinPair = "";
  String fromAmount = "";
  String ToAmount = "";
  String conversionn = "";
  String inverse = "";
  String livee = "";
  bool loading = false;
  bool readd = false;
  bool tocurrencies = false;
  ApiUtils api = ApiUtils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loading = true;
    getConversion(viewModel,"BTC");
    coinoneText.clear();
    cointwoText.clear();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          loadTradeUi(),
          loading
              ? CustomWidget(context: context)
              .loadingIndicator()
              : Container()
        ],
      ),
    );
  }


  Widget loadTradeUi() {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeModel())],
      child: Consumer<ThemeModel>(
        builder: (context, model1, _) {
          //loginModel = model;
          viewModel = model1;
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle(
                statusBarColor: model1.isDark
                    ? LightColor.app_background
                    : DarkColor.app_background,
                statusBarIconBrightness:
                model1.isDark ? Brightness.dark : Brightness.light),
          );
          return Scaffold(
            backgroundColor:DarkColor.app_background,
            appBar: customAppbar( 'Crypto Converter', context),
            body:  Conversion(model1),
          );
        },
      ),
    );

  }

  Widget Conversion(model1){
    return SingleChildScrollView(
      child: Form(
        key: convertKey,
        child: Column(
          children: [
            const SizedBox(height: 10.0,),

            Container(
              height: 240,
              width: MediaQuery.of(context).size.width - 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
                color:  DarkColor.filltext,
              ),
              child: Column(
                //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 20.0),
                            child: Text(
                              "From            ",
                              style:  GoogleFonts.getFont(
                                  "Fira Sans",
                                  color: model1
                                      .isDark
                                      ? LightColor
                                      .black
                                      : DarkColor
                                      .white,
                                  fontSize: 14.0),
                            ),
                          ),
                          SizedBox(
                            width: 120,
                            child: TextFormField(
                              //readOnly: readd? false:true,
                              textAlign: TextAlign.start,
                              keyboardType: TextInputType.text,
                              controller: coinoneText,
                              focusNode: coinoneFocus,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16.sp,
                                color: DarkColor.white,
                              ),
                              decoration:
                              InputDecoration(
                                filled: true,
                                fillColor:
                                DarkColor.filltext,
                                hintText:
                                "Enter Amount",
                                hintStyle: GoogleFonts.lexendDeca(
                                  fontSize: 15.sp,
                                  color: AppColors.underline,
                                ),
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                  borderSide: BorderSide.none,
                                ),
                                //     UnderlineInputBorder(
                                //   borderSide: BorderSide(
                                //       color: AppColors
                                //           .text3_color,
                                //       width:
                                //           1.5),
                                //   //  when the TextFormField in focused
                                // ),
                                // focusedBorder:
                                //     UnderlineInputBorder(
                                //   borderSide: BorderSide(
                                //       width:
                                //           0.5,
                                //       color: AppColors
                                //           .h),
                                //   //  when the TextFormField in focused
                                // ),
                                errorBorder:
                                const OutlineInputBorder(
                                  borderSide: BorderSide(
                                      width:
                                      0.5,
                                      color: Colors
                                          .red),
                                  //  when the TextFormField in focused
                                ),
                                // filled: true,
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical:
                                    15.0,
                                    horizontal:
                                    10.0),
                              ),
                              onChanged: (valuee){
                                setState(() {
                                  fromAmount = valuee.toString();
                                });
                                Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
                                // if(valuee.isNotEmpty){
                                //   Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
                                // }else{
                                //   cointwoText.clear();
                                // }
                              },
                              // onFieldSubmitted:
                              //     (term) {
                              //   emailFocus.unfocus();
                              //   FocusScope.of(context).requestFocus(passFocus);
                              // },
                              // validator:
                              //     (value) {
                              //   if (value.isEmpty) {
                              //     return "From Amount is required";
                              //   }
                              //   return null;
                              // }
                            ),
                          )
                        ],
                      ),
                      Column(
                        children: [

                          // Padding(
                          //   padding: const EdgeInsets.only(right: 60.0),
                          //   child: Text(
                          //     "Balance",
                          //     style:  GoogleFonts.getFont(
                          //         "Fira Sans",
                          //         color: model1
                          //             .isDark
                          //             ? LightColor
                          //             .black
                          //             : DarkColor
                          //             .white,
                          //         fontSize: 14.0),
                          //   ),
                          // ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10.0,top: 10.0,bottom: 10.0),
                            child: Container(
                              width: 100.0,
                              height: 35.0,
                              decoration: BoxDecoration(
                                  color: DarkColor.v,
                                  borderRadius: BorderRadius.circular(10.0)
                              ),

                              child: GestureDetector(
                                // color:   model1.isDark
                                //     ? LightColor.lim
                                //     : DarkColor.limm,
                                // shape: RoundedRectangleBorder(
                                //   borderRadius: BorderRadius.circular(5.0),
                                // ),
                                child: Row(
                                  //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const SizedBox(width: 10.0,),
                                    currencyimgOne.toString() == "" ?
                                    SvgPicture.asset(
                                      'assets/others/admin.svg',
                                      color: Colors.white,
                                      height: 2.h,
                                      width: 2.w,
                                    )
                                        :
                                    currencyimgOne.contains('.svg')
                                        ? SvgPicture.network(
                                      currencyimgOne.toString(),
                                      width: 25,
                                      height: 25,
                                    )
                                        : Image.network(
                                      currencyimgOne.toString(),
                                      width: 25,
                                      height: 25,
                                    ),
                                    const SizedBox(width: 10.0,),
                                    Text(
                                      (currencyOne).toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: model1.isDark
                                            ? LightColor.black
                                            : DarkColor.white,
                                      ),
                                    ),
                                    Icon(
                                      Icons.expand_more,
                                      color: model1.isDark
                                          ? LightColor.black
                                          : DarkColor.white,
                                    )
                                  ],
                                ),
                                onTap: () {
                                  showPairList();
                                },
                              ),
                            ),
                          ),
                        ],
                      )

                    ],
                  ),
                  const SizedBox(height: 20,),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 20.0,),
                      Container(
                          height:0.5,
                          width: MediaQuery.of(context).size.width / 2.5,
                          color:  LightColor.black
                      ),
                      SvgPicture.asset(
                        'assets/basic/swap.svg',
                        height: 30,
                      ),
                      Container(
                          height: 0.5,
                          width: MediaQuery.of(context).size.width / 2.5,
                          color:  LightColor.black
                      ),
                    ],
                  ),
                  const SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 30.0),
                            child: Text(
                              "To           ",
                              style:  GoogleFonts.getFont(
                                  "Fira Sans",
                                  color: model1
                                      .isDark
                                      ? LightColor
                                      .black
                                      : DarkColor
                                      .white,
                                  fontSize: 14.0),
                            ),
                          ),
                          SizedBox(
                            width: 120,
                            child: TextFormField(
                              readOnly: true,
                              textAlign:
                              TextAlign
                                  .start,
                              keyboardType:
                              TextInputType.text,
                              controller: cointwoText,
                              focusNode: cointwoFocus,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 16.sp,
                                color: DarkColor.white,
                              ),
                              decoration:
                              InputDecoration(
                                filled: true,
                                fillColor:
                                DarkColor.filltext,
                                hintText:
                                "Enter Amount",
                                hintStyle: GoogleFonts.lexendDeca(
                                  fontSize: 15.sp,
                                  color: AppColors.underline,
                                ),
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(15.0)),
                                  borderSide: BorderSide.none,
                                ),
                                //     UnderlineInputBorder(
                                //   borderSide: BorderSide(
                                //       color: AppColors
                                //           .text3_color,
                                //       width:
                                //           1.5),
                                //   //  when the TextFormField in focused
                                // ),
                                // focusedBorder:
                                //     UnderlineInputBorder(
                                //   borderSide: BorderSide(
                                //       width:
                                //           0.5,
                                //       color: AppColors
                                //           .h),
                                //   //  when the TextFormField in focused
                                // ),
                                errorBorder:
                                const OutlineInputBorder(
                                  borderSide: BorderSide(
                                      width:
                                      0.5,
                                      color: Colors
                                          .red),
                                  //  when the TextFormField in focused
                                ),
                                // filled: true,
                                isDense: true,
                                contentPadding:
                                const EdgeInsets
                                    .symmetric(
                                    vertical:
                                    15.0,
                                    horizontal:
                                    10.0),
                              ),
                              onFieldSubmitted:
                                  (term) {
                                // emailFocus.unfocus();
                                // FocusScope.of(context).requestFocus(passFocus);
                              },
                              // validator:
                              //     (value) {
                              //   if (value
                              //       .isEmpty) {
                              //     return "To Amount is required";
                              //   }
                              //   return null;
                              // }
                            ),
                          )

                        ],
                      ),
                      Column(
                        children: [
                          // Padding(
                          //   padding: const EdgeInsets.only(right: 60.0),
                          //   child: Text(
                          //     "Balance",
                          //     style:  GoogleFonts.getFont(
                          //         "Fira Sans",
                          //         color: model1
                          //             .isDark
                          //             ? LightColor
                          //             .black
                          //             : DarkColor
                          //             .white,
                          //         fontSize: 14.0),
                          //   ),
                          // ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10.0,top: 10.0,bottom: 10.0),
                            child: Container(
                              width: 100.0,
                              height: 35.0,
                              decoration: BoxDecoration(
                                  color: DarkColor.v,
                                  borderRadius: BorderRadius.circular(10.0)
                              ),


                              child: GestureDetector(
                                // color:   model1.isDark
                                //     ? LightColor.lim
                                //     : DarkColor.limm,
                                // shape: RoundedRectangleBorder(
                                //   borderRadius: BorderRadius.circular(5.0),
                                // ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const SizedBox(width: 4.0,),
                                    currencyimgTwo.toString() == "" ?
                                    SvgPicture.asset(
                                      'assets/others/admin.svg',
                                      color: Colors.white,
                                      height: 2.h,
                                      width: 2.w,
                                    ) :
                                    currencyimgTwo.contains('.svg')
                                        ? SvgPicture.network(
                                      currencyimgTwo.toString(),
                                      width: 25,
                                      height: 25,
                                    )
                                        : Image.network(
                                      currencyimgTwo.toString(),
                                      width: 25,
                                      height: 25,
                                    ),
                                    const SizedBox(width: 5.0,),
                                    Text(
                                      (currencyTwo).toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: model1.isDark
                                            ? LightColor.black
                                            : DarkColor.white,
                                      ),
                                    ),
                                    Icon(
                                      Icons.expand_more,
                                      color: model1.isDark
                                          ? LightColor.black
                                          : DarkColor.white,
                                    )
                                  ],
                                ),
                                onTap: () {
                                  //  tocurrencies == true ?
                                  showsellPairList() ;
                                  //: SizedBox();
                                },
                              ),
                            ),
                          ),
                        ],
                      )

                    ],
                  ),
                ],
              ),
            ),

            // Align(
            //   alignment: Alignment.topLeft,
            //   child: Padding(
            //     padding: const EdgeInsets.only(left: 30.0,),
            //     child: Text(
            //       "From Currency",
            //       style:  GoogleFonts.getFont(
            //           "Fira Sans",
            //           color: model1
            //               .isDark
            //               ? LightColor
            //               .black
            //               : DarkColor
            //               .white,
            //           fontSize: 14.0),
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Padding(
            //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            //   child: new SizedBox(
            //     height: 40.0,
            //     width: MediaQuery.of(context).size.width,
            //     child:  GestureDetector(
            //       // color:   model1.isDark
            //       //     ? LightColor.lim
            //       //     : DarkColor.limm,
            //       // shape: RoundedRectangleBorder(
            //       //   borderRadius: BorderRadius.circular(5.0),
            //       // ),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           Text(
            //             (currencyOne).toUpperCase(),
            //             style: TextStyle(
            //               color: model1.isDark
            //                   ? LightColor.black
            //                   : DarkColor.white,
            //             ),
            //           ),
            //           Icon(
            //             Icons.expand_more,
            //             color: model1.isDark
            //                 ? LightColor.black
            //                 : DarkColor.white,
            //           )
            //         ],
            //       ),
            //       onTap: () {
            //         showPairList();
            //       },
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Align(
            //   alignment: Alignment.topLeft,
            //   child: Padding(
            //     padding: const EdgeInsets.only(left: 30.0,),
            //     child: Text(
            //       "To Currency",
            //       style:  GoogleFonts.getFont(
            //           "Fira Sans",
            //           color: model1
            //               .isDark
            //               ? LightColor
            //               .black
            //               : DarkColor
            //               .white,
            //           fontSize: 14.0),
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Padding(
            //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            //   child: new SizedBox(
            //     height: 40.0,
            //     width: MediaQuery.of(context).size.width,
            //     child:  GestureDetector(
            //       // color:   model1.isDark
            //       //     ? LightColor.lim
            //       //     : DarkColor.limm,
            //       // shape: RoundedRectangleBorder(
            //       //   borderRadius: BorderRadius.circular(5.0),
            //       // ),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           Text(
            //             (currencyTwo).toUpperCase(),
            //             style: TextStyle(
            //               color: model1.isDark
            //                   ? LightColor.black
            //                   : DarkColor.white,
            //             ),
            //           ),
            //           Icon(
            //             Icons.expand_more,
            //             color: model1.isDark
            //                 ? LightColor.black
            //                 : DarkColor.white,
            //           )
            //         ],
            //       ),
            //       onTap: () {
            //       //  tocurrencies == true ?
            //         showsellPairList() ;
            //             //: SizedBox();
            //       },
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Align(
            //   alignment: Alignment.topLeft,
            //   child: Padding(
            //     padding: const EdgeInsets.only(left: 30.0,),
            //     child: Text(
            //       "From Amount",
            //       style:  GoogleFonts.getFont(
            //           "Fira Sans",
            //           color: model1
            //               .isDark
            //               ? LightColor
            //               .black
            //               : DarkColor
            //               .white,
            //           fontSize: 14.0),
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Padding(
            //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            //   child: TextFormField(
            //     //readOnly: readd? false:true,
            //       textAlign: TextAlign.start,
            //       keyboardType: TextInputType.text,
            //       controller: coinoneText,
            //       focusNode: coinoneFocus,
            //       style: GoogleFonts.lexendDeca(
            //         fontSize: 16.sp,
            //         color: DarkColor.white,
            //       ),
            //       decoration:
            //       InputDecoration(
            //         filled: true,
            //         fillColor:
            //       DarkColor.filltext,
            //         hintText:
            //         "Enter Amount",
            //         hintStyle: GoogleFonts.lexendDeca(
            //           fontSize: 15.sp,
            //           color: AppColors.underline,
            //         ),
            //         border: const OutlineInputBorder(
            //           borderRadius: BorderRadius.all(Radius.circular(15.0)),
            //           borderSide: BorderSide.none,
            //         ),
            //         //     UnderlineInputBorder(
            //         //   borderSide: BorderSide(
            //         //       color: AppColors
            //         //           .text3_color,
            //         //       width:
            //         //           1.5),
            //         //   //  when the TextFormField in focused
            //         // ),
            //         // focusedBorder:
            //         //     UnderlineInputBorder(
            //         //   borderSide: BorderSide(
            //         //       width:
            //         //           0.5,
            //         //       color: AppColors
            //         //           .h),
            //         //   //  when the TextFormField in focused
            //         // ),
            //         errorBorder:
            //         OutlineInputBorder(
            //           borderSide: BorderSide(
            //               width:
            //               0.5,
            //               color: Colors
            //                   .red),
            //           //  when the TextFormField in focused
            //         ),
            //         // filled: true,
            //         isDense: true,
            //         contentPadding: new EdgeInsets.symmetric(
            //             vertical:
            //             15.0,
            //             horizontal:
            //             10.0),
            //       ),
            //       onChanged: (valuee){
            //         print(valuee.toString());
            //         Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
            //         // if(valuee.isNotEmpty){
            //         //   Calculatesellamt(currencyOne,currencyTwo,valuee.toString());
            //         // }else{
            //         //   cointwoText.clear();
            //         // }
            //       },
            //       // onFieldSubmitted:
            //       //     (term) {
            //       //   emailFocus.unfocus();
            //       //   FocusScope.of(context).requestFocus(passFocus);
            //       // },
            //       validator:
            //           (value) {
            //         if (value.isEmpty) {
            //           return "From Amount is required";
            //         }
            //         return null;
            //       }),
            // ),
            // SizedBox(height: 10.0,),
            // Align(
            //   alignment: Alignment.topLeft,
            //   child: Padding(
            //     padding: const EdgeInsets.only(left: 30.0,),
            //     child: Text(
            //       "To Amount",
            //       style:  GoogleFonts.getFont(
            //           "Fira Sans",
            //           color: model1
            //               .isDark
            //               ? LightColor
            //               .black
            //               : DarkColor
            //               .white,
            //           fontSize: 14.0),
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10.0,),
            // Padding(
            //   padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            //   child: TextFormField(
            //       readOnly: true,
            //       textAlign:
            //       TextAlign
            //           .start,
            //       keyboardType:
            //       TextInputType.text,
            //       controller: cointwoText,
            //       focusNode: cointwoFocus,
            //       style: GoogleFonts.lexendDeca(
            //         fontSize: 16.sp,
            //         color: DarkColor.white,
            //       ),
            //       decoration:
            //       InputDecoration(
            //         filled: true,
            //         fillColor:
            //        DarkColor.filltext,
            //         hintText:
            //         "Enter Amount",
            //         hintStyle: GoogleFonts.lexendDeca(
            //           fontSize: 15.sp,
            //           color: AppColors.underline,
            //         ),
            //         border: const OutlineInputBorder(
            //           borderRadius: BorderRadius.all(Radius.circular(15.0)),
            //           borderSide: BorderSide.none,
            //         ),
            //         //     UnderlineInputBorder(
            //         //   borderSide: BorderSide(
            //         //       color: AppColors
            //         //           .text3_color,
            //         //       width:
            //         //           1.5),
            //         //   //  when the TextFormField in focused
            //         // ),
            //         // focusedBorder:
            //         //     UnderlineInputBorder(
            //         //   borderSide: BorderSide(
            //         //       width:
            //         //           0.5,
            //         //       color: AppColors
            //         //           .h),
            //         //   //  when the TextFormField in focused
            //         // ),
            //         errorBorder:
            //         OutlineInputBorder(
            //           borderSide: BorderSide(
            //               width:
            //               0.5,
            //               color: Colors
            //                   .red),
            //           //  when the TextFormField in focused
            //         ),
            //         // filled: true,
            //         isDense: true,
            //         contentPadding:
            //         new EdgeInsets
            //             .symmetric(
            //             vertical:
            //             15.0,
            //             horizontal:
            //             10.0),
            //       ),
            //       onFieldSubmitted:
            //           (term) {
            //         // emailFocus.unfocus();
            //         // FocusScope.of(context).requestFocus(passFocus);
            //       },
            //       validator:
            //           (value) {
            //         if (value
            //             .isEmpty) {
            //           return "To Amount is required";
            //         }
            //         return null;
            //       }),
            // ),

            const SizedBox(height: 30.0,),

            // Text("1 "+currencyOne.toString()+ " = "+amtResponse.livePrice.toString()),
            //   SizedBox(height: 10.0,),

            Padding(
              padding: const EdgeInsets.only(left: 30.0,right: 30.0),
              child: GestureDetector(
                onTap: (){
                  if(convertKey.currentState.validate()){
                    setState(() {
                      //  loading = true;
                      showconversionDialog("","",model1);

                    });
                  }
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50.0,
                  // margin: EdgeInsets.only(left: 10.0, right: 10.0),
                  //   padding: EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [
                      AppColors.button1_color,
                      AppColors.button1_color
                    ], begin: Alignment.topLeft, end: Alignment.topRight),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: const Center(
                    child: Text(
                      "Convert",
                      style: TextStyle(
                          color: AppColors.text1_color,
                          fontSize: 18,
                          fontWeight: FontWeight.w400
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30,),
            Text(
              "Convert BTC(Bitcoin) to other currencies",
              style: GoogleFonts.lexendDeca(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: model1.isDark
                    ? LightColor.black
                    : LightColor.black,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20,),
            coinListView()

          ],
        ),
      ),
    );
  }

  Widget Sell(model1){
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10.0,),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 30.0,),
              child: Text(
                "Select Pair",
                style:  GoogleFonts.getFont(
                    "Fira Sans",
                    color: model1
                        .isDark
                        ? LightColor
                        .black
                        : DarkColor
                        .white,
                    fontSize: 14.0),
              ),
            ),
          ),
          const SizedBox(height: 10.0,),
          Padding(
            padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            child: SizedBox(
              height: 40.0,
              width: MediaQuery.of(context).size.width,
              child:  GestureDetector(
                // color:   model1.isDark
                //     ? LightColor.lim
                //     : DarkColor.limm,
                // shape: RoundedRectangleBorder(
                //   borderRadius: BorderRadius.circular(5.0),
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      ("$coinOne/$coinTwo").toUpperCase(),
                      style: TextStyle(
                        color: model1.isDark
                            ? LightColor.black
                            : DarkColor.white,
                      ),
                    ),
                    Icon(
                      Icons.expand_more,
                      color: model1.isDark
                          ? LightColor.black
                          : DarkColor.white,
                    )
                  ],
                ),
                onTap: () {
                  showsellPairList();
                },
              ),
            ),
          ),
          const SizedBox(height: 10.0,),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 30.0,),
              child: Text(
                coinTwo.toString(),
                style:  GoogleFonts.getFont(
                    "Fira Sans",
                    color: model1
                        .isDark
                        ? LightColor
                        .black
                        : DarkColor
                        .white,
                    fontSize: 14.0),
              ),
            ),
          ),
          const SizedBox(height: 10.0,),
          Padding(
            padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            child: TextFormField(
                textAlign:
                TextAlign
                    .start,
                keyboardType:
                TextInputType
                    .text,
                controller: coinonesellText,
                focusNode: coinonesellFocus,
                style: GoogleFonts
                    .getFont(
                  "Fira Sans",
                  fontSize: 18,
                  //   fontFamily: "TitillumWeb",
                  // color: model1
                  //         .isDark
                  //     ? LightColor
                  //         .black
                  //     : DarkColor
                  //         .white,
                  color: model1
                      .isDark
                      ? LightColor
                      .black
                      : DarkColor
                      .primary,
                ),
                decoration:
                InputDecoration(
                  filled: true,
                  fillColor:
                  DarkColor.filltext,
                  hintText:
                  "Enter Amount",
                  hintStyle: GoogleFonts.getFont(
                      "Fira Sans",
                      fontSize:
                      14,
                      //   fontFamily: "TitillumWeb",
                      color: AppColors
                          .bot2_color),
                  // enabledBorder:
                  // OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //       color: model1.isDark
                  //           ? LightColor.lim
                  //           : DarkColor.limm,
                  //       width:
                  //       1.0),
                  // ),
                  // focusedBorder: OutlineInputBorder(
                  //     borderSide: BorderSide(
                  //         color: model1.isDark
                  //             ? LightColor.lim
                  //             : DarkColor.limm,
                  //         width:
                  //         1.0),
                  //     borderRadius:
                  //     BorderRadius.circular(
                  //         10.0)),
                  border:
                  const OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .vertical(),
                  ),

                  //     UnderlineInputBorder(
                  //   borderSide: BorderSide(
                  //       color: AppColors
                  //           .text3_color,
                  //       width:
                  //           1.5),
                  //   //  when the TextFormField in focused
                  // ),
                  // focusedBorder:
                  //     UnderlineInputBorder(
                  //   borderSide: BorderSide(
                  //       width:
                  //           0.5,
                  //       color: AppColors
                  //           .h),
                  //   //  when the TextFormField in focused
                  // ),
                  errorBorder:
                  const OutlineInputBorder(
                    borderSide: BorderSide(
                        width:
                        0.5,
                        color: Colors
                            .red),
                    //  when the TextFormField in focused
                  ),
                  // filled: true,
                  isDense: true,
                  contentPadding:
                  const EdgeInsets
                      .symmetric(
                      vertical:
                      15.0,
                      horizontal:
                      10.0),
                ),
                // onFieldSubmitted:
                //     (term) {
                //   emailFocus.unfocus();
                //   FocusScope.of(context).requestFocus(passFocus);
                // },
                onChanged: (amount){
                  cointwosellText.clear();
                  // Calculatebuyamt(pairIdd.toString(),amount.toString());
                },
                validator:
                    (value) {
                  if (value
                      .isEmpty) {
                    return "Please enter email";
                  }
                  return null;
                }),
          ),
          const SizedBox(height: 10.0,),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 30.0,),
              child: Text(
                coinOne.toString(),
                style:  GoogleFonts.getFont(
                    "Fira Sans",
                    color: model1
                        .isDark
                        ? LightColor
                        .black
                        : DarkColor
                        .white,
                    fontSize: 14.0),
              ),
            ),
          ),
          const SizedBox(height: 10.0,),
          Padding(
            padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            child: TextFormField(
                textAlign:
                TextAlign
                    .start,
                keyboardType:
                TextInputType
                    .text,
                controller: cointwosellText,
                focusNode: cointwosellFocus,
                style: GoogleFonts
                    .getFont(
                  "Fira Sans",
                  fontSize: 18,
                  //   fontFamily: "TitillumWeb",
                  // color: model1
                  //         .isDark
                  //     ? LightColor
                  //         .black
                  //     : DarkColor
                  //         .white,
                  color: model1
                      .isDark
                      ? LightColor
                      .black
                      : DarkColor
                      .primary,
                ),
                decoration:
                InputDecoration(
                  filled: true,
                  fillColor:
                  DarkColor.filltext,
                  hintText:
                  "Enter Amount",
                  hintStyle: GoogleFonts.getFont(
                      "Fira Sans",
                      fontSize:
                      14,
                      //   fontFamily: "TitillumWeb",
                      color: AppColors
                          .bot2_color),
                  //  enabledBorder:
                  // OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //       color: model1.isDark
                  //           ? LightColor.lim
                  //           : DarkColor.limm,
                  //       width:
                  //       1.0),
                  // ),
                  // focusedBorder: OutlineInputBorder(
                  //     borderSide: BorderSide(
                  //         color: model1.isDark
                  //             ? LightColor.lim
                  //             : DarkColor.limm,
                  //         width:
                  //         1.0),
                  //     borderRadius:
                  //     BorderRadius.circular(
                  //         10.0)),
                  border:
                  const OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .vertical(),
                  ),

                  //     UnderlineInputBorder(
                  //   borderSide: BorderSide(
                  //       color: AppColors
                  //           .text3_color,
                  //       width:
                  //           1.5),
                  //   //  when the TextFormField in focused
                  // ),
                  // focusedBorder:
                  //     UnderlineInputBorder(
                  //   borderSide: BorderSide(
                  //       width:
                  //           0.5,
                  //       color: AppColors
                  //           .h),
                  //   //  when the TextFormField in focused
                  // ),
                  errorBorder:
                  const OutlineInputBorder(
                    borderSide: BorderSide(
                        width:
                        0.5,
                        color: Colors
                            .red),
                    //  when the TextFormField in focused
                  ),
                  // filled: true,
                  isDense: true,
                  contentPadding:
                  const EdgeInsets
                      .symmetric(
                      vertical:
                      15.0,
                      horizontal:
                      10.0),
                ),
                onFieldSubmitted:
                    (term) {
                  // emailFocus.unfocus();
                  // FocusScope.of(context).requestFocus(passFocus);
                },
                onChanged: (marr){
                  coinonesellText.clear();
                  // Calculatesellmarkett(pairIdd.toString(),marr.toString());
                },
                validator:
                    (value) {
                  if (value
                      .isEmpty) {
                    return "Please enter email";
                  }
                  return null;
                }),
          ),
          const SizedBox(height: 10.0,),
          Padding(
            padding: const EdgeInsets.only(left: 30.0,right: 30.0),
            child: GestureDetector(
              onTap: (){
                setState(() {
                  // Instantsell(pairIdd.toString(),cointwosellText.text.toString());
                });
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 35.0,
                // margin: EdgeInsets.only(left: 10.0, right: 10.0),
                //   padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    AppColors.red,
                    AppColors.red
                  ], begin: Alignment.topLeft, end: Alignment.topRight),
                  // borderRadius: BorderRadius.circular(25.0),
                ),
                child: const Center(
                  child: Text(
                    "Sell",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  showPairList()  {
    return showDialog(
        barrierDismissible: true,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: DarkColor.filltext,
            title: Column(
              children: <Widget>[
                Text(
                  "Select Coin".toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: viewModel.isDark
                          ? LightColor.black
                          : DarkColor.white,
                      fontFamily: "regular"),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Divider(
                  color: viewModel.isDark
                      ? LightColor.textfieldborder
                      : DarkColor.textfieldborder,
                  height: 2,
                  thickness: 1.5,
                  indent: 1,
                  endIndent: 1,
                )
              ],
            ),
            content: SizedBox(
              width: 280,
              height: 240,
              child: _pairListView(),
            ),
          );
        });
  }

  Widget _pairListView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: currencyy.length,
      itemBuilder: (context, index) {
        // String item = pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
        return InkWell(
          splashColor: const Color(0xFFFFFFFF),
          onTap: () {
            setState(() {
              Navigator.of(context).pop();
              tocurrencies = true;
              //pairId = pairDataVal[index].pairid.toString();
              currencyOne = currencyy[index].token.toString();
              currencyimgOne = currencyy[index].image.toString();
              print("vkkkkk"+currencyimgOne.toString());
              coinoneText.clear();
              cointwoText.clear();
              loading = true;
              ToCurrency(currencyOne.toString());
              // coinTwo = pairDataVal[index].pairtwo;
              //  getChangePairData(pairDataVal[index].pairid.toString(),"buy");
              // type = pairDataVal[index].type.toString();
              // getOrderBookFromApi(coinOne, coinTwo);
              //  print(pairId);
              // coinPair = "$coinOne" + "_$coinTwo";
              //  orderDataVal = [];
              //  loading = true;
              //   socketCall();
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                currencyy[index].image.contains('.svg')
                    ? SvgPicture.network(
                  currencyy[index].image.toString(),
                  width: 30,
                  height: 30,
                )
                    : Image.network(
                  currencyy[index].image.toString(),
                  width: 30,
                  height: 30,
                ),
                const SizedBox(width: 10.0,),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    currencyy[index].token.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      color: viewModel.isDark
                          ? LightColor.black
                          : DarkColor.white,),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget coinListView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: currencyy.length,
      itemBuilder: (context, index) {
        // String item = pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
        return Container(
          decoration: BoxDecoration(
            color: index.isEven ?  DarkColor.filltext : Colors.transparent ,

          ),
          child: InkWell(
            splashColor: const Color(0xFFFFFFFF),
            onTap: () {

            },
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                          width: 0.4, //
                          color: AppColors.black//                <--- border width here
                      ),

                    ),

                    child: currencyy[index].image.contains('.svg')
                        ? SvgPicture.network(
                      currencyy[index].image.toString(),
                      width: 30,
                      height: 30,
                    )
                        : Image.network(
                      currencyy[index].image.toString(),
                      width: 30,
                      height: 30,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 150.0,
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          currencyy[index].name.toString(),
                          style: TextStyle(
                            fontSize: 16,

                            color: viewModel.isDark
                                ? LightColor.black
                                : DarkColor.white,),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 50,),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  showsellPairList() {
    return showDialog(
        barrierDismissible: true,
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: DarkColor.filltext,
            title: Column(
              children: <Widget>[
                Text(
                  "Select Coin".toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: viewModel.isDark
                          ? LightColor.black
                          : DarkColor.white,
                      fontFamily: "regular"),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Divider(
                  color: viewModel.isDark
                      ? LightColor.textfieldborder
                      : DarkColor.textfieldborder,
                  height: 2,
                  thickness: 1.5,
                  indent: 1,
                  endIndent: 1,
                )
              ],
            ),
            content: SizedBox(
              width: 280,
              height: 240,
              child: _sellpairListView(),
            ),
          );
        });
  }

  Widget _sellpairListView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: toocurrencyy.length,
      itemBuilder: (context, index) {
        // String item =
        //     pairDataVal[index].pairone + "/" + pairDataVal[index].pairtwo;
        return InkWell(
          splashColor: const Color(0xFFFFFFFF),
          onTap: () {
            setState(() {
              Navigator.of(context).pop();
              coinoneText.clear();
              cointwoText.clear();

              readd = true;
              currencyTwo = toocurrencyy[index].convertToken.toString();
              currencyimgTwo = toocurrencyy[index].imgeUrl.toString();
              //    iscurrr = issres.isTocurrencyCointwo.toString();
              // loading = true;
              //      ConvertPricee(currencyOne.toString(),currencyTwo.toString(),iscurrr.toString());
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                toocurrencyy[index].imgeUrl.contains('.svg')
                    ? SvgPicture.network(
                  toocurrencyy[index].imgeUrl.toString(),
                  width: 30,
                  height: 30,
                )
                    : Image.network(
                  toocurrencyy[index].imgeUrl.toString(),
                  width: 30,
                  height: 30,
                ),

                const SizedBox(
                  width: 10.0,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    toocurrencyy[index].convertToken.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      color: viewModel.isDark
                          ? LightColor.black
                          : DarkColor.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // getTradePairData() {
  //   api.fetchLivePriceData().then((LivePriceData res) {
  //     setState(() {
  //       loading = false;
  //       pairDataVal = res.result.market;
  //       coinOne = pairDataVal[0].pairone.toString();
  //       coinTwo = pairDataVal[0].pairtwo.toString();
  //       pairId = pairDataVal[0].pairid.toString();
  //       pairIdd = pairDataVal[0].pairid.toString();
  //       coinPair = "$coinOne" + "_$coinTwo";
  //     });
  //
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //
  // getChangePairData(String id, String type) {
  //   api.changepair(id,type).then((Changepair res) {
  //     setState(() {
  //       loading = false;
  //       pairResponse = res.result;
  //       print(pairResponse.toString());
  //     });
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //

  Calculatesellamt (String coineone, String cointwo, String amount) {
    api.conversionRate(coineone,cointwo,amount).then((ConversionRate res) {
      print("qqqq"+res.response.toString());
      if(res.status == true && res.response != null){
        setState(() {
          loading = false;
          amtResponse = res.response!;
          cointwoText.text = amtResponse.getConversion ?? '';
          ToAmount = amtResponse.getConversion ?? '';
          livee = amtResponse.livePrice ?? '';
          inverse = amtResponse.inverseRate ?? '';
          conversionn = amtResponse.getConversion ?? '';
          //print(pairResponse.toString());
        });
      }
      else{
        // CustomWidget(context: context)
        //     .showSuccessAlertDialog("Alert", res.message);
      }
    }).catchError((Object error) => print(error.toString()));
  }

  // Calculatemarkett(String id, String amount) {
  //   api.calculatebuyData(id,amount).then((Calculatemarket res) {
  //     if(res.success){
  //       setState(() {
  //         loading = false;
  //         martResponse = res.result;
  //         coinoneText.text = martResponse.totalprice.toString();
  //         print(pairResponse.toString());
  //       });
  //     }
  //     else{
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message);
  //     }
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //
  // Instantbuy(String id, String amount) {
  //   api.instantbuy(id,amount).then((CommonResponse res) {
  //     if(res.success){
  //       setState(() {
  //         loading = false;
  //         CustomWidget(context: context)
  //             .showSuccessAlertDialog("Alert", res.message);
  //         //   martResponse = res.result;
  //         //  coinoneText.text = martResponse.totalprice.toString();
  //         //  print(pairResponse.toString());
  //       });
  //     }
  //     else{
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message);
  //     }
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //
  // Calculatebuyamt(String id, String amount) {
  //   api.calculatesell(id,amount).then((Calculateamtt res) {
  //     if(res.success){
  //       setState(() {
  //         loading = false;
  //         amtResponse = res.result;
  //         cointwosellText.text = amtResponse.volume.toString();
  //         print(pairResponse.toString());
  //       });
  //     }
  //     else{
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message);
  //     }
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //
  // Calculatesellmarkett(String id, String amount) {
  //   api.calculatesellData(id,amount).then((Calculatemarket res) {
  //     if(res.success){
  //       setState(() {
  //         loading = false;
  //         martResponse = res.result;
  //         coinonesellText.text = martResponse.totalprice.toString();
  //         print(pairResponse.toString());
  //       });
  //     }
  //     else{
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message);
  //     }
  //   }).catchError((Object error) => print(error.toString()));
  // }
  //
  // Instantsell(String id, String amount) {
  //   api.instantsell(id,amount).then((CommonResponse res) {
  //     if(res.success){
  //       setState(() {
  //         loading = false;
  //         CustomWidget(context: context)
  //             .showSuccessAlertDialog("Alert", res.message);
  //         //   martResponse = res.result;
  //         //  coinoneText.text = martResponse.totalprice.toString();
  //         //  print(pairResponse.toString());
  //       });
  //     }
  //     else{
  //       CustomWidget(context: context)
  //           .showSuccessAlertDialog("Alert", res.message);
  //     }
  //   }).catchError((Object error) => print(error.toString()));
  // }

  showconversionDialog(String title, String message, model1) {
    // ElegantNotification.success(
    //   width: 360,
    //   notificationPosition: NotificationPosition.topCenter,
    //   animation: AnimationType.fromTop,
    //   title: Text(title.toUpperCase(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   description: Text(message.toString(),style: GoogleFonts.lexendDeca(
    //     fontSize: 17.sp,
    //     color: AppColors.text1_color,
    //     fontWeight: FontWeight.bold,
    //   ),),
    //   onProgressFinished: (){
    //     Navigator.of(context).pop(true);
    //   },
    //   onDismiss: () {
    //
    //     Navigator.of(context).pop(true);
    //   },
    // ).show(context);
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
              side: BorderSide(color: DarkColor.white,width: 3.sp),
            ),
            backgroundColor: Colors.white,
            contentPadding: EdgeInsets.zero,
            // title:Center(
            //   child: Text(
            //     "Confirm",
            //     style: GoogleFonts.lexendDeca(
            //       fontSize: 17.sp,
            //       color: AppColors.text1_color,
            //       fontWeight: FontWeight.bold,
            //     ),
            //   ),
            // ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.sp,
                ),
                Padding(
                  padding:  EdgeInsets.all(15.sp),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(width: 30.sp,),
                      Text(
                        'Confirm',
                        style: GoogleFonts.lexendDeca(
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                          color: AppColors.text1_color,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: 10.sp,),
                      Padding(
                        padding:  EdgeInsets.only(right: 5.sp),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Align(
                            alignment: Alignment.topRight,
                            child: SvgPicture.asset('assets/others/close.svg',
                              color: AppColors.white,
                              height: 18.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.sp,
                ),
                Container(
                  height: 5.h,
                  width: 60.w,
                  color:     DarkColor.filltext,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // const SizedBox(width: 10.0,),
                      Row(
                        children: [
                          currencyimgOne.toString() == "" ?
                          SvgPicture.asset(
                            'assets/others/admin.svg',
                            color: Colors.white,
                            height: 2.h,
                            width: 2.w,
                          ) :
                          currencyimgOne.contains('.svg')
                              ? SvgPicture.network(
                            currencyimgOne.toString(),
                            width: 25,
                            height: 25,
                          )
                              : Image.network(
                            currencyimgOne.toString(),
                            width: 25,
                            height: 25,
                          ),
                          const SizedBox(width: 10.0,),
                          Text(
                            (fromAmount).toUpperCase(),
                            style: TextStyle(
                              fontSize: 12.0,
                              color: model1.isDark
                                  ? LightColor.black
                                  : DarkColor.white,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(width: 10.0,),
                      Text(
                        (currencyOne).toUpperCase(),
                        style: TextStyle(
                          fontSize: 12.0,
                          color: model1.isDark
                              ? LightColor.black
                              : DarkColor.white,
                        ),
                      ),

                    ],
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  height: 5.h,
                  width: 60.w,
                  color:     DarkColor.filltext,
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // const SizedBox(width: 10.0,),

                      Row(
                        children: [
                          currencyimgTwo.toString() == "" ?
                          SvgPicture.asset(
                            'assets/others/admin.svg',
                            color: Colors.white,
                            height: 2.h,
                            width: 2.w,
                          ) :
                          currencyimgTwo.contains('.svg')
                              ? SvgPicture.network(
                            currencyimgTwo.toString(),
                            width: 25,
                            height: 25,
                          )
                              : Image.network(
                            currencyimgTwo.toString(),
                            width: 25,
                            height: 25,
                          ),
                          const SizedBox(width: 10.0,),
                          Text(
                            (ToAmount).toUpperCase(),
                            style: TextStyle(
                              fontSize: 12.0,
                              color: model1.isDark
                                  ? LightColor.black
                                  : DarkColor.white,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(width: 10.0,),
                      Text(
                        (currencyTwo).toUpperCase(),
                        style: TextStyle(
                          fontSize: 12.0,
                          color: model1.isDark
                              ? LightColor.black
                              : DarkColor.white,
                        ),
                      ),

                    ],
                  ),
                ),
                // Padding(
                //   padding:  EdgeInsets.all(15.sp),
                //   child: Center(
                //     child: Text(
                //       message,
                //       style: GoogleFonts.lexendDeca(
                //         fontSize: 16.sp,
                //         color: AppColors.text1_color,
                //       ),
                //       textAlign: TextAlign.center,
                //     ),
                //   ),
                // ),
                SizedBox(
                  height: 15.sp,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0,left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Rate",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                      Text(
                        "1 = "+currencyOne.toString()+" "+livee.toString(),
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0,left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Inverse Rate",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                      Text(
                        "1 = "+currencyTwo.toString()+" "+inverse.toString(),
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0,left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Payment Method",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),

                      Text(
                        "Spot Wallet",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0,left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Transaction Method",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                      Text(
                        "No Fees",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0,left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("You will recieve",
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                      Text(
                        conversionn.toString()+" "+ currencyTwo.toString(),
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14.sp,
                          color: AppColors.text1_color,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                CustomLargeButton(
                  color:  DarkColor.buttony,
                  width: 40.w,
                  onTap: (){
                    Navigator.of(context).pop(true);
                    setState(() {
                      loading = true;
                      SaveConvertt(currencyOne.toString(),currencyTwo.toString(),coinoneText.text.toString(), model1);
                    });
                  },
                  label: "Confirm",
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

  SaveConvertt(String from, String toCurrency,String fromamount, ThemeModel model1) {
    api.saveconvert(from,toCurrency,fromamount).then((Confirmmodel res) {
      setState(() {
        loading = false;
        if(res.status == true){
          coinoneText.clear();
          cointwoText.clear();
          CustomWidget(context: context).showSuccessAlertDialog(
              "Alert", res.message ?? '', model1);
        }else{
          coinoneText.clear();
          cointwoText.clear();
          CustomWidget(context: context).showSuccessAlertDialog(
              "Alert", res.message ?? '', model1);
        }
      });
    }).catchError((e){
      setState(() {
        loading = false;
        coinoneText.clear();
        cointwoText.clear();
        CustomWidget(context: context).showSuccessAlertDialog(
            "Alert", e.toString(), model1);
      });
    });
  }

  getConversion(ThemeModel model1,String currency) {
    api.convert(currency).then((Convertmodel res) async {

      print("ddddwww"+res.response.toString());
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        loading = false;
        if(res.status == true && res.response != null && res.response!.getAllPair.isNotEmpty){
          currencyy = res.response!.getAllPair;
          currencyOne = currencyy[0].token.toString();
          currencyimgOne = currencyy[0].image.toString();

          loading = true;
          ToCurrency(currencyOne);
        }else{
          if(res.message.toString().contains('Token has Expired')){
            prefs.clear().whenComplete((){
              // CustomDialog().alert(
              //     title: 'Alert',
              //     message: res.message.toString(),
              //     context: context,
              //     model: model1,
              //     btn: 'Close',
              //     onTap: (){
              //       Navigator.pop(context);
              //       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Login()), (route) => false);
              //     }
              // );
            }).catchError((e){
              // CustomDialog().alert(
              //     title: 'Alert',
              //     message: res.message.toString(),
              //     context: context,
              //     model: model1,
              //     btn: 'Close',
              //     onTap: (){
              //       Navigator.pop(context);
              //       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => Login()), (route) => false);
              //     }
              // );
            });
          }else{
            // CustomDialog().alert(
            //     title: 'Alert',
            //     message: res.message.toString(),
            //     context: context,
            //     model: model1,
            //     btn: 'Close',
            //     onTap: (){
            //       Navigator.pop(context);
            //     }
            // );
          }
        }
        // currencyTwo = currencyy[0].fromcurr.toString();
      });
    }).catchError((e){
      setState(() {
        loading = false;
        // CustomDialog().alert(
        //     title: 'Error',
        //     message: e.toString(),
        //     context: context,
        //     model: model1,
        //     btn: 'Close',
        //     onTap: (){
        //       Navigator.pop(context);
        //     }
        // );
      });
    });
  }

  ToCurrency(String coin) {
    api.Tocurrency(coin).then((Tocurrencyy res) {
      print("resss"+res.response.toString());
      setState(() {
        loading = false;
        //  issres = res.result;
        toocurrencyy = res.response;
        if (toocurrencyy.isNotEmpty) {
          currencyTwo = toocurrencyy.first.convertToken.toString();
          currencyimgTwo = toocurrencyy[0].imgeUrl.toString();
        }
        //Calculatesellamt(currencyOne,currencyTwo,"1");
        // istoo = res.result.isTocurrencyCointwo.toString();
        //  print("oss"+toocurrencyy.toString());
        // loading = true;
        //ConvertPricee(coin, toocurrencyy.first.toCurr.toString(), istoo);
        // currencyOne = currencyy[0].fromcurr.toString();
        // currencyTwo = currencyy[0].fromcurr.toString();
      });

    }).catchError((Object error) {
      setState(() {
        loading = false;
      });
    });
  }

// ConvertPricee(String from, String toCurrency,String istoCurrency) {
//   api.convPrice(from,toCurrency,istoCurrency).then((Convertprice res) {
//     if(res.success){
//       setState(() {
//         loading = false;
//         convertResponse = res.result;
//         convprice = convertResponse.convprice.toString();
//         //coinoneText.text = martResponse.totalprice.toString();
//         print(pairResponse.toString());
//       });
//     }
//     else{
//       setState(() {
//         loading = false;
//       });
//       CustomWidget(context: context)
//           .showSuccessAlertDialog("Alert", res.message);
//     }
//   }).catchError((Object error) {
//     setState(() {
//       loading = false;
//     });
//     print(error.toString);

//}

}