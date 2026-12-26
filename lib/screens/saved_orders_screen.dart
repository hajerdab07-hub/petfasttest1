import 'package:flutter/material.dart';
import '../services/orders_database.dart';

class SavedOrdersScreen extends StatefulWidget {
  const SavedOrdersScreen({super.key});

  @override
  State<SavedOrdersScreen> createState() => _SavedOrdersScreenState();
}
class _SavedOrdersScreenState extends State<SavedOrdersScreen> {
  var _orders = [];
  var _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  _loadOrders() async {
    final data = await OrdersDatabase.instance.fetchOrders();
    if (!mounted) return;
    setState(() {
      _orders = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E46),
        foregroundColor: Colors.white,
        title: const Text('Saved Orders'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _orders.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد طلبات محفوظة في قاعدة البيانات بعد',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _orders.length,
                  itemBuilder: (context, index) {
                    final order = _orders[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order #${order['id']} - ${order['customer_name']}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0A2E46),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text('Phone: ${order['phone']} | Address: ${order['address']}'),
                          const SizedBox(height: 4),
                          Text('Items: ${order['items_summary']}'),
                          const SizedBox(height: 4),
                          Text(
                            'Total: ${order['total']}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}