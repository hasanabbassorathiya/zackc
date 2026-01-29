// ignore_for_file: library_private_types_in_public_api, avoid_print, unused_local_variable

import 'dart:convert';
import 'dart:io';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/Admin_Bank_data.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/api/model/coin_deposit_data.dart';
import 'package:cryptoandcoapp/basic/home.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:cryptoandcoapp/custom/customappbar.dart';
import 'package:cryptoandcoapp/custom/screenshot.dart';
import 'package:cryptoandcoapp/screens/ICO/IcoBUyToken.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toastification/toastification.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});


  @override
  DepositScreenState createState() => DepositScreenState();
}

class DepositScreenState extends State<DepositScreen> {
  ApiUtils api = ApiUtils();
  DepositResponse? coindep;
  bool loading = false;
  ScreenshotController screenshotController = ScreenshotController();

   String type = "";
  String coinName = "Select Currency";

  TextEditingController adresstext = TextEditingController();

    String image = "";
  bool isSelect = false;
    bool typeIsCoin = false;
  bool typeIsCurrency = false;
  bool currencyDeposit = false;
  String address = "";
  String qrCode = "";
  String balance = "";
  String adminMinimum = '';
   String adminAccId = "";
  final GlobalKey<ScaffoldState> depositKey = GlobalKey<ScaffoldState>();
  File? _imageFile;
   bool isXrp = false;
  TextEditingController _controllerAmount = TextEditingController();
  late List<WalletResponse> balanceDataVal;
  AdminResponse? adminAcc;


  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      balanceDataVal = [];
      loading = true;
      getWalletBalanceData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppAllColours.backgroundColor,
      key: depositKey,
      appBar: customAppbar('Deposit', context),
      body:Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing:loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child:loadWalletDeposit(context),
                ),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget loadWalletDeposit(model1) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints viewportConstraints) {
        return Column(
          children: <Widget>[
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
      },
    );
  }

  Widget marketButton(BuildContext context) {
    return  InkWell(
      onTap: (){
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
    return Screenshot(
      controller: screenshotController,
      child: Column(
        children: <Widget>[
          SizedBox(
            height: 15.sp,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                label: 'Address',
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                fontColour:  AppAllColours.text
              ),
              SizedBox(
                height: 10.sp,
              ),
              TextFormField(
                readOnly: true,
                controller: adresstext,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                  color: AppAllColours.text,
                ),
                keyboardType: TextInputType.number,
                cursorColor: AppAllColours.blackLine,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "address is required";
                  } else if (value
                      .trim()
                      .toString() ==
                      "") {
                    return "address is required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        if (address.isNotEmpty) {
                          Clipboard.setData(
                              ClipboardData(text:  address.toString()));
                          Toastification().show(
                              context: context,
                              alignment: Alignment.topCenter,
                              title: Text("The Code is copied", style: TextStyle(fontSize: 16.sp, color: AppAllColours.text)),
                              type: ToastificationType.success,
                              style: ToastificationStyle.flat,
                              autoCloseDuration: const Duration(seconds: 1));
                        }
                      },
                      icon: Icon(
                        Icons.copy,
                        size: 20.sp,
                        color:  AppAllColours.hintText,
                      ),
                    ),
                    filled: true,
                    fillColor: AppAllColours.container,
                    hintText: "Enter Your address",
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
            height: 20.sp,
          ),
          (qrCode.isEmpty || qrCode == 'null')?
          Container(
            height: 25.h,
            width: 55.w,
            decoration: BoxDecoration(
              color: AppAllColours.container,
              border: Border.all(
                  color: AppAllColours.blackLine,width: 0.4),
              borderRadius: BorderRadius.circular(22.sp),
            ),
            child: Image.network(
              qrCode ?? "",
              height: 25.h,
              width: 40.w,
            ),
          ):
          Container(
            height: 25.h,
            width: 55.w,
            decoration: BoxDecoration(
              color: AppAllColours.container,
              border: Border.all(
                  color: AppAllColours.blackLine,width: 0.4),
              borderRadius: BorderRadius.circular(22.sp),
            ),
            child: Center(
              child: CustomText(
                label:"QR Code not available",
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                fontColour: AppAllColours.text
              )
            ),
          ),
          SizedBox(
            height: 20.sp,
          ),
           Container(
            padding: EdgeInsets.all(15.sp),
             decoration: BoxDecoration(
               color: AppAllColours.container,
               border: Border.all(
                   color: AppAllColours.blackLine,width: 0.4),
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
                      fontColour:  AppAllColours.text
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    CustomText(
                        label: 'Deposit Fee %',
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour:  AppAllColours.text
                    ),
                  ],
                ),
                Column(
                  children: [
                    CustomText(
                        label: ':',
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour:  AppAllColours.text
                    ),

                    SizedBox(
                      height: 10.sp,
                    ),
                    CustomText(
                        label: ':',
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour:  AppAllColours.text
                    ),

                  ],
                ),
                Column(
                  children: [
                    CustomText(
                        label: (coindep?.minimumDeposit ?? '').isEmpty
                            ? "0.00 $coinName"
                            : "${(double.tryParse(coindep?.minimumDeposit ?? '0') ?? 0).toStringAsFixed(2)} $coinName",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour:  AppAllColours.hintText
                    ),


                    SizedBox(
                      height: 10.sp,
                    ),
                    CustomText(
                        label:"${coindep?.depositFee ?? '0'} $coinName",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        fontColour:  AppAllColours.hintText
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.sp,
          ),
          CustomText(
              label:"Note : Deposit may take from a few minutes to over 30 minutes",
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontColour: Colors.red
          ),
        ],
      ),
    );
  }

  Widget loadCurrency() {
    print("Admin Bank $adminAcc");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          height: 15.sp,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              label: 'Deposit Amount',
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontColour: AppAllColours.text
            ),
            SizedBox(
              height: 10.sp,
            ),
            TextFormField(
              controller: _controllerAmount,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15.sp,
                color: AppAllColours.text,
              ),
              keyboardType: TextInputType.number,
              cursorColor: AppAllColours.blackLine,
              decoration: InputDecoration(
                  filled: true,
                  fillColor: AppAllColours.container,
                  hintText: "Enter Your Deposit Amount",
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
        Text.rich(TextSpan(
            text: 'Upload Your Deposit Proof',
            style: TextStyle(
               fontSize: 16.sp,
              fontFamily: 'Manrope',
              color: AppAllColours.text,
              fontWeight: FontWeight.w500,
            ),
            children: <InlineSpan>[
              TextSpan(
                text: ' *',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: 'Manrope',
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              )
            ])),
        SizedBox(
          height: 15.sp,
        ),
        _imageFile == null
            ? Center(
          child: Column(
            children: [
              CustomSmallSizeButton(
                onTap: (){
                  customAlertBox(context, "Select action",
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        CustomSmallSizeButton(
                          onTap: (){
                            captureImage(ImageSource.gallery);
                          },
                          label: "Gallery",
                          width: 25.w,
                        ),
                        CustomSmallSizeButton(
                          onTap: (){
                            captureImage(ImageSource.camera);
                          },
                          label: "Camera",
                          width: 25.w,
                        ),
                       ],
                    ),
                    15.h,
                  );
                },
                label: "Upload",
                width: 35.w,
              ),
             ],
          ),
        )
            : InkWell(
          onTap: () {
            customAlertBox(context, "Select action",
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    CustomSmallSizeButton(
                      onTap: (){
                        captureImage(ImageSource.gallery);
                      },
                      label: "Gallery",
                      width: 25.w,
                    ),
                    CustomSmallSizeButton(
                      onTap: (){
                        captureImage(ImageSource.camera);
                      },
                      label: "Camera",
                      width: 25.w,
                    ),
                  ],
                ),
              15.h,
            );
          },
          child: Center(
            child: _imageFile != null
                ? Image.file(_imageFile!, width: 35.w)
                : const SizedBox.shrink(),
          ),
        ),
        SizedBox(height: 20.sp),
        Align(
          alignment: Alignment.centerLeft,
          child: Text.rich(TextSpan(
              text:
              'Upload your Image Like jpg & jpeg & png (MAX:2MB)',
              style: TextStyle(
                fontSize: 15.5.sp,
                fontFamily: 'Manrope',
                color: AppAllColours.text,
                fontWeight: FontWeight.w500,
              ),
              children: <InlineSpan>[
                TextSpan(
                  text: ' *',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontFamily: 'Manrope',
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ])),
        ),
        SizedBox(height: 15.sp),
        CustomLargeSizeButton(
          onTap: (){
            print("Value of Controller==========${_controllerAmount.text.toString()}");
            if (_controllerAmount.text.isEmpty) {

              CustomToast.show(
                msg: "Please fill price",
                context: context,
              );
            }
            else if (_imageFile != null) {
              setState(() {
                currencyDeposit = true;
                loading = true;
                doCurrencyDeposit(
                    "USD", _controllerAmount.text, _imageFile!, adminAccId);
              });
            } else {
              CustomToast.show(msg: "Please select an image", context: context);
            }
          },
          label: "Submit",
          color:AppAllColours.buttonBg,
          width: 100.w,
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
        //String item = TradeListResult.map(pairDataVal[index]).coinone + "/" +  TradeListResult.map(pairDataVal[index]).cointwo;
        return InkWell(
          onTap: () {
            setState(() {
              coinName = balanceDataVal[index].token.toString();
              print("coinName--->$coinName");

            });
            if(coinName.toString() == "ANDCO"){
              print("1111111111111111");
              print("Coin===$coinName");
              loading = false;
              setState(() {

                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const IcoBuytoken()));
              });
            }
            else{
              setState(() {
                isSelect = true;
                type = balanceDataVal[index].type.toString();
                print(type.toString());
                print("Coin NAme===${balanceDataVal[index].token}");
                coinName = balanceDataVal[index].token.toString();
                image = balanceDataVal[index].image.toString();

                print("object");
                if (type == "crypto" || type == "token") {
                  print("cryptooo");
                  typeIsCoin = true;
                  typeIsCurrency = false;
                  loading = true;
                  fetchCoinDeposit(coinName);
                  Navigator.pop(context);
                }
                else {
                  print("cryptoooelse");
                  typeIsCoin = false;
                  typeIsCurrency = true;
                  Navigator.pop(context);
                }

                coinName.toLowerCase() == 'xrp' ? isXrp = true : isXrp = false;

              });
            }


          },
          child: Padding(
            padding: EdgeInsets.only(bottom: 15.sp),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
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
                    label: balanceDataVal[index].token ?? balanceDataVal[index].currency ?? '',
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



  Future captureImage(ImageSource captureMode) async {
    Navigator.of(context, rootNavigator: true).pop('dialog');
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: captureMode);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      print(e);
    }
  }


  fetchCoinDeposit(String coin) {
    api.fetchCoinDepositData(coin).then((CoinDepositData res) {

      if(res.status == true && res.response != null){
        setState(() {
          coindep = res.response;
          address = res.response!.address ?? '';
          adresstext.text = address;
          print("immmiv$address");
          qrCode = res.response!.qrcode ?? '';
          balance = '';
          adminMinimum = '';
           loading = false;
        });
      }
      else{
        loading = false;
      }
     }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  doCurrencyDeposit(
      String currency, String amount, File file, String bankId) {
    api.doCurrencyDeposit(currency, amount, bankId, file).then((dynamic res) {
      res.stream.transform(utf8.decoder).listen((value) {
        CommonResponse response = CommonResponse.fromJson(json.decode(value));
        print("response$response");
        if (response.status == true) {
          setState(() {
            currencyDeposit = false;
            _imageFile = null;
            amount = "";
            _controllerAmount = TextEditingController(text: amount);
            loading = true;
            customSuccessDialog(response.message.toString(), () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>  const HomeScreen(),
                ),
              );
            }, context);
          });
        } else {
          setState(() {
            currencyDeposit = false;
            loading = false;
          });
        }
        customErrorDialog(response.message.toString(), context);
        print("Currency Deposit ${response.message}");
      });
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  getAdminBankData(String currency) {
    api.fetchAdminBankData(currency).then((AdminData res) {
      setState(() {
        loading = false;
        adminAcc = res.response;
        adminAccId = res.response?.adminBankId ?? '';
      });
      if (balanceDataVal.isNotEmpty) print("balanceDataVal${balanceDataVal[0].name}");
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }

  getWalletBalanceData() {
    loading = true;
    api.fetchWalletBalanceData().then((WalletBalData res) {
       setState(() {

        balanceDataVal = res.response ?? [];
        isSelect = true;
        if (balanceDataVal.isNotEmpty) {
          type = balanceDataVal[0].type ?? '';
          coinName = balanceDataVal[0].currency ?? balanceDataVal[0].name ?? 'Select Currency';
          image = balanceDataVal[0].image?.toString() ?? '';
        }

        if (type == "crypto") {
          typeIsCoin = true;
          typeIsCurrency = false;
          fetchCoinDeposit(coinName);
        } else {
          typeIsCoin = false;
          typeIsCurrency = true;
          getAdminBankData(coinName);
        }

      });
      if (balanceDataVal.isNotEmpty) print("balanceDataVal${balanceDataVal[0].type}");
    }).catchError((e) {
      loading = false;
      customErrorDialog(e.toString(), context);
    });
  }
}
