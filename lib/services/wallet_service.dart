import 'dart:io';
import 'package:dio/dio.dart';
import 'package:cryptoandcoapp/services/api_client.dart';
import 'package:cryptoandcoapp/api/model/WalletBalance.dart';
import 'package:cryptoandcoapp/api/model/coin_deposit_data.dart';
import 'package:cryptoandcoapp/api/model/Admin_Bank_data.dart';
import 'package:cryptoandcoapp/api/model/withdraw_detailsdata.dart';
import 'package:cryptoandcoapp/api/model/depositcoinhistory.dart';
import 'package:cryptoandcoapp/api/model/depositfiatModel.dart';
import 'package:cryptoandcoapp/api/model/Withdraw_History.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/checkWithdraw.dart';
import 'package:cryptoandcoapp/api/model/Bank_list.dart';
import 'package:cryptoandcoapp/api/model/IcoCurrencyModel.dart';

class WalletService {
  final ApiClient _apiClient = ApiClient();

  Future<WalletBalData> getWalletBalance() async {
    try {
      final response = await _apiClient.dio.get('userWallet');
      return WalletBalData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch wallet balance: $e');
    }
  }

  Future<IcoCurrencyModel> getIcoCurrencyList() async {
    try {
      final response = await _apiClient.dio.get('currencyList');
      return IcoCurrencyModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch currency list: $e');
    }
  }

  Future<CoinDepositData> getCoinDepositAddress(String coin) async {
    try {
      final response = await _apiClient.dio.post('Deposit', data: {
        "currency": coin,
      });
      return CoinDepositData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch deposit address: $e');
    }
  }

  Future<AdminData> getFiatDepositBankData(String currency) async {
    try {
      final response = await _apiClient.dio.post('fiatdeposit', data: {
        "currency": currency,
      });
      return AdminData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch bank data: $e');
    }
  }

  // Uses FormData for file upload
  Future<Response> depositFiatCurrency({
    required String currency,
    required String amount,
    required String bankId,
    required File proofFile,
  }) async {
    try {
      String fileName = proofFile.path.split('/').last;
      FormData formData = FormData.fromMap({
        "currency": currency,
        "deposit_amount": amount,
        "bankid": bankId,
        "proof": await MultipartFile.fromFile(proofFile.path, filename: fileName),
      });

      final response = await _apiClient.dio.post("checkBuyFiatBankCrypto", data: formData);
      return response;
    } catch (e) {
      throw Exception('Fiat deposit failed: $e');
    }
  }

  Future<WithdrawDetailsData> getWithdrawDetails(String coin) async {
    try {
      final response = await _apiClient.dio.post('withdrawCurrency', data: {
        "currency": coin,
      });
      return WithdrawDetailsData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch withdraw details: $e');
    }
  }

  Future<DepositCoin> getDepositHistory(String coin, int limit, int offset) async {
    try {
      final response = await _apiClient.dio.post('DepositHistory', data: {
        "currency": coin,
        "limit": limit.toString(),
        "offset": offset.toString()
      });
      return DepositCoin.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch deposit history: $e');
    }
  }

  Future<FiatDepositHistory> getFiatDepositHistory(String coin, int limit, int offset) async {
    try {
      final response = await _apiClient.dio.post('DepositHistory', data: {
        "currency": "USD", // Logic from original code seems to force USD for fiat?
        "limit": limit.toString(),
        "offset": offset.toString()
      });
      return FiatDepositHistory.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch fiat deposit history: $e');
    }
  }

  Future<WithdrawHistory> getWithdrawHistory(String coin, int limit, int offset) async {
    try {
      final response = await _apiClient.dio.post('withdrawCurrencyHistory', data: {
        "currency": coin,
        "limit": limit.toString(),
        "offset": offset.toString()
      });
      return WithdrawHistory.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch withdraw history: $e');
    }
  }

  Future<CheckWithdrawData> checkWithdrawRequest({
    required String address,
    required String amount,
    required String coin,
  }) async {
    try {
      final response = await _apiClient.dio.post("checkCurrencyRequest", data: {
        "address": address,
        "amount": amount,
        "coin": coin,
      });
      return CheckWithdrawData.fromJson(response.data);
    } catch (e) {
      throw Exception('Check withdraw failed: $e');
    }
  }

  Future<CommonResponse> confirmWithdrawRequest({
    required String address,
    required String amount,
    required String coin,
  }) async {
    try {
      final response = await _apiClient.dio.post("confirmCurrencyRequest", data: {
        "address": address,
        "amount": amount,
        "coin": coin,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Confirm withdraw failed: $e');
    }
  }

  Future<CommonResponse> sendWithdrawVerification({
    required String address,
    required String amount,
    required String coin,
    required String otp,
  }) async {
    try {
      final response = await _apiClient.dio.post("sendCurrencyRequest", data: {
        "address": address,
        "amount": amount,
        "confirm_pair": coin,
        "verification_code": otp,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Send withdraw verification failed: $e');
    }
  }

  Future<BankList> getBankList() async {
    try {
      final response = await _apiClient.dio.get('bankDetailsView');
      return BankList.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch bank list: $e');
    }
  }

  Future<CommonResponse> addBankDetails({
    required String bankName,
    required String accountNumber,
    required String accountName,
    required String bankAddress,
  }) async {
    try {
      final response = await _apiClient.dio.post("updateBankDetails", data: {
        "bank_name": bankName,
        "account_number": accountNumber,
        "account_name": accountName,
        "bank_address": bankAddress,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Add bank details failed: $e');
    }
  }

  Future<CommonResponse> updateBankDetails({
    String? bankId,
    required String bankName,
    required String accountNumber,
    required String accountName,
    required String bankAddress,
  }) async {
    try {
      final data = <String, dynamic>{
        "bank_name": bankName,
        "account_number": accountNumber,
        "account_name": accountName,
        "bank_address": bankAddress,
      };
      if (bankId != null && bankId.isNotEmpty) {
        data["id"] = bankId;
      }
      final response = await _apiClient.dio.post("updateBankDetails", data: data);
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Update bank details failed: $e');
    }
  }
}


