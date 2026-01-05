import 'package:flutter/material.dart';
import '../models/trade.dart';

class TradeCard extends StatelessWidget {
  final Trade trade;

  const TradeCard({
    super.key,
    required this.trade,
  });

  @override
  Widget build(BuildContext context) {
    final bool isProfit = trade.profit >= 0;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isProfit ? Colors.green : Colors.red,
          child: Icon(
            isProfit ? Icons.trending_up : Icons.trending_down,
            color: Colors.white,
          ),
        ),
        title: Text(
          trade.symbol,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: const Text("Open Trade"),
        trailing: Text(
          trade.profit.toStringAsFixed(2),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isProfit ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }
}
