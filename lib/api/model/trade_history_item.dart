// ignore_for_file: file_names

/// Display model for trade history in trade_before_login - bridges various API response formats
class TradeHistoryItem {
  final String? avgPrice;
  final String? volume;
  final String? value;
  final String? trade;
  final String? fees;
  final int? id;

  TradeHistoryItem({
    this.avgPrice,
    this.volume,
    this.value,
    this.trade,
    this.fees,
    this.id,
  });
}
