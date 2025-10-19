import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:stall_inventory/features/stats/presentation/controllers/stats_controller.dart';

class StatsScreen extends StatefulWidget {
  final StatsController controller;
  final String itemName;

  const StatsScreen({
    super.key,
    required this.controller,
    required this.itemName,
  });

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  bool _loading = true;

  // Top metrics
  int totalProducts = 0;
  int lowStockCount = 0;
  int refillsThisMonth = 0;
  int quantityRefilled = 0;

  // Chart data
  List<Map<String, dynamic>> stockLevels = [];
  List<Map<String, dynamic>> mostRefilled = [];
  List<Map<String, dynamic>> refillFrequency = [];

  // Detailed list
  List<Map<String, dynamic>> detailedProducts = [];
  List<Map<String, dynamic>> lowStockProducts = [];

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final c = widget.controller;

    final total = await c.getTotalProducts();
    final lowStock = await c.getLowStockCount();
    final refillsMonth = await c.getRefillsThisMonth();
    final quantity = await c.getQuantityRefilled();

    final stock = await c.getStockLevels();
    final most = await c.getMostRefilledProducts();
    final freq = await c.getRefillFrequency();
    final detailed = await c.getDetailedProductList();
    final lowStockList = await c.getLowStockProducts();

    setState(() {
      totalProducts = total;
      lowStockCount = lowStock;
      refillsThisMonth = refillsMonth;
      quantityRefilled = quantity;
      stockLevels = stock;
      mostRefilled = most;
      refillFrequency = freq;
      detailedProducts = detailed;
      lowStockProducts = lowStockList;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stats Dashboard")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadStats,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "Top Metrics",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildTopMetrics(),
                    const SizedBox(height: 10),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "Low Stock Products",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildLowStockList(),
                    const SizedBox(height: 10),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "Primary Charts",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildPrimaryCharts(),
                    const SizedBox(height: 10),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "Detailed List",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildDetailedList(),
                  ],
                ),
              ),
            ),
    );
  }

  // -----------------------
  // 🔹 Top Row Metrics
  // -----------------------
  Widget _buildTopMetrics() {
    final metrics = [
      _metricCard("Total Products", totalProducts.toString(), Icons.inventory),
      _metricCard("Low Stock", lowStockCount.toString(), Icons.warning_amber),
      _metricCard(
        "Refills This Month",
        refillsThisMonth.toString(),
        Icons.refresh,
      ),
      _metricCard(
        "Quantity Refilled",
        quantityRefilled.toString(),
        Icons.inventory_2,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
        children: metrics,
      ),
    );
  }

  Widget _metricCard(String title, String value, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.blueAccent, size: 32),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------
  // 🔹 Middle Row Charts
  // -----------------------
  Widget _buildPrimaryCharts() {
    return Column(
      children: [
        _chartCard("Stock Levels", _stockBarChart()),
        const SizedBox(height: 16),
        _chartCard("Most Refilled Products", _mostRefilledBarChart()),
        const SizedBox(height: 16),
        _chartCard("Refill Frequency", _refillLineChart()),
      ],
    );
  }

  Widget _chartCard(String title, Widget chart) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(height: 200, child: chart),
          ],
        ),
      ),
    );
  }

  Widget _stockBarChart() {
    final bars = stockLevels.take(10).toList();
    if (bars.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: const Center(child: Text("No stock data")),
      );
    }

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceBetween,
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 28),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, _) {
                final idx = v.toInt();
                if (idx >= bars.length) return const SizedBox();
                return Transform.rotate(
                  angle: -0.6,
                  child: Text(
                    bars[idx]['name'],
                    style: const TextStyle(fontSize: 10),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        barGroups: List.generate(bars.length, (i) {
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: (bars[i]['stock'] ?? 0).toDouble(),
                color: Colors.blueAccent,
                width: 14,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _mostRefilledBarChart() {
    final bars = mostRefilled.take(10).toList();
    if (bars.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: const Center(child: Text("No refill data")),
      );
    }

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceBetween,
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 28),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, _) {
                final idx = v.toInt();
                if (idx >= bars.length) return const SizedBox();
                return Transform.rotate(
                  angle: -0.6,
                  child: Text(
                    bars[idx]['name'],
                    style: const TextStyle(fontSize: 10),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),

        barGroups: List.generate(bars.length, (i) {
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: (bars[i]['totalRefilled'] ?? 0).toDouble(),
                color: Colors.green,
                width: 14,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _refillLineChart() {
    if (refillFrequency.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: const Center(child: Text("No refill history")),
      );
    }

    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, meta) => Text(
                value.toInt().toString(),
                style: const TextStyle(fontSize: 10),
              ),
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: (refillFrequency.length / 6).clamp(1, 10).toDouble(),
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= refillFrequency.length) {
                  return const SizedBox();
                }
                final date = refillFrequency[idx]['day'] ?? '';
                final short = date.length > 5
                    ? date.substring(date.length - 5)
                    : date;
                return Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(short, style: const TextStyle(fontSize: 10)),
                );
              },
            ),
          ),
        ),

        gridData: const FlGridData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: refillFrequency.asMap().entries.map((e) {
              final i = e.key;
              final val = e.value;
              return FlSpot(i.toDouble(), (val['refillCount'] ?? 0).toDouble());
            }).toList(),
            isCurved: true,
            color: Colors.orange,
            barWidth: 3,
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }

  // -----------------------
  // 🔹 Bottom Section
  // -----------------------
  Widget _buildDetailedList() {
    if (detailedProducts.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: const Center(child: Text("No products available")),
      );
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Detailed Product List",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...detailedProducts
                .take(15)
                .map(
                  (p) => ListTile(
                    leading: const Icon(Icons.inventory_2),
                    title: Text(p['name']),
                    subtitle: Text("Tags: ${p['tags'] ?? '—'}"),
                    trailing: Text("Stock: ${p['stock']}"),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildLowStockList() {
    if (lowStockProducts.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: const Center(child: Text("No low-stock products ✅")),
      );
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Low Stock Products",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...lowStockProducts.map(
              (p) => ListTile(
                leading: const Icon(Icons.warning, color: Colors.orange),
                title: Text(p['name']),
                subtitle: Text("Tags: ${p['tags'] ?? '—'}"),
                trailing: Text(
                  "Stock: ${p['stock']}",
                  style: TextStyle(
                    color: (p['stock'] ?? 0) == 0 ? Colors.red : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
