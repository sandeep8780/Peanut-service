import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/trade_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  AnimationController? _pulseController;

  @override
  void initState() {
    super.initState();

    final auth = context.read<AuthProvider>();
    context.read<TradeProvider>().loadTrades(auth.login!, auth.token!);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trade = context.watch<TradeProvider>();
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Trades"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => auth.logout(),
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: trade.loading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : trade.error != null
                ? Center(
                    child: Text(
                      trade.error!,
                      style: const TextStyle(color: Colors.white),
                    ),
                  )
                : Column(
                    children: [
                      const SizedBox(height: 16),

                      /// ✅ SAFE animated profit card
                      (_pulseController == null)
                          ? const SizedBox()
                          : ScaleTransition(
                              scale: Tween(begin: 1.0, end: 1.05).animate(
                                CurvedAnimation(
                                  parent: _pulseController!,
                                  curve: Curves.easeInOut,
                                ),
                              ),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(
                                    begin: 0, end: trade.totalProfit),
                                duration:
                                    const Duration(milliseconds: 900),
                                builder: (context, value, _) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: Card(
                                      elevation: 14,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(18),
                                      ),
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.all(20),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                          children: [
                                            const Text(
                                              "Total Profit",
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              value.toStringAsFixed(2),
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight:
                                                    FontWeight.bold,
                                                color: value >= 0
                                                    ? Colors.green
                                                    : Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                      const SizedBox(height: 12),

                      /// Trades list (unchanged logic)
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: trade.trades.length,
                          itemBuilder: (_, i) {
                            final t = trade.trades[i];
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: 1),
                              duration:
                                  Duration(milliseconds: 300 + i * 60),
                              builder:
                                  (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.translate(
                                    offset:
                                        Offset(0, 30 * (1 - value)),
                                    child: child,
                                  ),
                                );
                              },
                              child: Card(
                                elevation: 8,
                                margin:
                                    const EdgeInsets.only(bottom: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(14),
                                ),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        Colors.blue.shade100,
                                    child: Text(
                                      t.symbol[0].toUpperCase(),
                                    ),
                                  ),
                                  title: Text(t.symbol),
                                  trailing: Text(
                                    t.profit.toStringAsFixed(2),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: t.profit >= 0
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}
