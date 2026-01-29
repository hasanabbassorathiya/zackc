// ignore_for_file: library_private_types_in_public_api, depend_on_referenced_packages, non_constant_identifier_names, avoid_print, empty_catches, missing_return

import 'dart:convert';
import 'dart:io';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/AlertBox/custom_alert_box.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Images/all_images.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Button/custom_buttons.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:cryptoandcoapp/screens/Security_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:cryptoandcoapp/api/api_utils.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/country_list_model.dart';
import 'package:cryptoandcoapp/api/model/kyc_details_model.dart';
import 'package:cryptoandcoapp/custom/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../custom/custom_switch.dart';
import '../custom/customappbar.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  _KycScreenState createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  ApiUtils api = ApiUtils();
  bool loading = false;
  bool submitbutton = false;
  bool k1 = true;
  bool k2 = false;
  bool k3 = false;
  bool loadingUpdateKyc = false;
  File _imageFilefront;
  File _imageFileback;
  final kycFormKeyOne = GlobalKey<FormState>();
  final kycFormKeyTwo = GlobalKey<FormState>();
  TextEditingController editingControllerFirstName = TextEditingController();
  TextEditingController editingControllerLastName = TextEditingController();
  TextEditingController editingControllerEmail = TextEditingController();
  TextEditingController editingControllerDob = TextEditingController();
  TextEditingController editingControllerCity = TextEditingController();
  TextEditingController editingControllerZip = TextEditingController();
  TextEditingController editingControllerNationality = TextEditingController();
  TextEditingController editingControllerCountry = TextEditingController();
  TextEditingController editingControllerPhone = TextEditingController();
  TextEditingController editingControllerAddress = TextEditingController();
  TextEditingController editingControllerIdtype = TextEditingController();
  TextEditingController editingControllerIdnumber = TextEditingController();
  TextEditingController editingControllerIdnumberproof =
      TextEditingController();
  TextEditingController editingControllerIdOther = TextEditingController();
  TextEditingController editingControllerproof = TextEditingController();
  TextEditingController editingControllerProofNumber = TextEditingController();
  TextEditingController editingControllerProofExDate = TextEditingController();
  final TextEditingController _rutController = TextEditingController();
  late FocusNode firstNameNode;
  late FocusNode lastNameNode;
  late FocusNode cityNode;
  late FocusNode proofNode;
  late FocusNode addressNode;
  late FocusNode idnumberNode;
  late FocusNode idnumberproofNode;
  String proofType;
  String countryName;
  String countryId;
  final List<String> _dropdownValues = [
    'Passport',
    'National ID',
    "Driver's License",
    'Other'
  ];
  String status = 'Kindly upload your Details';
  final _searchView = TextEditingController();
  List<CountryListResponse> countryListValues = [];
  List<String> idtypeValues = [
    "National ID",
    "Passport",
    "Driver's License",
  ];
  DateTime selectedDateOfBirth;
  DateTime selectedExDate;
  bool showImage = false;
  String fileType = '';
  String frontImage = '';
  String frontImageLocal = '';
  bool otherType = false;
  bool loadingFront = false;
  String backImage = '';
  String backImageLocal = '';
  bool loadingBack = false;
  bool enableDetails = true;
  bool enableFrontProof = true;
  bool enableBackProof = true;
  String kycAlert = 'KYC Not Complete';
  int kycId;
  String platform = "";
  dynamic stat;
  List<bool> steps = [true, false, false];

  @override
  void initState() {
    proofType = _dropdownValues.first;
    _rutController.clear();
    frontImageLocal = "";
    backImageLocal = "";
    super.initState();
    selectedDateOfBirth = DateTime((DateTime.now()).year - 18,
        (DateTime.now()).month, (DateTime.now()).day); //DateTime.now();
    selectedExDate = DateTime.now().add(const Duration(days: 1));
    loading = true;
    getCountryListApi();
    getKYCData();
    steps[0] = true;
    firstNameNode = FocusNode();
    lastNameNode = FocusNode();
    cityNode = FocusNode();
    proofNode = FocusNode();
    addressNode = FocusNode();
    idnumberNode = FocusNode();
    idnumberproofNode = FocusNode();
    setState(() {
      if (Platform.isIOS) {
        platform = "iOs";
      } else if (Platform.isAndroid) {
        platform = "Android";
      } else {
        platform = "";
      }
    });
  }

  Future<void> _selectDate(BuildContext context, bool isDob,
      DateTime initialDate, DateTime firstDate, DateTime lastDate) async {
    final DateTime picked = await showDatePicker(
        builder: (context, Widget child) {
          return Theme(
              data: ThemeData.light().copyWith(
                  colorScheme:
                      const ColorScheme.light(primary: AppColors.text3_color),
                  buttonTheme: const ButtonThemeData(
                      textTheme: ButtonTextTheme.primary)),
              child: child);
        },
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate);
    final DateFormat formatter = DateFormat('dd-MM-yyyy');
    setState(() {
      if (isDob) {
        selectedDateOfBirth = picked;
        editingControllerDob = TextEditingController(
            text: formatter.format(picked).toString().split(' ')[0]);
      } else {
        selectedExDate = picked;
        editingControllerProofExDate = TextEditingController(
            text: formatter.format(selectedExDate).toString().split(' ')[0]);
      }
    });
    }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: true,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            backgroundColor: AppAllColours.backgroundColor,
            appBar: customAppbar("KYC Verification", context),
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
                        child: loadKYCUi(),
                      ),
                    ),
                  ),
                ),
                CustomLoader(isloading: loading)
              ],
            ),
          ),
        ));
  }

  Widget loadKYCUi() {
    return Column(
      children: [
        SizedBox(
          height: 8.h,
          child: Stack(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 5.w,
                  ),
                  steps[0]
                      ? Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 3.h,
                              width: 3.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppAllColours.blackLine,
                                border: Border.all(
                                  width: 5.sp,
                                  color: AppAllColours.blackLine,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 2.h,
                              width: 2.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppAllColours.blackLine,
                                border: Border.all(
                                  width: 5.sp,
                                  color: AppAllColours.blackLine,
                                ),
                              ),
                            ),
                          ],
                        ),
                  steps[0] && steps[1]
                      ? Container(
                          color: AppAllColours.blackLine,
                          height: 0.2.h,
                          width: 32.w,
                        )
                      : Container(
                          color: AppAllColours.hintText,
                          height: 0.2.h,
                          width: 32.w,
                        ),
                  steps[0] && steps[1]
                      ? Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 3.h,
                              width: 3.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppAllColours.blackLine,
                                border: Border.all(
                                  width: 5.sp,
                                  color: AppAllColours.blackLine,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 3.h,
                              width: 3.h,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppAllColours.buttonBg,
                                  border: Border.all(
                                    color: AppAllColours.blackLine,
                                  )),
                            ),
                          ],
                        ),
                  steps[0] && steps[1] && steps[2]
                      ? Container(
                          color: AppAllColours.blackLine,
                          height: 0.2.h,
                          width: 32.w,
                        )
                      : Container(
                          color: AppAllColours.hintText,
                          height: 0.2.h,
                          width: 32.w,
                        ),
                  steps[0] && steps[1] && steps[2]
                      ? Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 3.h,
                              width: 3.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppAllColours.blackLine,
                                border: Border.all(
                                  width: 5.sp,
                                  color: AppAllColours.blackLine,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              height: 3.h,
                              width: 3.h,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppAllColours.buttonBg,
                                  border: Border.all(
                                    color: AppAllColours.blackLine,
                                  )),
                            ),
                          ],
                        ),
                ],
              ),
              steps[0]
                  ? Positioned(
                      top: 3.5.h,
                      left: 2.w,
                      child: CustomText(
                        label: "Personal",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.text,
                      ),
                    )
                  : Positioned(
                      top: 3.5.h,
                      left: 2.w,
                      child: CustomText(
                        label: "Personal",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.text,
                      ),
                    ),
              steps[0] && steps[1]
                  ? Positioned(
                      top: 3.5.h,
                      left: 40.w,
                      child: CustomText(
                        label: "ID Proof",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.text,
                      ),
                    )
                  : Positioned(
                      top: 3.5.h,
                      left: 40.w,
                      child: CustomText(
                        label: "ID Proof",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.hintText,
                      ),
                    ),
              steps[0] && steps[1] && steps[2]
                  ? Positioned(
                      top: 3.5.h,
                      right: 0.w,
                      child: CustomText(
                        label: "ID Attachments",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.text,
                      ),
                    )
                  : Positioned(
                      top: 3.5.h,
                      right: 0.w,
                      child: CustomText(
                        label: "ID Attachments",
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        fontColour: AppAllColours.hintText,
                      ),
                    )
            ],
          ),
        ),
        Column(
          children: [
            Visibility(
              visible: k1,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                      color: AppAllColours.container,
                    ),
                    child: Form(
                        key: kycFormKeyOne,
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 10.sp, right: 10.sp),
                              child: TextFormField(
                                controller: editingControllerFirstName,
                                focusNode: firstNameNode,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.sp,
                                  color: AppAllColours.text,
                                ),
                                cursorColor: AppAllColours.blackLine,
                                keyboardType: TextInputType.text,
                                onFieldSubmitted: (term) {
                                  firstNameNode.unfocus();
                                  FocusScope.of(context)
                                      .requestFocus(lastNameNode);
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'First name field is required';
                                  } else if (value.trim().toString() == "") {
                                    return 'First name field is required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppAllColours.container,
                                    hintText: "Enter Your Fist Name",
                                    hintStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.5.sp,
                                      color: AppAllColours.hintText,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.sp)),
                                      borderSide: BorderSide.none,
                                    ),
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15.sp, vertical: 15.sp)),
                              ),
                            ),
                            Divider(
                              color: AppAllColours.blackLine,
                              thickness: 2.sp,
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 10.sp, right: 10.sp),
                              child: TextFormField(
                                controller: editingControllerLastName,
                                focusNode: lastNameNode,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.sp,
                                  color: AppAllColours.text,
                                ),
                                cursorColor: AppAllColours.blackLine,
                                keyboardType: TextInputType.text,
                                onFieldSubmitted: (term) {
                                  lastNameNode.unfocus();
                                  FocusScope.of(context)
                                      .requestFocus(lastNameNode);
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Last name field is required';
                                  } else if (value.trim().toString() == "") {
                                    return 'Last name field is required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppAllColours.container,
                                    hintText: "Enter Your Last Name",
                                    hintStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.5.sp,
                                      color: AppAllColours.hintText,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.sp)),
                                      borderSide: BorderSide.none,
                                    ),
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15.sp, vertical: 15.sp)),
                              ),
                            ),
                            Divider(
                              color: AppAllColours.blackLine,
                              thickness: 2.sp,
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 10.sp, right: 10.sp),
                              child: GestureDetector(
                                onTap: () {
                                  if (enableDetails) {
                                    print(
                                        "Current date : $selectedDateOfBirth");
                                    selectedDateOfBirth = DateTime(
                                        (DateTime.now()).year - 18,
                                        (DateTime.now()).month,
                                        (DateTime.now()).day);
                                    _selectDate(
                                        context,
                                        true,
                                        DateTime(
                                            selectedDateOfBirth.year,
                                            selectedDateOfBirth.month,
                                            selectedDateOfBirth.day),
                                        DateTime(
                                            selectedDateOfBirth.year - 100,
                                            selectedDateOfBirth.month,
                                            selectedDateOfBirth.day),
                                        DateTime(
                                            selectedDateOfBirth.year,
                                            selectedDateOfBirth.month,
                                            selectedDateOfBirth.day));
                                  }
                                },
                                child: AbsorbPointer(
                                  child: TextFormField(
                                    textInputAction: TextInputAction.done,
                                    controller: editingControllerDob,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.sp,
                                      color: AppAllColours.text,
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'DOB field is required';
                                      }
                                      return null;
                                    },
                                    cursorColor: AppAllColours.blackLine,
                                    decoration: InputDecoration(
                                        suffixIcon: Icon(
                                          Icons.calendar_month,
                                          size: 20.sp,
                                          color: AppAllColours.hintText,
                                        ),
                                        filled: true,
                                        fillColor: AppAllColours.container,
                                        hintText: "Date Of Birth",
                                        hintStyle: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.5.sp,
                                          color: AppAllColours.hintText,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10.sp)),
                                          borderSide: BorderSide.none,
                                        ),
                                        isDense: true,
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 15.sp,
                                            vertical: 15.sp)),
                                  ),
                                ),
                              ),
                            ),
                            Divider(
                              color: AppAllColours.blackLine,
                              thickness: 2.sp,
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 10.sp, right: 10.sp),
                              child: TextFormField(
                                controller: editingControllerCity,
                                focusNode: cityNode,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.sp,
                                  color: AppAllColours.text,
                                ),
                                cursorColor: AppAllColours.blackLine,
                                keyboardType: TextInputType.text,
                                onFieldSubmitted: (term) {
                                  cityNode.unfocus();
                                  FocusScope.of(context)
                                      .requestFocus(addressNode);
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'City field is required';
                                  } else if (value.trim().toString() == "") {
                                    return 'City field is required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppAllColours.container,
                                    hintText: "Enter Your City",
                                    hintStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.5.sp,
                                      color: AppAllColours.hintText,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.sp)),
                                      borderSide: BorderSide.none,
                                    ),
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15.sp, vertical: 15.sp)),
                              ),
                            ),
                            Divider(
                              color: AppAllColours.blackLine,
                              thickness: 2.sp,
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 10.sp, right: 10.sp),
                              child: TextFormField(
                                maxLines: 4,
                                controller: editingControllerAddress,
                                focusNode: addressNode,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.sp,
                                  color: AppAllColours.text,
                                ),
                                cursorColor: AppAllColours.blackLine,
                                keyboardType: TextInputType.text,
                                onFieldSubmitted: (term) {
                                  addressNode.unfocus();
                                  FocusScope.of(context)
                                      .requestFocus(addressNode);
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Address Field is Required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppAllColours.container,
                                    hintText: "Enter Your Address",
                                    hintStyle: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.5.sp,
                                      color: AppAllColours.hintText,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10.sp)),
                                      borderSide: BorderSide.none,
                                    ),
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15.sp, vertical: 15.sp)),
                              ),
                            ),
                          ],
                        )),
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  CustomLargeSizeButton(
                    label: "Next",
                    onTap: () {
                      setState(() {
                        if (kycFormKeyOne.currentState.validate()) {
                          setState(() {
                            steps[0] = true;
                            steps[1] = true;
                            steps[2] = false;
                            k2 = true;
                            k1 = false;
                          });
                        }
                      });
                    },
                    width: 100.w,
                  ),
                ],
              ),
            ),
            Visibility(
                visible: k2,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                        color: AppAllColours.container,
                      ),
                      child: Form(
                          key: kycFormKeyTwo,
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 10.sp, right: 10.sp),
                                child: GestureDetector(
                                  onTap: () {
                                    if (enableDetails) {
                                      _searchView.clear();
                                      print("Country");
                                      showIdTypeList();
                                    }
                                  },
                                  child: AbsorbPointer(
                                    child: TextFormField(
                                      enabled: enableDetails,
                                      enableInteractiveSelection: true,
                                      textInputAction: TextInputAction.done,
                                      controller: editingControllerIdtype,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15.sp,
                                        color: AppAllColours.text,
                                      ),
                                      cursorColor: AppAllColours.blackLine,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'ID Document Type field is required';
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: AppAllColours.hintText,
                                            size: 22.sp,
                                          ),
                                          filled: true,
                                          fillColor: AppAllColours.container,
                                          hintStyle: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.5.sp,
                                            color: AppAllColours.hintText,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10.sp)),
                                            borderSide: BorderSide.none,
                                          ),
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15.sp,
                                              vertical: 15.sp)),
                                    ),
                                  ),
                                ),
                              ),
                              Divider(
                                color: AppAllColours.blackLine,
                                thickness: 2.sp,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 10.sp, right: 10.sp),
                                child: TextFormField(
                                  controller: editingControllerIdnumber,
                                  focusNode: idnumberNode,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.sp,
                                    color: AppAllColours.text,
                                  ),
                                  keyboardType: TextInputType.number,
                                  cursorColor: AppAllColours.blackLine,
                                  onFieldSubmitted: (term) {
                                    idnumberNode.unfocus();
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'ID Document Number field is required';
                                    } else if (value.trim().toString() == "") {
                                      return 'ID Document Number field is required';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppAllColours.container,
                                      hintText: "ID Document Number",
                                      hintStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.5.sp,
                                        color: AppAllColours.hintText,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.sp)),
                                        borderSide: BorderSide.none,
                                      ),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 15.sp, vertical: 15.sp)),
                                ),
                              ),
                              Divider(
                                color: AppAllColours.blackLine,
                                thickness: 2.sp,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 10.sp, right: 10.sp),
                                child: TextFormField(
                                  controller: editingControllerIdnumberproof,
                                  focusNode: idnumberproofNode,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.sp,
                                    color: AppAllColours.text,
                                  ),
                                  keyboardType: TextInputType.text,
                                  cursorColor: AppAllColours.blackLine,
                                  onFieldSubmitted: (term) {
                                    idnumberNode.unfocus();
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Proof of Address field is required';
                                    } else if (value.trim().toString() == "") {
                                      return 'Proof of Address field is required';
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppAllColours.container,
                                      hintText: "Proof of Address",
                                      hintStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.5.sp,
                                        color: AppAllColours.hintText,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.sp)),
                                        borderSide: BorderSide.none,
                                      ),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 15.sp, vertical: 15.sp)),
                                ),
                              ),
                              Divider(
                                color: AppAllColours.blackLine,
                                thickness: 2.sp,
                              ),
                              Padding(
                                padding:
                                    EdgeInsets.only(left: 10.sp, right: 10.sp),
                                child: GestureDetector(
                                  onTap: () {
                                    if (enableDetails) {
                                      print(
                                          "Current date : $selectedDateOfBirth");
                                      selectedExDate = DateTime(
                                          (DateTime.now()).year,
                                          (DateTime.now()).month,
                                          (DateTime.now()).day + 1);
                                      _selectDate(
                                          context,
                                          false,
                                          DateTime(
                                              selectedExDate.year,
                                              selectedExDate.month,
                                              selectedExDate.day),
                                          DateTime(
                                              selectedExDate.year,
                                              selectedExDate.month,
                                              selectedExDate.day),
                                          DateTime(
                                              selectedExDate.year + 100,
                                              selectedExDate.month,
                                              selectedExDate.day));
                                    }
                                  },
                                  child: AbsorbPointer(
                                    child: TextFormField(
                                      enabled: enableDetails,
                                      enableInteractiveSelection: true,
                                      textInputAction: TextInputAction.done,
                                      controller: editingControllerProofExDate,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15.sp,
                                        color: AppAllColours.text,
                                      ),
                                      cursorColor: AppAllColours.blackLine,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Expiry Date field is required';
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                          suffixIcon: Icon(
                                            Icons.calendar_month,
                                            size: 20.sp,
                                            color: AppAllColours.hintText,
                                          ),
                                          filled: true,
                                          fillColor: AppAllColours.container,
                                          hintText: "Expiry Date",
                                          hintStyle: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.5.sp,
                                            color: AppAllColours.hintText,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10.sp)),
                                            borderSide: BorderSide.none,
                                          ),
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15.sp,
                                              vertical: 15.sp)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )),
                    ),
                    SizedBox(
                      height: 20.sp,
                    ),
                    CustomLargeSizeButton(
                      onTap: () {
                        setState(() {
                          if (kycFormKeyTwo.currentState.validate()) {
                            setState(() {
                              steps[0] = true;
                              steps[1] = true;
                              steps[2] = true;
                              showImage = true;
                              k2 = false;
                            });
                          }
                        });
                      },
                      label: "Next",
                    ),
                    SizedBox(
                      height: 20.sp,
                    ),
                    Visibility(
                      visible: !showImage,
                      child: Container(),
                    ),
                    CustomLargeSizeButton(
                      onTap: () {
                        setState(() {
                          steps[0] = true;
                          steps[1] = false;
                          steps[2] = false;
                          k2 = false;
                          k1 = true;
                        });
                      },
                      label: "Back",
                    ),
                  ],
                )),
            Visibility(
              visible: showImage,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                      color: AppAllColours.container,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Visibility(
                            visible: !loadingFront,
                            child: SizedBox(
                              height: 12.h,
                              width: 100.w,
                              child: GestureDetector(
                                onTap: () {
                                  if (enableFrontProof) {
                                    fileType = 'front';
                                    selectAction();
                                  }
                                },
                                child: proofFrontImage(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  Container(
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                      color: AppAllColours.container,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        child: SizedBox(
                            height: 12.h,
                            width: 100.w,
                            child: Visibility(
                              visible: !loadingBack,
                              child: SizedBox(
                                height: 12.h,
                                width: 100.w,
                                child: GestureDetector(
                                  onTap: () {
                                    if (enableBackProof) {
                                      fileType = 'back';
                                      selectAction2();
                                    }
                                  },
                                  child: proofBackImage(),
                                ),
                              ),
                            )),
                        onTap: () {
                          if (enableBackProof) {
                            fileType = 'back';
                            selectAction2();
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  submitbutton
                      ? const SizedBox()
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            kycId != null
                                ? CustomLargeSizeButton(
                                    onTap: () {
                                      setState(() {
                                        loading = true;
                                        CustomToast.show(
                                          msg: "You Have Already Completed KYC",
                                          context: context,
                                        );
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const SecurityPage()),
                                        );
                                      });
                                    },
                                    label: "Submit",
                                    width: 100.w,
                                  )
                                : CustomLargeSizeButton(
                                    onTap: () {
                                      setState(() {
                                        loading = true;
                                        doUpdateKYCBasic();
                                      });
                                    },
                                    label: "Submit",
                                    width: 100.w,
                                  ),
                            SizedBox(
                              height: 20.sp,
                            ),
                          ],
                        ),
                  CustomLargeSizeButton(
                    onTap: () {
                      setState(() {
                        steps[0] = true;
                        steps[1] = true;
                        steps[2] = false;
                        showImage = false;
                        k2 = true;
                        k1 = false;
                      });
                    },
                    label: "Back",
                  ),
                ],
              ),
            ),
            Visibility(
              visible: !showImage,
              child: Center(
                child: cancelButton(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  showIdTypeList() {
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
              height: 20.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.sp),
                color: AppAllColours.backgroundColor,
              ),
              child: SingleChildScrollView(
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
                              label: 'ID Type',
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
                      child: Expanded(
                        flex: 1,
                        child: _idtypeList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget _idtypeList() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: idtypeValues.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            setState(() {
              editingControllerIdtype =
                  TextEditingController(text: idtypeValues[index]);
              if (editingControllerIdtype.text == "Other") {
                otherType = true;
              } else {
                otherType = false;
              }
            });
            Navigator.pop(context);
          },
          child: Padding(
            padding: EdgeInsets.only(bottom: 15.sp),
            child: CustomText(
              label: idtypeValues[index],
              fontWeight: FontWeight.normal,
              fontSize: 16.sp,
              fontColour: AppAllColours.text,
            ),
          ),
        );
      },
    );
  }

  Widget cancelButton(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        "",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16.sp,
          fontFamily: 'Manrope',
          color: AppAllColours.text,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget proofFrontImage() {
    print("local$frontImageLocal");
    if (frontImage == '' && frontImageLocal == '') {
      print("00000");
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/others/attach.svg',
            color: AppAllColours.hintText,
          ),
          SizedBox(
            height: 15.sp,
          ),
          Text.rich(TextSpan(
              text: "Upload Your ID Front Document",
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
                    fontSize: 15.5.sp,
                    fontFamily: 'Manrope',
                    color: Colors.red,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ])),
        ],
      );
    } else if (frontImageLocal == "FrontImage") {
      print("Picker Image$_imageFilefront");
      print("11111");
      return Image.file(
        _imageFilefront,
      );
    } else if (frontImageLocal == "api") {
      print("Front$frontImage");
      print(frontImage.toString());
      print("22222");
      return Image.network(
        frontImage,
      );
    } else {
      print("11111");
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/others/attach.svg',
            color: AppAllColours.hintText,
          ),
          SizedBox(
            height: 15.sp,
          ),
          Text.rich(TextSpan(
              text: "Upload Your ID Front Document",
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
                    fontSize: 15.5.sp,
                    fontFamily: 'Manrope',
                    color: Colors.red,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ])),
        ],
      );
    }
  }

  Widget proofBackImage() {
    print("backLocal$backImageLocal");
    if (backImage == '' && backImageLocal == '') {
      print("back00000");
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/others/attach.svg',
            color: AppAllColours.hintText,
          ),
          SizedBox(
            height: 15.sp,
          ),
          Text.rich(TextSpan(
              text: "Upload Your ID Back Document",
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
                    fontSize: 15.5.sp,
                    fontFamily: 'Manrope',
                    color: Colors.red,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ])),
        ],
      );
    } else if (backImageLocal == "FrontImage") {
      print("Back Picker Image$_imageFileback");
      print("back11111");
      return Image.file(
        _imageFileback,
      );
    } else if (backImageLocal == "api") {
      print("Back$backImage");
      print(backImage.toString());
      print("2back2222");
      return Image.network(
        backImage,
      );
    } else {
      print("back00000");
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/others/attach.svg',
            color: AppAllColours.hintText,
          ),
          SizedBox(
            height: 15.sp,
          ),
          Text.rich(TextSpan(
              text: "Upload Your ID Back Document",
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
                    fontSize: 15.5.sp,
                    fontFamily: 'Manrope',
                    color: Colors.red,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ])),
        ],
      );
    }
  }

  selectAction() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                ),
                insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.sp),
                    color: AppAllColours.backgroundColor,
                  ),
                  height: 20.h,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12.sp),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "Select action",
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                      Divider(
                        color: AppAllColours.blackLine,
                        thickness: 2.sp,
                      ),
                      Padding(
                        padding: EdgeInsets.all(15.sp),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CustomSmallSizeButton(
                              label: "Gallery",
                              onTap: () {
                                captureImage(
                                  ImageSource.gallery,
                                );
                              },
                            ),
                            CustomSmallSizeButton(
                              label: "Camera",
                              onTap: () {
                                captureImage(
                                  ImageSource.camera,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Future captureImage(
    ImageSource captureMode,
  ) async {
    Navigator.of(context, rootNavigator: true).pop('dialog');
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: captureMode);
      if (pickedFile != null) {
        setState(() {
          _imageFilefront = File(pickedFile.path);
          frontImageLocal = "FrontImage";
          print("image file== $pickedFile");
        });
      } else {
        print("IMAGE ALL - no file selected");
      }
    } catch (e) {}
  }

  selectAction2() {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => StatefulBuilder(
              builder: (context, setState) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.sp)),
                ),
                insetPadding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.sp),
                    color: AppAllColours.backgroundColor,
                  ),
                  height: 20.h,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12.sp),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomText(
                            label: "Select action",
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                            fontColour: AppAllColours.text,
                          ),
                        ),
                      ),
                      Divider(
                        color: AppAllColours.blackLine,
                        thickness: 2.sp,
                      ),
                      Padding(
                        padding: EdgeInsets.all(15.sp),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            CustomSmallSizeButton(
                              label: "Gallery",
                              onTap: () {
                                captureImage2(ImageSource.gallery);
                              },
                            ),
                            CustomSmallSizeButton(
                              label: "Camera",
                              onTap: () {
                                captureImage2(ImageSource.camera);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Future captureImage2(ImageSource captureMode) async {
    Navigator.of(context, rootNavigator: true).pop('dialog');
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: captureMode);
      if (pickedFile != null) {
        setState(() {
          _imageFileback = File(pickedFile.path);
          backImageLocal = "FrontImage";
          print("image file== $pickedFile");
        });
      } else {
        print("IMAGE ALL - no file selected");
      }
    } catch (e) {}
  }

  getKYCData() {
    print("APICalled");
    api.getKycDetails().then((KycDetailData res) {
      setState(() {
        loading = false;
        if (res.status == true) {
          if (res.message.status.toString() == "2") {
            submitbutton = true;
          }

          if (res.message.status.toString() == "7") {
            print("iddddddddddd");
            editingControllerFirstName.clear();
            editingControllerLastName.clear();
            editingControllerDob.clear();
            editingControllerEmail.clear();
            editingControllerCity.clear();
            editingControllerCountry.clear();
            editingControllerPhone.clear();
            editingControllerAddress.clear();
            editingControllerIdtype.clear();
            editingControllerIdnumber.clear();
            editingControllerProofNumber.clear();
            editingControllerProofExDate.clear();
            editingControllerIdnumberproof.clear();
            _rutController.text = '';
            frontImage = '';
            backImage = '';
          } else {
            frontImage = res.message.frontImg;
            backImage = res.message.backImg;
            frontImageLocal = "api";
                      backImageLocal = "api";
                      kycId = res.message.kycId;
            stat = res.message.status.toString();
            editingControllerFirstName =
                TextEditingController(text: res.message.fname.toString());
            editingControllerLastName =
                TextEditingController(text: res.message.lname.toString());

            editingControllerDob =
                TextEditingController(text: res.message.dob.toString());
            editingControllerCity =
                TextEditingController(text: res.message.city.toString());
            editingControllerIdnumberproof = TextEditingController(
                text: res.message.proofOfAddress.toString());
            if (countryListValues.isNotEmpty) {
              for (int i = 0; i < countryListValues.length; i++) {
                if (countryListValues[i].id.toString() ==
                    res.message.country.toString()) {
                  editingControllerCountry = TextEditingController(
                      text: countryListValues[i].name.toString());
                }
              }
            } else {
              editingControllerCountry =
                  TextEditingController(text: res.message.country.toString());
            }
            editingControllerAddress =
                TextEditingController(text: res.message.address.toString());
            editingControllerIdtype.text = res.message.idType.toString();
            editingControllerIdnumber.text = res.message.idNumber.toString();
            editingControllerProofNumber =
                TextEditingController(text: res.message.idNumber.toString());
            editingControllerProofExDate =
                TextEditingController(text: res.message.idExp.toString());
            _rutController.text = res.message.idNumber.toString();
                    }
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  getCountryListApi() {
    api.fetchCountryList().then((CountryList res) {
      setState(() {
        if (res.status == true) {
          countryListValues = res.response.toList();
          countryName = countryListValues[0].name.toString();
          countryId = countryListValues[0].id.toString();
          getKYCData();
        }
      });
    }).catchError((Object error) {
      print(error.toString());
      setState(() {
        loading = false;
      });
    });
  }

  doUpdateKYCBasic() {
    api
        .doUpdateKone(
            editingControllerFirstName.text.toString(),
            editingControllerLastName.text.toString(),
            editingControllerDob.text.toString(),
            editingControllerCity.text.toString(),
            editingControllerIdtype.text.toString(),
            editingControllerIdnumber.text.toString(),
            editingControllerAddress.text.toString(),
            editingControllerIdnumberproof.text.toString(),
            editingControllerProofExDate.text.toString(),
            _imageFilefront,
            _imageFileback)
        .then((dynamic res) {
      res.stream.transform(utf8.decoder).listen((value) {
        CommonResponse res = CommonResponse.fromJson(json.decode(value));
        loading = false;
        setState(() {
          loading = false;
          if (res.status == true) {
            print("KYCUpdateStatusSuccess#####");
            kycAlert = 'KYC Not Complete';
            customSuccessDialog(res.message.toString(), () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SecurityPage()));
            }, context);
          } else {
            showImage = false;
            customErrorDialog(res.message.toString(), context);
          }
          loadingUpdateKyc = false;
          status = 'Waiting for Admin Approval';
        });
        print("Response ${res.message}");
      });
    }).catchError((e) {
      loading = false;
      loadingUpdateKyc = false;
      customErrorDialog(e.toString(), context);
    });
  }
}
