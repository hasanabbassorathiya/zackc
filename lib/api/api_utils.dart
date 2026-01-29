import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:cryptoandcoapp/services/api_client.dart';
import 'package:cryptoandcoapp/services/auth_service.dart';
import 'package:cryptoandcoapp/services/wallet_service.dart';
import 'package:cryptoandcoapp/services/trade_service.dart';

// Models
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/login_model.dart' hide Response;
import 'package:cryptoandcoapp/api/model/register_data.dart';
import 'package:cryptoandcoapp/api/model/profile_model.dart';
import 'package:cryptoandcoapp/api/model/country_list_model.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/api/model/coin_deposit_data.dart';
import 'package:cryptoandcoapp/api/model/withdraw_detailsdata.dart';
import 'package:cryptoandcoapp/api/model/checkWithdraw.dart';
import 'package:cryptoandcoapp/api/model/Bank_list.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:cryptoandcoapp/api/model/IcoCurrencyModel.dart';
import 'package:cryptoandcoapp/api/model/Admin_Bank_data.dart';
import 'package:cryptoandcoapp/api/model/depositcoinhistory.dart';
import 'package:cryptoandcoapp/api/model/depositfiatModel.dart';
import 'package:cryptoandcoapp/api/model/Withdraw_History.dart';
import 'package:cryptoandcoapp/api/model/BuyHistory.dart';
import 'package:cryptoandcoapp/api/model/orderHistory.dart';
import 'package:cryptoandcoapp/api/model/openhistoryModel.dart';
import 'package:cryptoandcoapp/api/model/getnonliqordermodel.dart';
import 'package:cryptoandcoapp/api/model/orderbook.dart';
import 'package:cryptoandcoapp/api/model/cancel_trade%20model.dart';
import 'package:cryptoandcoapp/api/model/activity_model.dart';
import 'package:cryptoandcoapp/api/model/GetAnti.dart';
import 'package:cryptoandcoapp/api/model/conversionRate.dart';
import 'package:cryptoandcoapp/api/model/confirmmodel.dart';
import 'package:cryptoandcoapp/api/model/convert.dart';
import 'package:cryptoandcoapp/api/model/ToCurrency.dart';
import 'package:cryptoandcoapp/api/model/convertHistoryModel.dart';
import 'package:cryptoandcoapp/api/model/usersecurity.dart';
import 'package:cryptoandcoapp/api/model/Google_2fa_data.dart' hide Response;
import 'package:cryptoandcoapp/api/model/recoverykey.dart';
import 'package:cryptoandcoapp/api/model/TradeHistorydataModell.dart';
import 'package:cryptoandcoapp/api/model/support_list_data.dart' hide Response;
import 'package:cryptoandcoapp/api/model/chat_list_data.dart';
import 'package:cryptoandcoapp/api/model/deviceModel.dart';
import 'package:cryptoandcoapp/api/model/IcoHistory.dart';
import 'package:cryptoandcoapp/api/model/IcoStageModel.dart';
import 'package:cryptoandcoapp/api/model/IEOLaunchpadmodel.dart';
import 'package:cryptoandcoapp/api/model/IEOLaunchPadTwo.dart';
import 'package:cryptoandcoapp/api/model/IEOHistory.dart';
import 'package:cryptoandcoapp/api/model/icoOverviewModel.dart';
import 'package:cryptoandcoapp/api/model/IcoCheckModel.dart';
import 'package:cryptoandcoapp/api/model/ICOChart.dart';
import 'package:cryptoandcoapp/api/model/icopricemodel.dart';
import 'package:cryptoandcoapp/api/model/kyc_details_model.dart';

class ApiUtils {
  final AuthService _authService = AuthService();
  final WalletService _walletService = WalletService();
  final TradeService _tradeService = TradeService();
  final ApiClient _apiClient = ApiClient();

  // Authentication
  Future<LoginData> doLogin(String email, String password, String deviceType, String deviceToken, String deviceId, String ip) {
    return _authService.login(email: email, password: password, deviceType: deviceType, deviceToken: deviceToken, deviceId: deviceId, ip: ip);
  }

  Future<LoginData> doPhoneLogin(String phone, String password, String deviceType, String deviceToken, String deviceId, String ip) {
    return _authService.phoneLogin(phone: phone, password: password, deviceType: deviceType, deviceToken: deviceToken, deviceId: deviceId, ip: ip);
  }

  /// Alias for Face ID / biometric login - uses same login endpoint
  Future<LoginData> doLoginFace(String email, String password, String deviceType, String deviceToken, String deviceId, String ip) {
    return doLogin(email, password, deviceType, deviceToken, deviceId, ip);
  }

  Future<RegisterData> doRegister(String name, String email, String username, String password, String confirmPassword, String deviceType, String deviceId, String deviceToken) {
    return _authService.register(name: name, email: email, username: username, password: password, confirmPassword: confirmPassword, deviceType: deviceType, deviceId: deviceId, deviceToken: deviceToken);
  }

  Future<CommonResponse> doForgetPass(String email) {
    return _authService.forgotPassword(email);
  }

  Future<CommonResponse> doSetPass(String email, String otp, String password, String confirmPassword) {
    return _authService.resetPassword(email: email, otp: otp, password: password, confirmPassword: confirmPassword);
  }

  Future<CommonResponse> deleteUser() {
    return _authService.deleteUser();
  }

  // Profile
  Future<ProfileDetails> getProfileDetails() async {
    try {
      final response = await _apiClient.dio.get('userProfile');
      return ProfileDetails.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch profile: $e');
    }
  }

  Future<CountryList> fetchCountryList() async {
    try {
      final response = await _apiClient.dio.get('getCountryDetails');
      return CountryList.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch country list: $e');
    }
  }

  Future<CommonResponse> changePassword(String currentPassword, String newPassword, String confirmPassword) async {
    try {
      final response = await _apiClient.dio.post('updatePassword', data: {
        "current_password": currentPassword,
        "new_password": newPassword,
        "confirm_password": confirmPassword,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to change password: $e');
    }
  }

  Future<CommonResponse> updateProfileDetails(String phone, String username, String countryId, String fullname) async {
    try {
      final response = await _apiClient.dio.post('updateProfile', data: {
        "phone": phone,
        "username": username,
        "country": countryId,
        "fullname": fullname
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  Future<CommonResponse> doProfileImageUpdateApi(File file) async {
    try {
      String fileName = file.path.split('/').last;
      dio.FormData formData = dio.FormData.fromMap({
        "profileimg": await dio.MultipartFile.fromFile(file.path, filename: fileName),
      });
      final response = await _apiClient.dio.post("updatePersonal", data: formData);
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update profile image: $e');
    }
  }

  // Wallet
  Future<WalletBalData> fetchWalletBalanceData() {
    return _walletService.getWalletBalance();
  }

  Future<CoinDepositData> getCoinDepositAddress(String coin) {
    return _walletService.getCoinDepositAddress(coin);
  }

  Future<WithdrawDetailsData> getWithdrawDetails(String coin) {
    return _walletService.getWithdrawDetails(coin);
  }

  Future<CheckWithdrawData> checkWithdrawRequest(String address, String amount, String coin) {
    return _walletService.checkWithdrawRequest(address: address, amount: amount, coin: coin);
  }

  Future<CommonResponse> confirmWithdrawRequest(String address, String amount, String coin) {
    return _walletService.confirmWithdrawRequest(address: address, amount: amount, coin: coin);
  }

  Future<CommonResponse> sendWithdrawVerification(String address, String amount, String coin, String otp) {
    return _walletService.sendWithdrawVerification(address: address, amount: amount, coin: coin, otp: otp);
  }
  
  Future<AdminData> getFiatDepositBankData(String currency) {
      return _walletService.getFiatDepositBankData(currency);
  }
  
  Future<dio.Response> depositFiatCurrency(String currency, String amount, String bankId, File proofFile) {
      return _walletService.depositFiatCurrency(currency: currency, amount: amount, bankId: bankId, proofFile: proofFile);
  }
  
  Future<DepositCoin> getDepositHistory(String coin, int limit, int offset) {
      return _walletService.getDepositHistory(coin, limit, offset);
  }
  
  Future<FiatDepositHistory> getFiatDepositHistory(String coin, int limit, int offset) {
      return _walletService.getFiatDepositHistory(coin, limit, offset);
  }
  
  Future<WithdrawHistory> getWithdrawHistory(String coin, int limit, int offset) {
      return _walletService.getWithdrawHistory(coin, limit, offset);
  }
  
  Future<BankList> getBankList() {
      return _walletService.getBankList();
  }
  
  Future<CommonResponse> addBankDetails(String bankName, String accountNumber, String accountName, String bankAddress) {
      return _walletService.addBankDetails(bankName: bankName, accountNumber: accountNumber, accountName: accountName, bankAddress: bankAddress);
  }

  Future<CommonResponse> doAddBank(String bankName, String accountNumber, String accountName, String bankAddress) =>
      addBankDetails(bankName, accountNumber, accountName, bankAddress);

  Future<CommonResponse> doUpdateBank(String bankId, String bankName, String accountNumber, String accountName, String bankAddress) =>
      _walletService.updateBankDetails(bankId: bankId.isEmpty ? null : bankId, bankName: bankName, accountNumber: accountNumber, accountName: accountName, bankAddress: bankAddress);

  // Trade
  Future<Live> getLiveMarketData() {
    return _tradeService.getLiveMarketData();
  }
  
  Future<Getnonliqorderbookmodel> getNonLiquidityOrderBook(String market, String userId) {
      return _tradeService.getNonLiquidityOrderBook(market, userId);
  }

  Future<OrderBookData> getOrderBook(String coinOne, String coinTwo) {
    return _tradeService.getOrderBook(coinOne, coinTwo);
  }
  
  Future<CommonResponse> placeLimitOrder(String pair, String price, String volume, bool isBuy) {
      return _tradeService.placeLimitOrder(pair: pair, price: price, volume: volume, isBuy: isBuy);
  }
  
  Future<CommonResponse> placeMarketOrder(String pair, String volume, bool isBuy) {
      return _tradeService.placeMarketOrder(pair: pair, volume: volume, isBuy: isBuy);
  }
  
  Future<TradeBuyHistory> getTradeHistory(String orderType, String pair, int limit, int offset, String type) {
      return _tradeService.getTradeHistory(orderType: orderType, pair: pair, limit: limit, offset: offset, type: type);
  }
  
  Future<OpenhistoryModel> getOpenOrders(String coin, int limit, int offset) {
      return _tradeService.getOpenOrders(coin, limit, offset);
  }
  
  Future<OrderhistoryModel> getOrderHistory(String coin, int limit, int offset) {
      return _tradeService.getOrderHistory(coin, limit, offset);
  }

  Future<IcoCurrencyModel> getIcoCurrencyList() {
      return _walletService.getIcoCurrencyList();
  }

  // Aliases for screen compatibility
  Future<CoinDepositData> fetchCoinDepositData(String coin) =>
      getCoinDepositAddress(coin);
  Future<Live> fetchLiveData() => getLiveMarketData();
  Future<WithdrawDetailsData> fetchWithdrawDetails(String coin) =>
      getWithdrawDetails(coin);
  Future<AdminData> fetchAdminBankData(String currency) =>
      getFiatDepositBankData(currency);
  Future<dio.Response> doCurrencyDeposit(String currency, String amount,
          String bankId, File proofFile) =>
      _walletService.depositFiatCurrency(currency: currency, amount: amount, bankId: bankId, proofFile: proofFile);
  Future<CheckWithdrawData> doCoincheckWithdraww(
          {required String address, required String amount, required String coin}) =>
      _walletService.checkWithdrawRequest(address: address, amount: amount, coin: coin);
  Future<CommonResponse> doCoinWithdraww(
          {required String address, required String amount, required String coin}) =>
      _walletService.confirmWithdrawRequest(address: address, amount: amount, coin: coin);
  Future<CommonResponse> doCoinWithdrawConfirm(
          {required String address, required String amount, required String coin, required String otp}) =>
      _walletService.sendWithdrawVerification(address: address, amount: amount, coin: coin, otp: otp);
  Future<Getnonliqorderbookmodel> prefetchOrderBookData(String market, String userId) =>
      getNonLiquidityOrderBook(market, userId);
  Future<Getnonliqorderbookmodel> fetchNonLiqOrderData(String market, String userId) =>
      getNonLiquidityOrderBook(market, userId);
  Future<CancelOrder> buyTradeCancel(String orderId) =>
      _tradeService.cancelOrder(orderId);

  // Fiat withdraw (uses same backend as crypto with fiat currency)
  Future<CheckWithdrawData> dofiatCoincheckWithdraww(String amount, String coin) =>
      _walletService.checkWithdrawRequest(address: '', amount: amount, coin: coin);
  Future<CommonResponse> dofiatCoinWithdraww(String amount, String coin) =>
      _walletService.confirmWithdrawRequest(address: '', amount: amount, coin: coin);
  Future<CommonResponse> dofiatCoinWithdrawConfirm(String amount, String coin, String otp) =>
      _walletService.sendWithdrawVerification(address: '', amount: amount, coin: coin, otp: otp);

  // Account Activity
  Future<Activitylog> getAccountAcctList({int offset = 0, int limit = 15}) async {
    try {
      final response = await _apiClient.dio.post('activitylog', data: {
        "offset": offset.toString(),
        "limit": limit.toString(),
      });
      return Activitylog.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch account activity: $e');
    }
  }

  // Anti-Phishing
  Future<CommonResponse> doAntiPhishingCode(String phishingCode) async {
    try {
      final response = await _apiClient.dio.post('confirmAntiCode', data: {
        "anti_phishing_code": phishingCode,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to set anti-phishing code: $e');
    }
  }

  Future<CommonResponse> updateAntiPhishingCode(String phishingCode) async {
    try {
      final response = await _apiClient.dio.post('updateAntiCode', data: {
        "anti_phishing_code": phishingCode,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update anti-phishing code: $e');
    }
  }

  Future<CommonResponse> enableEmail() async {
    try {
      final response = await _apiClient.dio.get('enableEmailTwoFactor');
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to enable email 2FA: $e');
    }
  }

  Future<GoogleTfa> enableGoogletfa() async {
    try {
      final response = await _apiClient.dio.post('enableGoogleTwoFactor');
      return GoogleTfa.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to enable Google 2FA: $e');
    }
  }

  Future<CommonResponse> disabkeVerification() async {
    try {
      final response = await _apiClient.dio.post('disableTwoFactor');
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to disable verification: $e');
    }
  }

  Future<CommonResponse> enableFace() async {
    try {
      final response = await _apiClient.dio.get('faceidStatus');
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to enable face ID: $e');
    }
  }

  Future<CommonResponse> disableFace() async {
    try {
      final response = await _apiClient.dio.get('faceidStatus');
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to disable face ID: $e');
    }
  }

  Future<UserSecurity> UserSecurityDetails() async {
    try {
      final response = await _apiClient.dio.post('userSecurity');
      return UserSecurity.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch user security: $e');
    }
  }

  Future<GetAntiData> getAntiData() async {
    try {
      final response = await _apiClient.dio.get('getAntiPishingCode');
      return GetAntiData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch anti-phishing data: $e');
    }
  }

  // Conversion
  Future<ConversionRate> conversionRate(String coinOne, String coinTwo, String amount) async {
    try {
      final response = await _apiClient.dio.post('getConversionRate', data: {
        "coinone": coinOne,
        "cointwo": coinTwo,
        "sold_value": amount,
      });
      return ConversionRate.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get conversion rate: $e');
    }
  }

  Future<Confirmmodel> saveconvert(String from, String toCurrency, String amount) async {
    try {
      final response = await _apiClient.dio.post('confirmConvert', data: {
        "coinone": from,
        "cointwo": toCurrency,
        "sold_value_data": amount,
      });
      return Confirmmodel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to confirm convert: $e');
    }
  }

  Future<Convertmodel> convert(String currency) async {
    try {
      final response = await _apiClient.dio.get('convert/$currency');
      return Convertmodel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get convert data: $e');
    }
  }

  Future<Tocurrencyy> Tocurrency(String coin) async {
    try {
      final response = await _apiClient.dio.get('getConvert_pairCurrency/$coin');
      return Tocurrencyy.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get to currency: $e');
    }
  }

  Future<ConvertHistoryModel> convertHistory({String? currency}) async {
    try {
      final url = currency != null ? 'convert-history/$currency' : 'convert-history';
      final response = await _apiClient.dio.get(url);
      return ConvertHistoryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch convert history: $e');
    }
  }

  // Aliases for history screen
  Future<TradeBuyHistory> fetchTradeHistory(String orderType, String pair, int limit, int offset, String type) =>
      getTradeHistory(orderType, pair, limit, offset, type);
  Future<FiatDepositHistory> fetchfiatDepositHistory(String coin, int limit, int offset) =>
      _walletService.getFiatDepositHistory(coin, limit, offset);
  Future<DepositCoin> fetchDepositHistory(String coin, int limit, int offset) =>
      _walletService.getDepositHistory(coin, limit, offset);
  Future<WithdrawHistory> fetchWithdrawHistory(String coin, int limit, int offset) =>
      _walletService.getWithdrawHistory(coin, limit, offset);
  Future<OpenhistoryModel> fetchOpenHistory(String coin, int limit, int offset) =>
      _tradeService.getOpenOrders(coin, limit, offset);
  Future<OrderhistoryModel> fetchOrderHistory(String coin, int limit, int offset) =>
      _tradeService.getOrderHistory(coin, limit, offset);

  Future<TradehistorydataModel> fetchsearchHistory(String historyType, String coin, String search) async {
    try {
      final response = await _apiClient.dio.post('searchtradeHistory', data: {
        "type": historyType,
        "currency": coin,
        "current_pair": search.isEmpty ? "All" : search,
        "start_date": DateTime.now().subtract(const Duration(days: 30)).toString().split(' ')[0],
        "end_date": DateTime.now().toString().split(' ')[0],
        "offset": "0",
        "limit": "15",
      });
      return TradehistorydataModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to search trade history: $e');
    }
  }

  Future<OrderhistoryModel> fetchordersearchHistory(String historyType, String coin, String search) async {
    try {
      final response = await _apiClient.dio.post('ordersHistory', data: {
        "currency": coin,
        "offset": "0",
        "limit": "15",
      });
      return OrderhistoryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to search order history: $e');
    }
  }

  Future<TradehistorydataModel> fetchTrdaeHistory(String coin, int limit, int offset) async {
    try {
      final response = await _apiClient.dio.post('showTradeOrders', data: {
        "pair": coin,
        "limit": limit.toString(),
        "offset": offset.toString(),
      });
      return TradehistorydataModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch trade history: $e');
    }
  }

  // Recovery Key
  Future<RecoveryKeyData> getRecoveryKey() async {
    try {
      final response = await _apiClient.dio.post('EnableRecoveryKey');
      return RecoveryKeyData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get recovery key: $e');
    }
  }

  Future<CommonResponse> recoveryupdate(String passphrase, [String? randomCode]) async {
    try {
      final data = <String, dynamic>{"passphrase": passphrase};
      if (randomCode != null && randomCode.isNotEmpty) {
        data["random_code"] = int.tryParse(randomCode) ?? randomCode;
      }
      final response = await _apiClient.dio.post('ConfirmRecoveryKey', data: data);
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to confirm recovery key: $e');
    }
  }

  // Support
  Future<CommonResponse> createTicket(String subject, String message) async {
    try {
      final response = await _apiClient.dio.post('addSupportTicket', data: {
        "subject": subject,
        "message": message,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create ticket: $e');
    }
  }

  Future<SupportListData> getSupportList() async {
    try {
      final response = await _apiClient.dio.post('viewTicket');
      return SupportListData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get support list: $e');
    }
  }

  Future<ChatListData> getChatlist(String ticketId) async {
    try {
      final response = await _apiClient.dio.post('chatList', data: {
        "ticket_id": ticketId,
      });
      return ChatListData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get chat list: $e');
    }
  }

  // Device
  Future<DeviceMan> getDeviceList() async {
    try {
      final response = await _apiClient.dio.post('devicelog');
      return DeviceMan.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get device list: $e');
    }
  }

  // KYC
  Future<KycDetailData> getKycDetails() async {
    try {
      final response = await _apiClient.dio.get('userKycDetails');
      return KycDetailData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get KYC details: $e');
    }
  }

  // Google 2FA
  Future<CommonResponse> verifyGoogleOTP(String otp, String secret) async {
    try {
      final response = await _apiClient.dio.post('verifyGoogleTwoFactor', data: {
        "otp": otp,
        "secret": secret,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to verify Google OTP: $e');
    }
  }

  // Email 2FA
  Future<CommonResponse> verifySecurityOTP(String otp) async {
    try {
      final response = await _apiClient.dio.post('verifyEmailotp', data: {
        "otp": otp,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to verify security OTP: $e');
    }
  }

  // ICO
  Future<IcoCurrencyModel> IcoCurrencyData() => getIcoCurrencyList();
  Future<IcoHIstoryModel> getIcoHistory() async {
    try {
      final response = await _apiClient.dio.post('IeoPurchase');
      return IcoHIstoryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get ICO history: $e');
    }
  }

  Future<IcoStagesModel> getIcoStageList() async {
    try {
      final response = await _apiClient.dio.get('icoStage');
      return IcoStagesModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get ICO stage list: $e');
    }
  }

  Future<IeoLaunchpad> getIeoLaunchpad() async {
    try {
      final response = await _apiClient.dio.post('getLaunchpad');
      return IeoLaunchpad.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get IEO launchpad: $e');
    }
  }

  Future<IeoLaunchpadTwo> getLaunchTwo(String id) async {
    try {
      final response = await _apiClient.dio.post('Launchpad', data: {"id": id});
      return IeoLaunchpadTwo.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get launch two: $e');
    }
  }

  Future<IeoHistory> getIEOTokenHistory(String id) async {
    try {
      final response = await _apiClient.dio.post('IeoPurchase', data: {"id": id});
      return IeoHistory.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get IEO token history: $e');
    }
  }

  Future<IcoOverviewModel> IcoOverviewDetails() async {
    try {
      final response = await _apiClient.dio.get('icoOverview');
      return IcoOverviewModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get ICO overview: $e');
    }
  }

  Future<IcochartModel> IcoChart() async {
    try {
      final response = await _apiClient.dio.get('icoChart');
      return IcochartModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get ICO chart: $e');
    }
  }

  Future<IcoPrice> IcoPriceDetails() async {
    try {
      final response = await _apiClient.dio.get('icoPrice');
      return IcoPrice.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get ICO price: $e');
    }
  }

  Future<IcoPrice> IcoPriceCalculate(String crypto) async {
    try {
      final response = await _apiClient.dio.post('icoCryptoUsd', data: {"crypto": crypto});
      return IcoPrice.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to calculate ICO price: $e');
    }
  }

  Future<IcoCheckModel> doIcotokencheck(String address, String amount, String coin) async {
    try {
      final response = await _apiClient.dio.post('icoTokenCheck', data: {
        "address": address,
        "amount": amount,
        "coin": coin,
      });
      return IcoCheckModel.fromJson(response.data);
    } catch (e) {
      throw Exception('ICO token check failed: $e');
    }
  }

  Future<CommonResponse> doIcoToken(String address, String amount, String coin) async {
    try {
      final response = await _apiClient.dio.post('icoToken', data: {
        "address": address,
        "amount": amount,
        "coin": coin,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('ICO token purchase failed: $e');
    }
  }

  Future<IcochartModel> TokenChart() => IcoChart();

  Future<CommonResponse> doIcoBuyToken(String coinName, String amount, String currency) async {
    try {
      final response = await _apiClient.dio.post('ieoBuyToken', data: {
        "coin": coinName,
        "amount": amount,
        "currency": currency,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('IEO buy token failed: $e');
    }
  }

  Future<CommonResponse> doCallToken(String coinName, String amount, String currency) async {
    try {
      final response = await _apiClient.dio.post('ieoCallToken', data: {
        "coin": coinName,
        "amount": amount,
        "currency": currency,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('IEO call token failed: $e');
    }
  }

  Future<CommonResponse> doIeoListing(String email, String name, String service, String project, String coin, String comments) async {
    try {
      final response = await _apiClient.dio.post('ieoListing', data: {
        "email": email,
        "name": name,
        "service": service,
        "project": project,
        "coin": coin,
        "comments": comments,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('IEO listing failed: $e');
    }
  }

  Future<CommonResponse> sendMessage(String ticketId, String message) async {
    try {
      final response = await _apiClient.dio.post('replyTicket', data: {
        "ticket_id": ticketId,
        "message": message,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Send message failed: $e');
    }
  }

  Future<dio.Response> doUpdateKone(
    String firstName,
    String lastName,
    String dob,
    String city,
    String idType,
    String idNumber,
    String address,
    String idProof,
    String proofExpDate,
    dynamic imageFront,
    dynamic imageBack,
  ) async {
    try {
      final formData = dio.FormData.fromMap({
        "first_name": firstName,
        "last_name": lastName,
        "dob": dob,
        "city": city,
        "id_type": idType,
        "id_number": idNumber,
        "address": address,
        "id_proof": idProof,
        "proof_exp_date": proofExpDate,
        if (imageFront != null) "id_proof_front": await dio.MultipartFile.fromFile((imageFront as dynamic).path),
        if (imageBack != null) "id_proof_back": await dio.MultipartFile.fromFile((imageBack as dynamic).path),
      });
      return await _apiClient.dio.post('updateKyc', data: formData);
    } catch (e) {
      throw Exception('KYC update failed: $e');
    }
  }
}

