class Trade {
  final String symbol;
  final double profit;

  Trade({required this.symbol, required this.profit});

  factory Trade.fromJson(Map<String, dynamic> json) {
    return Trade(
      symbol: json['symbol'],
      profit: double.parse(json['profit'].toString()),
    );
  }
}
