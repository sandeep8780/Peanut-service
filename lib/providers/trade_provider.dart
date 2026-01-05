import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/trade.dart';

class TradeProvider extends ChangeNotifier {
  List<Trade> trades = [];
  double totalProfit = 0;
  bool loading = false;
  String? error;

  Future<void> loadTrades(int login, String token) async {
    try {
      loading = true;
      error = null;
      notifyListeners();

      final res = await http.post(
        Uri.parse(
            "https://peanut.ifxdb.com/api/ClientCabinetBasic/GetOpenTrades"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "login": login,
          "token": token,
        }),
      );

      final List data = jsonDecode(res.body);

      trades = data.map((e) => Trade.fromJson(e)).toList();
      totalProfit =
          trades.fold(0, (sum, t) => sum + t.profit);
    } catch (e) {
      error = "Failed to load trades";
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
