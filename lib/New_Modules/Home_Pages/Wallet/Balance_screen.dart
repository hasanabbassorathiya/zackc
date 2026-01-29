// ignore_for_file: avoid_print, file_names

import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/custom/custom_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'deposit_screen.dart';
import 'withdraw_Screen.dart';

class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  BalanceScreenState createState() => BalanceScreenState();
}

class BalanceScreenState extends State<BalanceScreen> {
  ApiUtils api = ApiUtils();
  bool loading = false;
  bool kes = true;
  bool usd = false;
  late List<WalletResponse> balanceDataValue;
  late String btcValue;
  late ScrollController _scrollController;

  @override
  void initState() {
    Future.delayed(Duration.zero).whenComplete(() {
      setState(() {
        _scrollController = ScrollController();
        balanceDataValue = [];
        loading = true;
        getWalletBalData();
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          AbsorbPointer(
            absorbing: loading,
            child: Opacity(
              opacity: loading ? 0.9 : 1.0,
              child: Padding(
                padding: EdgeInsets.all(15.sp),
                child: loadLiveDataUi(),
              ),
            ),
          ),
          CustomLoader(isloading: loading)
        ],
      ),
    );
  }

  Widget loadLiveDataUi() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 2.sp),
                child: Container(
                  height: 18.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                    gradient: AppAllColours.primaryGradient, // Use gradient instead of solid color
                    borderRadius: BorderRadius.circular(22.sp),
                    boxShadow: [
                      BoxShadow(
                        color: AppAllColours.buttonBg.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 5.sp,
                  ),
                  child: Container(
                    height: 20.h,
                    width: 92.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22.sp),
                      gradient: AppAllColours.darkCardGradient, // Dark gradient
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(15.sp),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: CustomText(
                            label: "Total Balance",
                            fontWeight: FontWeight.w800,
                            fontSize: 17.sp,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                        if (balanceDataValue.isNotEmpty) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CustomText(
                                    label: btcValue.toString(),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.hintText,
                                  ),
                                  SizedBox(
                                    width: 10.sp,
                                  ),
                                  CustomText(
                                    label:
                                        (balanceDataValue.first.token ?? balanceDataValue.first.currency ?? '').toString(),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.sp,
                                    fontColour: AppAllColours.hintText,
                                  ),
                                ],
                              ),
                              Container(
                                height: 4.h,
                                width: 20.w,
                                padding: EdgeInsets.all(8.sp),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(18.sp)),
                                  color: Colors.green,
                                ),
                                child: Center(
                                  child:                                   CustomText(
                                      label:
                                          "+ ${(double.tryParse((balanceDataValue.first.total ?? balanceDataValue.first.balance ?? 0).toString()) ?? 0).toStringAsFixed(3)} %",
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15.sp,
                                      fontColour: AppAllColours.whiteText),
                                ),
                              ),
                            ],
                          ),
                        ],
                        SizedBox(
                          height: 15.sp,
                        ),
                        Container(
                            height: 8.h,
                            width: 80.w,
                            decoration: BoxDecoration(
                              color: AppAllColours.backgroundColor.withOpacity(0.5), // Semi-transparent background
                              border: Border.all(
                                  color: AppAllColours.containerLight, // Subtle border
                                  width: 1.5.sp),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.sp)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const DepositScreen()));
                                  },
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 10.sp,
                                      ),
                                      SvgPicture.asset(
                                        AppAfterLoginImages.depositIcon,
                                        height: 22.sp,
                                      ),
                                      SizedBox(
                                        width: 15.sp,
                                      ),
                                      CustomText(
                                        label: "Deposit",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 17.sp,
                                        fontColour: AppAllColours.text,
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 15.sp,
                                ),
                                Container(
                                    height: 8.h,
                                    width: 3.sp,
                                    color: AppAllColours.blackLine),
                                SizedBox(
                                  width: 15.sp,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const WithdrawWidget()));
                                  },
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 10.sp,
                                      ),
                                      SvgPicture.asset(
                                        AppAfterLoginImages.withdrawIcon,
                                        height: 22.sp,
                                      ),
                                      SizedBox(
                                        width: 15.sp,
                                      ),
                                      CustomText(
                                        label: "Withdraw",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 17.sp,
                                        fontColour: AppAllColours.text,
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topLeft,
            child: CustomText(
              label: "Portfolio",
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
              fontColour: AppAllColours.text,
            ),
          ),
          SizedBox(
            height: 15.sp,
          ),
          GridView.builder(
              shrinkWrap: true,
              controller: _scrollController,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.5,
                crossAxisSpacing: 15.sp,
                mainAxisSpacing: 0.sp,
              ),
              itemCount: balanceDataValue.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    Container(
                      width: 45.w,
                      padding: EdgeInsets.all(15.sp),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20.sp)), // More rounded
                        gradient: AppAllColours.darkCardGradient, // Dark gradient
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                        border: Border.all(color: AppAllColours.containerLight.withOpacity(0.5), width: 1), // Subtle border
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    label: balanceDataValue[index].token ?? balanceDataValue[index].currency ?? '',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17.sp,
                                    fontColour: AppAllColours.text,
                                  ),
                                  CustomText(
                                    label: balanceDataValue[index].name ?? '',
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5.sp,
                                    fontColour: AppAllColours.hintText,
                                  ),
                                ],
                              ),
                              (balanceDataValue[index].image?.toString() ?? '').contains('.svg')
                                  ? SvgPicture.network(
                                      balanceDataValue[index].image?.toString() ?? "",
                                      height: 15.sp,
                                      placeholderBuilder:
                                          (BuildContext context) => SizedBox(
                                              width: 10.sp,
                                              height: 10.sp,
                                              child:
                                                  const CircularProgressIndicator()),
                                    )
                                  : Image.network(balanceDataValue[index].image?.toString() ?? '',
                                      height: 23.sp,
                                      loadingBuilder: (BuildContext context,
                                              Widget child,
                                              ImageChunkEvent? loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return Center(
                                                child: SizedBox(
                                                    width: 10.sp,
                                                    height: 10.sp,
                                                    child:
                                                        const CircularProgressIndicator()));
                                          }),
                            ],
                          ),
                          SizedBox(
                            height: 12.sp,
                          ),
                          CustomText(
                            label: double.parse(
                                    balanceDataValue[index].balance.toString())
                                .toStringAsFixed(2),
                            fontWeight: FontWeight.w800,
                            fontSize: 17.sp,
                            fontColour: AppAllColours.text,
                          ),
                        ],
                      ),
                    )
                  ],
                );
              }),
        ],
      ),
    );
  }

  getWalletBalData() {
    api.fetchWalletBalanceData().then((WalletBalData res) {
      setState(() {
        loading = false;
      });
      balanceDataValue = res.response ?? [];
      btcValue = (res.totalBtcAmount ?? '0').toString();
      print("1233$balanceDataValue");
    }).catchError((Object error) {
      print(error.toString());
      return null;
    });
  }
}
