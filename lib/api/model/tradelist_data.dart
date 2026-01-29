class LiveTradeList {
  bool success;
  bool error;
  String message;
  LiveTradeListResult result;

  LiveTradeList({this.success, this.error, this.message, this.result});

  LiveTradeList.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    message = json['message'];
    result =
    json['result'] != null ? LiveTradeListResult.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['error'] = error;
    data['message'] = message;
    data['result'] = result.toJson();
      return data;
  }
}

class LiveTradeListResult {
  String coinone;
  String cointwo;
  String image;
  List<TradeBuy> buy;
  List<TradeSell> sell;
  List<Complete> complete;
  String type;
  List<Market> market;
  dynamic minBuyPrice;
  dynamic minBuyAmount;
  dynamic minSellPrice;
  dynamic minSellAmount;
  Commission commission;

  LiveTradeListResult(
      {this.coinone,
        this.cointwo,
        this.image,
        this.buy,
        this.sell,
        this.complete,
        this.type,
        this.market,
        this.minBuyPrice,
        this.minBuyAmount,
        this.minSellPrice,
        this.minSellAmount,
        this.commission});

  LiveTradeListResult.fromJson(Map<String, dynamic> json) {
    coinone = json['coinone'];
    cointwo = json['cointwo'];
    image = json['image'];
    if (json['buy'] != null) {
      buy = <TradeBuy>[];
      json['buy'].forEach((v) {
        buy.add(TradeBuy.fromJson(v));
      });
    }
    if (json['sell'] != null) {
      sell = <TradeSell>[];
      json['sell'].forEach((v) {
        sell.add(TradeSell.fromJson(v));
      });
    }
    if (json['complete'] != null) {
      complete = <Complete>[];
      json['complete'].forEach((v) {
        complete.add(Complete.fromJson(v));
      });
    }
    type = json['type'];
    if (json['market'] != null) {
      market = <Market>[];
      json['market'].forEach((v) {
        market.add(Market.fromJson(v));
      });
    }
    minBuyPrice = json['min_buy_price'];
    minBuyAmount = json['min_buy_amount'];
    minSellPrice = json['min_sell_price'];
    minSellAmount = json['min_sell_amount'];
    commission = json['commission'] != null
        ? Commission.fromJson(json['commission'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['coinone'] = coinone;
    data['cointwo'] = cointwo;
    data['image'] = image;
    data['buy'] = buy.map((v) => v.toJson()).toList();
      data['sell'] = sell.map((v) => v.toJson()).toList();
      data['complete'] = complete.map((v) => v.toJson()).toList();
      data['type'] = type;
    data['market'] = market.map((v) => v.toJson()).toList();
      data['min_buy_price'] = minBuyPrice;
    data['min_buy_amount'] = minBuyAmount;
    data['min_sell_price'] = minSellPrice;
    data['min_sell_amount'] = minSellAmount;
    data['commission'] = commission.toJson();
      return data;
  }
}

class TradeBuy {
  String rate;
  String quantity;
  String sum;
  String total;

  TradeBuy({this.rate, this.quantity, this.sum, this.total});

  TradeBuy.fromJson(Map<String, dynamic> json) {
    rate = json['Rate'];
    quantity = json['Quantity'];
    sum = json['Sum'];
    total = json['Total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Rate'] = rate;
    data['Quantity'] = quantity;
    data['Sum'] = sum;
    data['Total'] = total;
    return data;
  }
}

class TradeSell {
  String rate;
  String quantity;
  String sum;
  String total;

  TradeSell({this.rate, this.quantity, this.sum, this.total});

  TradeSell.fromJson(Map<String, dynamic> json) {
    rate = json['Rate'];
    quantity = json['Quantity'];
    sum = json['Sum'];
    total = json['Total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Rate'] = rate;
    data['Quantity'] = quantity;
    data['Sum'] = sum;
    data['Total'] = total;
    return data;
  }
}

class Complete {
  String rate;
  String quantity;
  String total;
  String date;
  String type;

  Complete({this.rate, this.quantity, this.total, this.date, this.type});

  Complete.fromJson(Map<String, dynamic> json) {
    rate = json['Rate'];
    quantity = json['Quantity'];
    total = json['Total'];
    date = json['Date'];
    type = json['Type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Rate'] = rate;
    data['Quantity'] = quantity;
    data['Total'] = total;
    data['Date'] = date;
    data['Type'] = type;
    return data;
  }
}

class Market {
  String pairone;
  String pairtwo;
  String image;

  Market({this.pairone, this.pairtwo, this.image});

  Market.fromJson(Map<String, dynamic> json) {
    pairone = json['pairone'];
    pairtwo = json['pairtwo'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pairone'] = pairone;
    data['pairtwo'] = pairtwo;
    data['image'] = image;
    return data;
  }
}

class Commission {
  int coinone;
  int cointwo;

  Commission({this.coinone, this.cointwo});

  Commission.fromJson(Map<String, dynamic> json) {
    coinone = json['coinone'];
    cointwo = json['cointwo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['coinone'] = coinone;
    data['cointwo'] = cointwo;
    return data;
  }
}

