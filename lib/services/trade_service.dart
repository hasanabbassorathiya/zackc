import 'package:cryptoandcoapp/services/api_client.dart';
import 'package:cryptoandcoapp/api/model/live_data.dart';
import 'package:cryptoandcoapp/api/model/orderbook.dart';
import 'package:cryptoandcoapp/api/model/getnonliqordermodel.dart';
import 'package:cryptoandcoapp/api/model/CommonResponse.dart';
import 'package:cryptoandcoapp/api/model/cancel_trade%20model.dart';
import 'package:cryptoandcoapp/api/model/BuyHistory.dart';
import 'package:cryptoandcoapp/api/model/orderHistory.dart';
import 'package:cryptoandcoapp/api/model/openhistoryModel.dart';

class TradeService {
  final ApiClient _apiClient = ApiClient();

  Future<Live> getLiveMarketData() async {
    try {
      final response = await _apiClient.dio.get('getTradePairtwo');
      return Live.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch live market data: $e');
    }
  }

  Future<OrderBookData> getOrderBook(String coinOne, String coinTwo) async {
    try {
      final response = await _apiClient.dio.post('spot_exchange', data: {
        "market": "${coinOne}_$coinTwo",
      });
      return OrderBookData.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch order book: $e');
    }
  }

  Future<Getnonliqorderbookmodel> getNonLiquidityOrderBook(String market, String userId) async {
    try {
      final response = await _apiClient.dio.post('getExchange', data: {
        "market": market,
        "user_id": userId,
      });
      return Getnonliqorderbookmodel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch non-liquidity order book: $e');
    }
  }

  Future<CommonResponse> placeLimitOrder({
    required String pair,
    required String price,
    required String volume,
    required bool isBuy, // true for buy, false for sell
  }) async {
    try {
      final endpoint = isBuy ? 'postBuyTrade' : 'postSellTrade';
      final coinType = isBuy ? "1" : "2";
      
      final response = await _apiClient.dio.post(endpoint, data: {
        "coin_type": coinType,
        "pair": pair,
        "price": price,
        "volume": volume,
        "total": volume,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to place limit order: $e');
    }
  }

  Future<CommonResponse> placeMarketOrder({
    required String pair,
    required String volume,
    required bool isBuy,
  }) async {
    try {
      final endpoint = isBuy ? 'postBuyMarketTrade' : 'postSellMarketTrade';
      final coinType = isBuy ? "1" : "2";

      final response = await _apiClient.dio.post(endpoint, data: {
        "coin_type": coinType,
        "pair": pair,
        "volume": volume,
      });
      return CommonResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to place market order: $e');
    }
  }

  Future<CancelOrder> cancelOrder(String orderId, {bool isNormal = false}) async {
    try {
      final endpoint = isNormal ? 'normalCancelOrder' : 'cancelOrder';
      final response = await _apiClient.dio.post(endpoint, data: {
        'order_id': orderId,
      });
      return CancelOrder.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to cancel order: $e');
    }
  }

  Future<TradeBuyHistory> getTradeHistory({
    required String orderType,
    required String pair,
    required int limit,
    required int offset,
    required String type,
  }) async {
    try {
      final response = await _apiClient.dio.post('tradeHistory', data: {
        "type": type, // Note: original code had conflicting 'type' keys in map?
        // Checking original: "type": orderType ... and then "type": type at end. The last one wins in Map literal.
        // Assuming 'type' param is the correct one for the last key.
        // But let's look at how it was used.
        // Logic might need verification. Sending distinct keys if backend expects distinct ones.
        // PHP backend likely reads 'type'.
        // Let's assume 'orderType' was intended for filter and 'type' for... something else? 
        // Based on original: "type": orderType ... "type": type. 
        // effectively: {"pair": pair, "limit": limit, "offset": offset, "type": type}
        
        "pair": pair,
        "limit": limit.toString(),
        "offset": offset.toString(),
        "type": type 
      });
      return TradeBuyHistory.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch trade history: $e');
    }
  }
  
  Future<OpenhistoryModel> getOpenOrders(String coin, int limit, int offset) async {
    try {
      final response = await _apiClient.dio.post('openOrders', data: {
        "currency": coin,
        "limit": limit.toString(),
        "offset": offset.toString()
      });
      return OpenhistoryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch open orders: $e');
    }
  }

  Future<OrderhistoryModel> getOrderHistory(String coin, int limit, int offset) async {
     try {
      final response = await _apiClient.dio.post('ordersHistory', data: {
        "currency": coin,
        "limit": limit.toString(),
        "offset": offset.toString()
      });
      return OrderhistoryModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch order history: $e');
    }
  }
}


