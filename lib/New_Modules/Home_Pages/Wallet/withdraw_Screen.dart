// ignore_for_file: file_names, library_private_types_in_public_api, use_build_context_synchronously, avoid_print
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/api/model/checkWithdraw.dart';
import 'package:cryptoandcoapp/custom/Barcode_Scanner.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/withdraw_detailsdata.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WithdrawWidget extends StatefulWidget {
  const WithdrawWidget({super.key});

  @override
  _WithdrawPage createState() => _WithdrawPage();
}

class _WithdrawPage extends State<WithdrawWidget> {
  ApiUtils api = ApiUtils();

  final formKey = GlobalKey<FormState>();

  TextEditingController withdrawControllercur = TextEditingController();

  bool loading = false;

  WithdrawResponse? withres;

  String? checkwithres;

  final GlobalKey<ScaffoldState> withdrawKey = GlobalKey<ScaffoldState>();

  String type = "";
  double _value = 10;
  String feess = "";
  String tottt = "";
  String coinName = "Select Coin";
  String image = "";
  bool isSelect = false;
  bool typeIsCoin = false;
  bool andco = false;
  bool typeIsCurrency = false;
  bool isXRP = false;
  String emailOtp = '';
  TextEditingController _controllerToAddress = TextEditingController();
  TextEditingController _controllerCoinAmount = TextEditingController();
  TextEditingController _controllerFiatAmount = TextEditingController();
  TextEditingController _controllerDestTag = TextEditingController();
  TextEditingController otpTextController = TextEditingController();
  TextEditingController descController = TextEditingController();
  late FocusNode amountNode;
  late FocusNode amountFiatNode;
  late FocusNode addressToNode;
  late FocusNode addressFromNode;
  late FocusNode otpNode;
  late FocusNode destTagNode;
  late FocusNode desCode;
  String balance = '';
  String toAddress = '';
  String destTage = '';
  String error = '';
  String errorAmount = '';
  String errorDestinationTag = '';
  bool isOtp = false;
  String coinTotal = 'Total : 0';
  late List<WalletResponse> balanceDataVal;
  String currencyAmount = '';
  String totalAmount = '';
  String overAllTotalAmount = '';
  String feePercentage = '';

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).whenComplete(() {
      balanceDataVal = [];
      amountNode = FocusNode();
      amountFiatNode = FocusNode();
      addressToNode = FocusNode();
      addressFromNode = FocusNode();
      otpNode = FocusNode();
      destTagNode = FocusNode();
      desCode = FocusNode();
      _controllerToAddress = TextEditingController();
      _controllerCoinAmount = TextEditingController();
      _controllerFiatAmount = TextEditingController();
      _controllerDestTag = TextEditingController();
      otpTextController = TextEditingController();
      descController = TextEditingController();
      error = '';
      loading = true;
      _controllerCoinAmount.clear();
      getWalletBalanceData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      key: withdrawKey,
      appBar: customAppbar('Withdraw', context),
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: loadWalletWithdraw(context),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget loadWalletWithdraw(context) {
    return Column(
      children: [
        marketButton(context),
        Visibility(
          visible: typeIsCoin,
          child: loadCoin(),
        ),
        Visibility(
          visible: typeIsCurrency,
          child: loadCurrency(),
        ),
      ],
    );
  }

  Widget marketButton(BuildContext context) {
    return InkWell(
      onTap: () {
        showPairList();
      },
      child: Container(
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15.sp)),
          color: AppAllColours.container,
          border: Border.all(
            color: AppAllColours.blackLine,
            width: 1.5.sp,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Visibility(
                  visible: isSelect,
                  child: image.contains('.svg')
                      ? SvgPicture.network(
                          image,
                          width: 22.sp,
                          height: 22.sp,
                        )
                      : Image.network(
                          image,
                          width: 22.sp,
                          height: 22.sp,
                        ),
                ),
                SizedBox(
                  width: 15.sp,
                ),
                CustomText(
                  label: coinName,
                  fontWeight: FontWeight.bold,
                  fontSize: 17.sp,
                  fontColour: AppAllColours.text,
                ),
              ],
            ),
            Icon(
              Icons.keyboard_arrow_down_sharp,
              size: 22.sp,
              color: AppAllColours.blackLine,
            ),
          ],
        ),
      ),
    );
  }

  Widget loadCoin() {
    return Column(
      children: <Widget>[
        SizedBox(
          height: 15.sp,
        ),
        Column(
          children: [
            Visibility(
              visible: !isXRP,
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          label: 'Withdraw Amount',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text),
                      SizedBox(
                        height: 10.sp,
                      ),
                      TextFormField(
                        maxLength: 8,
                        controller: _controllerCoinAmount,
                        focusNode: amountNode,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: AppAllColours.text,
                        ),
                        keyboardType: TextInputType.text,
                        cursorColor: AppAllColours.blackLine,
                        onFieldSubmitted: (term) {
                          amountNode.unfocus();
                          FocusScope.of(context).requestFocus(amountNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Withdraw Amount is required";
                          } else if (value.trim().toString() == "") {
                            return "Withdraw Amount is required";
                          }
                          return null;
                        },
                        onChanged: (text) {
                          if (text.isEmpty) {
                            setState(() {
                              tottt = '0';
                              feess = '0';
                            });
                          }
                          setState(() {
                            feePercentage =
                                (double.parse((withres?.fee ?? '0').toString()) / 100).toString();
                            totalAmount =
                                (double.parse(_controllerCoinAmount.text) *
                                        double.parse(feePercentage))
                                    .toString();
                            overAllTotalAmount =
                                (double.parse(_controllerCoinAmount.text) -
                                        double.parse(totalAmount))
                                    .toString();
                          });
                          print("overAllTotalAmount$overAllTotalAmount");
                          print("totalAmount$totalAmount");
                          print("Fee${withres?.fee}");
                          print("feePercentage$feePercentage");
                        },
                        decoration: InputDecoration(
                            suffixText: coinName,
                            suffixStyle: TextStyle(
                              fontSize: 16.sp,
                              fontFamily: 'Manrope',
                              color: AppAllColours.text,
                              fontWeight: FontWeight.w700,
                            ),
                            filled: true,
                            fillColor: AppAllColours.container,
                            hintText: "Enter Your Withdraw Amount",
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp)),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15.sp, vertical: 15.sp)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          label: 'Withdraw Address',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text),
                      SizedBox(
                        height: 10.sp,
                      ),
                      TextFormField(
                        controller: _controllerToAddress,
                        focusNode: addressToNode,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: AppAllColours.text,
                        ),
                        keyboardType: TextInputType.text,
                        cursorColor: AppAllColours.blackLine,
                        onFieldSubmitted: (term) {
                          addressToNode.unfocus();
                          FocusScope.of(context).requestFocus(addressToNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Withdraw Address is required";
                          } else if (value.trim().toString() == "") {
                            return "Withdraw Address is required";
                          }
                          return null;
                        },
                        onChanged: (text) {
                          text.isEmpty
                              ? error = 'To address cannot be empty'
                              : error = '';
                          if (text.isNotEmpty) {
                            toAddress = text;
                            setState(() {
                              //checkToAddress(coinName, toAddress);
                            });
                          }
                          print("overAllTotalAmount$overAllTotalAmount");
                          print("totalAmount$totalAmount");
                          print("Fee${withres?.fee}");
                          print("feePercentage$feePercentage");
                        },
                        decoration: InputDecoration(
                            suffixIcon: IconButton(
                              icon: SvgPicture.asset(
                                AppAfterLoginImages.qrCodeIcon,
                                height: 20.sp,
                                color: AppAllColours.hintText,
                              ),
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const BarcodeScanner(),
                                  ),
                                );
                                setState(() {
                                  if (result != null) {
                                    print("kkkkkkkkkk$result");
                                    _controllerToAddress.text = result.toString();
                                  }
                                });
                              },
                            ),
                            filled: true,
                            fillColor: AppAllColours.container,
                            hintText: "Enter Your Withdraw Address",
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp)),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15.sp, vertical: 15.sp)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Visibility(
              visible: isXRP,
              child: Column(
                children: [
                  SizedBox(
                    height: 15.sp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          label: 'Withdraw Amount',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text),
                      SizedBox(
                        height: 10.sp,
                      ),
                      TextFormField(
                        maxLength: 8,
                        controller: _controllerCoinAmount,
                        focusNode: amountNode,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: AppAllColours.text,
                        ),
                        keyboardType: TextInputType.text,
                        cursorColor: AppAllColours.blackLine,
                        onFieldSubmitted: (term) {
                          amountNode.unfocus();
                          FocusScope.of(context).requestFocus(amountNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Withdraw Amount is required";
                          } else if (value.trim().toString() == "") {
                            return "Withdraw Amount is required";
                          }
                          return null;
                        },
                        onChanged: (text) {
                          if (text.isEmpty) {
                            setState(() {
                              tottt = '0';
                              feess = '0';
                            });
                          }
                          setState(() {
                            feePercentage =
                                (double.parse((withres?.fee ?? '0').toString()) / 100).toString();
                            totalAmount =
                                (double.parse(_controllerCoinAmount.text) *
                                        double.parse(feePercentage))
                                    .toString();
                            overAllTotalAmount =
                                (double.parse(_controllerCoinAmount.text) -
                                        double.parse(totalAmount))
                                    .toString();
                          });
                          print("overAllTotalAmount$overAllTotalAmount");
                          print("totalAmount$totalAmount");
                          print("Fee${withres?.fee}");
                          print("feePercentage$feePercentage");
                        },
                        decoration: InputDecoration(
                            suffixText: coinName,
                            suffixStyle: TextStyle(
                              fontSize: 16.sp,
                              fontFamily: 'Manrope',
                              color: AppAllColours.text,
                              fontWeight: FontWeight.w700,
                            ),
                            filled: true,
                            fillColor: AppAllColours.container,
                            hintText: "Enter Your Withdraw Amount",
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp)),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15.sp, vertical: 15.sp)),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          label: 'Withdraw Address',
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text),
                      SizedBox(
                        height: 10.sp,
                      ),
                      TextFormField(
                        controller: _controllerToAddress,
                        focusNode: addressToNode,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: AppAllColours.text,
                        ),
                        keyboardType: TextInputType.text,
                        cursorColor: AppAllColours.blackLine,
                        onFieldSubmitted: (term) {
                          addressToNode.unfocus();
                          FocusScope.of(context).requestFocus(addressToNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Withdraw Address is required";
                          } else if (value.trim().toString() == "") {
                            return "Withdraw Address is required";
                          }
                          return null;
                        },
                        onChanged: (text) {
                          text.isEmpty
                              ? error = 'To address cannot be empty'
                              : error = '';
                          if (text.isNotEmpty) {
                            toAddress = text;
                          }
                          print("overAllTotalAmount$overAllTotalAmount");
                          print("totalAmount$totalAmount");
                          print("Fee${withres?.fee}");
                          print("feePercentage$feePercentage");
                        },
                        decoration: InputDecoration(
                            suffixIcon: IconButton(
                              icon: SvgPicture.asset(
                                AppAfterLoginImages.qrCodeIcon,
                                height: 20.sp,
                                color: AppAllColours.hintText,
                              ),
                              onPressed: () async {
                                var cameraStatus =
                                    await Permission.camera.status;
                                if (cameraStatus.isGranted) {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const BarcodeScanner(),
                                    ),
                                  );
                                  if (result != null) {
                                    print(result.toString());
                                    _controllerToAddress.text =
                                        result.toString();
                                  }
                                } else if (cameraStatus.isDenied) {
                                  Map<Permission, PermissionStatus> status =
                                      await [Permission.camera].request();
                                  if (status[Permission.camera] ==
                                      PermissionStatus.granted) {
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const BarcodeScanner()),
                                    );
                                    if (result != null) {
                                      print(result.toString());
                                      _controllerToAddress.text =
                                          result.toString();
                                    }
                                  }
                                } else if (cameraStatus.isPermanentlyDenied) {
                                  openAppSettings();
                                }
                              },
                            ),
                            filled: true,
                            fillColor: AppAllColours.container,
                            hintText: "Enter Your Withdraw Address",
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp)),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15.sp, vertical: 15.sp)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          label: "Destination Tag",
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontColour: AppAllColours.text),
                      SizedBox(
                        height: 10.sp,
                      ),
                      TextFormField(
                        controller: _controllerDestTag,
                        focusNode: destTagNode,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: AppAllColours.text,
                        ),
                        keyboardType: TextInputType.text,
                        cursorColor: AppAllColours.blackLine,
                        onFieldSubmitted: (term) {
                          addressToNode.unfocus();
                          FocusScope.of(context).requestFocus(addressToNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Destination Tag is required";
                          } else if (value.trim().toString() == "") {
                            return "Destination Tag is required";
                          }
                          return null;
                        },
                        onChanged: (text) {
                          text.isEmpty
                              ? errorDestinationTag =
                                  'Destination cannot be empty'
                              : errorDestinationTag = '';
                          if (text.isNotEmpty) {
                            destTage = text;
                          }
                          setState(() {
                            feePercentage =
                                (double.parse((withres?.fee ?? '0').toString()) / 100).toString();
                            totalAmount =
                                (double.parse(_controllerDestTag.text) *
                                        double.parse(feePercentage))
                                    .toString();
                            overAllTotalAmount =
                                (double.parse(_controllerDestTag.text) -
                                        double.parse(totalAmount))
                                    .toString();
                          });
                          print("overAllTotalAmount$overAllTotalAmount");
                          print("totalAmount$totalAmount");
                          print("Fee${withres?.fee}");
                          print("feePercentage$feePercentage");
                        },
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: AppAllColours.container,
                            hintText: "Enter Your Destination Tag",
                            hintStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5.sp,
                              color: AppAllColours.hintText,
                            ),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.sp)),
                              borderSide: BorderSide.none,
                            ),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15.sp, vertical: 15.sp)),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4.0,
                activeTrackColor: AppAllColours.hintText,
                inactiveTrackColor: AppAllColours.container,
                thumbShape: RoundSliderThumbShape(
                  enabledThumbRadius: 12.sp,
                  pressedElevation: 5.sp,
                ),
                thumbColor: AppAllColours.buttonBg,
                overlayColor: AppAllColours.blackLine,
                activeTickMarkColor: AppAllColours.blackLine,
                valueIndicatorColor: AppAllColours.buttonBg,
                valueIndicatorTextStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: AppAllColours.text,
                  fontFamily: 'Manrope',
                ),
              ),
              child: Slider(
                min: 0.0,
                max: 100.0,
                value: _value,
                divisions: 4,
                label: '${_value.round()}',
                onChanged: (value) {
                  setState(() {
                    _value = value;
                    print("oooooo$value");
                    if (value.toString() == "0.0") {
                      setState(() {
                        var calll = double.parse((withres?.spotWallet ?? 0).toString()) *
                            0;
                        _controllerCoinAmount.text = calll.toString();
                        feePercentage =
                            (double.parse(withres?.fee ?? "0.00") / 100)
                                .toString();
                        totalAmount =
                            (double.parse(_controllerCoinAmount.text) *
                                    double.parse(feePercentage))
                                .toString();
                        overAllTotalAmount =
                            (double.parse(_controllerCoinAmount.text) -
                                    double.parse(totalAmount))
                                .toString();
                      });
                    } else if (value.toString() == "25.0") {
                      setState(() {
                        var calll = double.parse((withres?.spotWallet ?? 0).toString()) *
                            0.25;
                        _controllerCoinAmount.text = calll.toString();
                        feePercentage =
                            (double.parse(withres?.fee ?? "0.00") / 100)
                                .toString();
                        totalAmount =
                            (double.parse(_controllerCoinAmount.text) *
                                    double.parse(feePercentage))
                                .toString();
                        overAllTotalAmount =
                            (double.parse(_controllerCoinAmount.text) -
                                    double.parse(totalAmount))
                                .toString();
                      });
                    } else if (value.toString() == "50.0") {
                      setState(() {
                        var calll = double.parse((withres?.spotWallet ?? 0).toString()) *
                            0.50;
                        _controllerCoinAmount.text = calll.toString();
                        feePercentage =
                            (double.parse(withres?.fee ?? "0.00") / 100)
                                .toString();
                        totalAmount =
                            (double.parse(_controllerCoinAmount.text) *
                                    double.parse(feePercentage))
                                .toString();
                        overAllTotalAmount =
                            (double.parse(_controllerCoinAmount.text) -
                                    double.parse(totalAmount))
                                .toString();
                      });
                    } else if (value.toString() == "75.0") {
                      setState(() {
                        var calll = double.parse((withres?.spotWallet ?? 0).toString()) *
                            0.75;
                        _controllerCoinAmount.text = calll.toString();
                        feePercentage =
                            (double.parse(withres?.fee ?? "0.00") / 100)
                                .toString();
                        totalAmount =
                            (double.parse(_controllerCoinAmount.text) *
                                    double.parse(feePercentage))
                                .toString();
                        overAllTotalAmount =
                            (double.parse(_controllerCoinAmount.text) -
                                    double.parse(totalAmount))
                                .toString();
                      });
                    } else if (value.toString() == "100.0") {
                      setState(() {
                        var calll = double.parse((withres?.spotWallet ?? 0).toString()) *
                            1;
                        _controllerCoinAmount.text = calll.toString();
                        feePercentage =
                            (double.parse(withres?.fee ?? "0.00") / 100)
                                .toString();
                        totalAmount =
                            (double.parse(_controllerCoinAmount.text) *
                                    double.parse(feePercentage))
                                .toString();
                        overAllTotalAmount =
                            (double.parse(_controllerCoinAmount.text) -
                                    double.parse(totalAmount))
                                .toString();
                      });
                    }
                  });
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 0.1.sp,
                ),
                CustomText(
                  label: "0%",
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  fontColour: AppAllColours.text,
                ),
                CustomText(
                  label: "25%",
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  fontColour: AppAllColours.text,
                ),
                CustomText(
                  label: "50%",
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  fontColour: AppAllColours.text,
                ),
                CustomText(
                  label: "75%",
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  fontColour: AppAllColours.text,
                ),
                CustomText(
                  label: "100%",
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  fontColour: AppAllColours.text,
                ),
                SizedBox(
                  width: 0.1.sp,
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 20.sp,
        ),
        CustomLargeSizeButton(
          label: "Submit",
          onTap: () {
            sendcheckWithDrawRequest();
          },
          width: 100.w,
        ),
        SizedBox(
          height: 20.sp,
        ),
        Container(
            padding: EdgeInsets.all(15.sp),
            decoration: BoxDecoration(
              color: AppAllColours.container,
              border: Border.all(color: AppAllColours.blackLine, width: 0.4),
              borderRadius: BorderRadius.circular(12.sp),
            ),
            child: Column(
              children: [
                andco
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                  label: 'Minimum Deposit Limit',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: andco
                                      ? "Available Spot Wallet"
                                      : "Available Spot Wallet",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: "Withdraw Fee (%)",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: "Total Withdraw",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                            ],
                          ),
                          Column(
                            children: [
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              CustomText(
                                  label: withres?.minimumTransfer == null
                                      ? ""
                                      : '${double.parse((withres?.minimumTransfer ?? 0).toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: withres?.spotWallet == null
                                      ? ""
                                      : '${double.parse((withres?.spotWallet ?? 0).toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: withres?.fee == null
                                      ? ""
                                      : '${double.parse((withres?.fee ?? '0').toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: _controllerCoinAmount.text.isEmpty
                                      ? "00000 $coinName"
                                      : '${double.parse(overAllTotalAmount.toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                            ],
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                  label: 'Minimum Withdraw',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: andco
                                      ? "Available Spot Wallet"
                                      : "Available Spot Wallet",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: "Withdraw Fee",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: "Total Withdraw",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                            ],
                          ),
                          Column(
                            children: [
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: ':',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.text),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              CustomText(
                                  label: withres?.minimumTransfer == null
                                      ? "0.00"
                                      : '${double.parse((withres?.minimumTransfer ?? 0).toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: withres?.spotWallet == null
                                      ? "0.00"
                                      : '${double.parse((withres?.spotWallet ?? 0).toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: withres?.fee == null
                                      ? "0.00"
                                      : '${double.parse((withres?.fee ?? '0').toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                              SizedBox(
                                height: 10.sp,
                              ),
                              CustomText(
                                  label: _controllerCoinAmount.text.isEmpty
                                      ? "00000 $coinName"
                                      : '${double.parse(overAllTotalAmount.toString()).toStringAsFixed(3)} $coinName',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  fontColour: AppAllColours.hintText),
                            ],
                          ),
                        ],
                      ),
              ],
            )),
      ],
    );
  }

  Widget loadCurrency() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
                label: 'Withdraw Amount',
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                fontColour: AppAllColours.text),
            SizedBox(
              height: 10.sp,
            ),
            TextFormField(
              maxLength: 8,
              controller: withdrawControllercur,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15.sp,
                color: AppAllColours.text,
              ),
              keyboardType: TextInputType.number,
              cursorColor: AppAllColours.blackLine,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Withdraw Amount is required";
                } else if (value.trim().toString() == "") {
                  return "Withdraw Amount is required";
                }
                return null;
              },
              onChanged: (text) {
                setState(() {
                  currencyAmount = text;
                  feePercentage = (double.parse((withres?.fee ?? '0').toString()) / 100).toString();
                  totalAmount = (double.parse(withdrawControllercur.text) *
                          double.parse(feePercentage))
                      .toString();
                  overAllTotalAmount =
                      (double.parse(withdrawControllercur.text) -
                              double.parse(totalAmount))
                          .toString();
                });
                print("overAllTotalAmount$overAllTotalAmount");
                print("totalAmount$totalAmount");
                print("Fee${withres?.fee}");
                print("feePercentage$feePercentage");
              },
              decoration: InputDecoration(
                  filled: true,
                  fillColor: AppAllColours.container,
                  hintText: "Enter Your Withdraw Amount",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.5.sp,
                    color: AppAllColours.hintText,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                    borderSide: BorderSide.none,
                  ),
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 15.sp, vertical: 15.sp)),
            ),
          ],
        ),
        SizedBox(
          height: 25.sp,
        ),
        Container(
          padding: EdgeInsets.all(15.sp),
          decoration: BoxDecoration(
            color: AppAllColours.container,
            border: Border.all(color: AppAllColours.blackLine, width: 0.4),
            borderRadius: BorderRadius.circular(12.sp),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                      label: 'Minimum Deposit Limit',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: "Available Spot Wallet",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: "Withdraw Fee %",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: 'Total Withdraw ',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                      label: ':',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: ':',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: ':',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: ':',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                      label: withres?.minimumTransfer == null
                          ? "0.00"
                          : (withres?.minimumTransfer ?? 0).toString(),
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.hintText),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: withres?.spotWallet == null
                          ? "0.00"
                          : "${withres?.spotWallet ?? 0} $coinName",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.hintText),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label:
                          withres?.fee == null ? "0.00" : (withres?.fee ?? '0').toString(),
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.hintText),
                  SizedBox(
                    height: 10.sp,
                  ),
                  CustomText(
                      label: withdrawControllercur.text.isEmpty
                          ? "00000"
                          : '${double.parse(overAllTotalAmount.toString()).toStringAsFixed(3)} $coinName',
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.hintText),
                ],
              )
            ],
          ),
        ),
        SizedBox(
          height: 20.sp,
        ),
        CustomLargeSizeButton(
          width: 100.w,
          onTap: () {
            sendcheckfiatWithDrawRequest();
          },
          label: "Submit",
        ),
      ],
    );
  }

  showPairList() {
    return showDialog(
        barrierDismissible: true,
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.sp)),
            ),
            insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: Container(
              height: 55.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.sp),
                color: AppAllColours.backgroundColor,
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.sp),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: CustomText(
                              label: "Select pair",
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              fontColour: AppAllColours.text,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: SvgPicture.asset(
                              AppBeforeLoginImages.closeIcon,
                            ),
                          )
                        ],
                      ),
                    ),
                    Divider(
                      color: AppAllColours.blackLine,
                      thickness: 2.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: alertCoinList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget alertCoinList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: balanceDataVal.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {
              isSelect = true;
              type = balanceDataVal[index].type ?? '';
              print(type.toString());
              coinName = balanceDataVal[index].currency ?? balanceDataVal[index].name ?? '';
              if (coinName.toString() == "XRP") {
                setState(() {
                  isXRP = true;
                });
              } else {
                setState(() {
                  isXRP = false;
                });
              }
              image = balanceDataVal[index].image?.toString() ?? '';
              if (coinName.toString() == "ANDCO") {
                setState(() {
                  andco = true;
                });
              } else {
                setState(() {
                  andco = false;
                });
              }
              if (type == "crypto") {
                typeIsCoin = true;
                typeIsCurrency = false;
                fetchWithdrawDetails(coinName);
              } else {
                typeIsCoin = false;
                typeIsCurrency = true;
                fetchWithdrawDetails(coinName);
              }
              _controllerCoinAmount.clear();
              Navigator.pop(context);
            });
          },
          child: Padding(
            padding: EdgeInsets.only(bottom: 15.sp),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  (balanceDataVal[index].image?.toString() ?? '').contains('.svg')
                      ? SvgPicture.network(
                          balanceDataVal[index].image.toString(),
                          height: 20.sp,
                        )
                      : Image.network(
                          balanceDataVal[index].image.toString(),
                          height: 20.sp,
                        ),
                  SizedBox(
                    width: 15.sp,
                  ),
                  CustomText(
                    label: balanceDataVal[index].currency ?? balanceDataVal[index].name ?? '',
                    fontWeight: FontWeight.normal,
                    fontSize: 16.sp,
                    fontColour: AppAllColours.text,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  getWalletBalanceData() {
    api.fetchWalletBalanceData().then((WalletBalData res) {
      setState(() {
        loading = true;
        if (res.status == true && res.response != null) {
          setState(() {
            loading = false;
            balanceDataVal = res.response ?? [];
            isSelect = true;
            if (balanceDataVal.isNotEmpty) {
              type = balanceDataVal[0].type ?? '';
              coinName = balanceDataVal[0].currency ?? balanceDataVal[0].name ?? 'Select Coin';
              image = balanceDataVal[0].image?.toString() ?? '';
            }

            if (type == "crypto") {
              typeIsCoin = true;
              typeIsCurrency = false;
              setState(() {
                fetchWithdrawDetails(coinName);
              });
            } else {
              typeIsCoin = false;
              typeIsCurrency = true;
              setState(() {
                fetchWithdrawDetails(coinName);
              });
            }
          });
        } else {
          customErrorDialog(res.message.toString(), context);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      return null;
    });
  }

  fetchWithdrawDetails(String coin) {
    api.fetchWithdrawDetails(coin).then((WithdrawDetailsData res) {
      print(res.status);
      if (res.status == true) {
        setState(() {
          loading = false;
        });
        withres = res.response;
        print("vk18$withres");
        error = '';
        errorAmount = '';
        errorDestinationTag = '';
        balance = res.response?.spotWallet?.toString() ?? res.response?.balance?.toString() ?? '0';
        coinTotal = 'Total : 0.00000000 $coinName';
      } else {
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) {
      print("kk$error");
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  sendcheckWithDrawRequest() {
    setState(() {
      loading = true;
    });
    api
        .doCoincheckWithdraww(
            address: _controllerToAddress.text, amount: _controllerCoinAmount.text, coin: coinName)
        .then((CheckWithdrawData res) {
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        print("ooooo1");
        checkwithres = res.response;
        sendWithDrawRequest();
      } else {
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  sendWithDrawRequest() {
    setState(() {
      loading = true;
    });
    api
        .doCoinWithdraww(
            address: _controllerToAddress.text, amount: _controllerCoinAmount.text, coin: coinName)
        .then((CommonResponse res) {
      print("Sttus-->${res.status}");
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        print("ooooo2");
        otpTextController.clear();
        customAlertBox(
          context,
          'EMAIL / Google 2FA',
          Column(
            children: [
              CustomText(
                  label:
                      'Please check your mail inbox for Email 2FA \nor check your Google Authenticator\napp for 2FA code',
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  fontColour: AppAllColours.text),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                      label: "Enter OTP",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  TextFormField(
                    controller: otpTextController,
                    focusNode: otpNode,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    onFieldSubmitted: (term) {
                      otpNode.unfocus();
                    },
                    onChanged: (text) {
                      setState(() {
                        emailOtp = text;
                        text.isEmpty ? isOtp = true : isOtp = false;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter OTP is required";
                      } else if (value.trim().toString() == "") {
                        return "Enter OTP is required";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Your Enter OTP",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                ],
              ),
              SizedBox(
                height: 10.sp,
              ),
              CustomSmallSizeButton(
                label: "Confirm",
                onTap: () {
                  setState(() {
                    Navigator.of(context).pop();
                    confirmWithDrawRequest();
                  });
                },
              ),
            ],
          ),
          55.h,
        );
        tottt = '0';
        feess = '0';
      } else {
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  confirmWithDrawRequest() {
    print("Hai");
    print(descController.text + _controllerCoinAmount.text);
    api
        .doCoinWithdrawConfirm(
      address: _controllerToAddress.text,
      amount: _controllerCoinAmount.text,
      coin: coinName,
      otp: otpTextController.text,
    )
        .then((CommonResponse res) {
      setState(() {
        loading = false;
        if (res.status == true && res.response != null) {
          print("oooo3");
          customErrorDialog(res.message.toString(), context);

          _controllerToAddress.clear();
          _controllerCoinAmount.clear();
          // _controllerCoinAmount.clear();
          _controllerDestTag.clear();
          otpTextController.clear();
          _controllerFiatAmount.clear();
          descController.clear();
        } else {
          _controllerCoinAmount.clear();
          customErrorDialog(res.message.toString(), context);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  sendcheckfiatWithDrawRequest() {
    setState(() {
      loading = true;
    });
    api
        .dofiatCoincheckWithdraww(withdrawControllercur.text, coinName)
        .then((CheckWithdrawData res) {
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        checkwithres = res.response;
        sendfiatWithDrawRequest();
      } else {
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  sendfiatWithDrawRequest() {
    setState(() {
      loading = true;
    });
    api
        .dofiatCoinWithdraww(withdrawControllercur.text, coinName)
        .then((CommonResponse res) {
      print("Sttus-->${res.status}");
      setState(() {
        loading = false;
      });
      if (res.status == true) {
        print("ooooo2");
        otpTextController.clear();
        customAlertBox(
          context,
          'EMAIL / Google 2FA',
          Column(
            children: [
              CustomText(
                  label:
                      'Please check your mail inbox for Email 2FA \nor check your Google Authenticator\napp for 2FA code',
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  fontColour: AppAllColours.text),
              SizedBox(
                height: 10.sp,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                      label: "Enter OTP",
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      fontColour: AppAllColours.text),
                  SizedBox(
                    height: 10.sp,
                  ),
                  TextFormField(
                    controller: otpTextController,
                    focusNode: otpNode,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: AppAllColours.text,
                    ),
                    keyboardType: TextInputType.number,
                    cursorColor: AppAllColours.blackLine,
                    onFieldSubmitted: (term) {
                      otpNode.unfocus();
                    },
                    onChanged: (text) {
                      setState(() {
                        emailOtp = text;
                        text.isEmpty ? isOtp = true : isOtp = false;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter OTP is required";
                      } else if (value.trim().toString() == "") {
                        return "Enter OTP is required";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: AppAllColours.container,
                        hintText: "Enter Your Enter OTP",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5.sp,
                          color: AppAllColours.hintText,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(10.sp)),
                          borderSide: BorderSide.none,
                        ),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.sp, vertical: 15.sp)),
                  ),
                ],
              ),
              SizedBox(
                height: 10.sp,
              ),
              CustomSmallSizeButton(
                label: "Confirm",
                onTap: () {
                  setState(() {
                    Navigator.of(context).pop();
                    confirmfiatWithDrawRequest();
                  });
                },
              ),
            ],
          ),
          55.h,
        );
        tottt = '0';
        feess = '0';
      } else {
        customErrorDialog(res.message.toString(), context);
      }
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }

  confirmfiatWithDrawRequest() {
    print("Hai");
    print(descController.text + _controllerCoinAmount.text);
    api
        .dofiatCoinWithdrawConfirm(
      withdrawControllercur.text,
      coinName,
      otpTextController.text,
    )
        .then((CommonResponse res) {
      setState(() {
        loading = false;
        if (res.status == true && res.response != null) {
          print("oooo3");
          customErrorDialog(res.message.toString(), context);
          _controllerToAddress.clear();
          _controllerCoinAmount.clear();
          _controllerDestTag.clear();
          otpTextController.clear();
          _controllerFiatAmount.clear();
          descController.clear();
        } else {
          _controllerCoinAmount.clear();
          customErrorDialog(res.message.toString(), context);
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
      return null;
    });
  }
}
