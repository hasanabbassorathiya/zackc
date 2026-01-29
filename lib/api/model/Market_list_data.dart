// ignore_for_file: file_names

class LiveMarketPrice {
  String pairone;
  String pairtwo;
  dynamic price;
  dynamic volume;
  dynamic exchange;

  LiveMarketPrice({this.pairone = '', this.pairtwo = '', this.price, this.volume, this.exchange});

  LiveMarketPrice.fromJson(Map<String, dynamic> json)
      : pairone = json['pairone']?.toString() ?? '',
        pairtwo = json['pairtwo']?.toString() ?? '',
        price = json['price'],
        volume = json['volume'],
        exchange = json['exchange'];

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