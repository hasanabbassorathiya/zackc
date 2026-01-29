
class MobileLiveData {
  String coinone;
  String cointwo;
  List<MobileBuy> buy;
  List<MobileSell> sell;
  String type;
  Dataget dataget;
  List<Market> market;
  MobileCommission commission;

  MobileLiveData(
      {this.coinone,
        this.cointwo,
        this.buy,
        this.sell,
        this.type,
        this.dataget,
        this.market,
        this.commission});

  MobileLiveData.fromJson(Map<String, dynamic> json) {
    coinone = json['coinone'];
    cointwo = json['cointwo'];
    if (json['buy'] != null) {
      buy = <MobileBuy>[];
      json['buy'].forEach((v) {
        buy.add(MobileBuy.fromJson(v));
      });
    }
    if (json['sell'] != null) {
      sell = <MobileSell>[];
      json['sell'].forEach((v) {
        sell.add(MobileSell.fromJson(v));
      });
    }
    type = json['type'];
    dataget =
    json['dataget'] != null ? Dataget.fromJson(json['dataget']) : null;
    if (json['market'] != null) {
      market = <Market>[];
      json['market'].forEach((v) {
        market.add(Market.fromJson(v));
      });
    }
    commission = json['commission'] != null
        ? MobileCommission.fromJson(json['commission'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['coinone'] = coinone;
    data['cointwo'] = cointwo;
    data['buy'] = buy.map((v) => v.toJson()).toList();
      data['sell'] = sell.map((v) => v.toJson()).toList();
      data['type'] = type;
    data['dataget'] = dataget.toJson();
      data['market'] = market.map((v) => v.toJson()).toList();
      data['commission'] = commission.toJson();
      return data;
  }
}

class MobileBuy {
  String rate;
  String quantity;
  String sum;
  String total;

  MobileBuy({this.rate, this.quantity, this.sum, this.total});

  MobileBuy.fromJson(Map<String, dynamic> json) {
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

class MobileSell {
  String rate;
  String quantity;
  String sum;
  String total;

  MobileSell({this.rate, this.quantity, this.sum, this.total});

  MobileSell.fromJson(Map<String, dynamic> json) {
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

class Dataget {
  int last;
  int low;
  int high;
  int volume;
  String exchange;

  Dataget({this.last, this.low, this.high, this.volume, this.exchange});

  Dataget.fromJson(Map<String, dynamic> json) {
    last = json['Last'];
    low = json['Low'];
    high = json['High'];
    volume = json['Volume'];
    exchange = json['Exchange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Last'] = last;
    data['Low'] = low;
    data['High'] = high;
    data['Volume'] = volume;
    data['Exchange'] = exchange;
    return data;
  }
}

class Market {
  String pairone;
  String pairtwo;
  int price;
  int volume;
  String exchange;

  Market({this.pairone, this.pairtwo, this.price, this.volume, this.exchange});

  Market.fromJson(Map<String, dynamic> json) {
    pairone = json['pairone'];
    pairtwo = json['pairtwo'];
    price = json['price'];
    volume = json['volume'];
    exchange = json['exchange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pairone'] = pairone;
    data['pairtwo'] = pairtwo;
    data['price'] = price;
    data['volume'] = volume;
    data['exchange'] = exchange;
    return data;
  }
}

class MobileCommission {
  int coinone;
  int cointwo;

  MobileCommission({this.coinone, this.cointwo});

  MobileCommission.fromJson(Map<String, dynamic> json) {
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