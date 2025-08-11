import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/customer_tab.dart';
import '../models/tab_item.dart';
import '../services/database_service.dart';
import 'add_tab_item_screen.dart';

class TabDetailsScreen extends StatefulWidget {
  final CustomerTab tab;

  const TabDetailsScreen({super.key, required this.tab});

  @override
  State<TabDetailsScreen> createState() => _TabDetailsScreenState();
}

class _TabDetailsScreenState extends State<TabDetailsScreen> {
  List<TabItem> _tabItems = [];
  CustomerTab? _currentTab;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.tab;
    _loadTabItems();
  }

  Future<void> _loadTabItems() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final items = await DatabaseService.getTabItems(widget.tab.id!);
      // Refresh tab details to get updated total
      final tabs = await DatabaseService.getAllCustomerTabs();
      final updatedTab = tabs.firstWhere((t) => t.id == widget.tab.id);

      setState(() {
        _tabItems = items;
        _currentTab = updatedTab;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading tab items: $e')),
        );
      }
    }
  }

  Future<void> _deleteTabItem(TabItem item) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Item'),
        content: Text(
            'Are you sure you want to remove ${item.productName} from this tab?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && item.id != null) {
      try {
        await DatabaseService.deleteTabItem(item.id!, item.tabId);
        _loadTabItems();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Item removed from tab')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error removing item: $e')),
          );
        }
      }
    }
  }

  Future<void> _settleTab() async {
    if (_currentTab == null || _currentTab!.id == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settle Tab'),
        content: Text(
          'Are you sure you want to settle ${_currentTab!.customerName}\'s tab?\n'
          'Total amount: ₱${_currentTab!.totalAmount.toStringAsFixed(2)}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Settle Tab'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await DatabaseService.settleTab(_currentTab!.id!);
        if (mounted) {
          Navigator.of(context).pop(true);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tab settled successfully')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error settling tab: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentTab?.customerName ?? 'Customer Tab'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          if (_currentTab != null && !_currentTab!.isSettled)
            IconButton(
              onPressed: _settleTab,
              icon: const Icon(Icons.check_circle),
              tooltip: 'Settle Tab',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Tab Summary Card
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _currentTab!.isSettled
                        ? Colors.green[50]
                        : Colors.orange[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _currentTab!.isSettled
                          ? Colors.green[200]!
                          : Colors.orange[200]!,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: _currentTab!.isSettled
                                ? Colors.green[100]
                                : Colors.orange[100],
                            child: Text(
                              _currentTab!.customerName.isNotEmpty
                                  ? _currentTab!.customerName[0].toUpperCase()
                                  : '?',
                              style: TextStyle(
                                color: _currentTab!.isSettled
                                    ? Colors.green[800]
                                    : Colors.orange[800],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _currentTab!.customerName,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Created: ${DateFormat('MMM dd, yyyy').format(_currentTab!.createdDate)}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                if (_currentTab!.isSettled &&
                                    _currentTab!.settledDate != null)
                                  Text(
                                    'Settled: ${DateFormat('MMM dd, yyyy').format(_currentTab!.settledDate!)}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.green[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '₱${_currentTab!.totalAmount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: _currentTab!.isSettled
                                      ? Colors.green[700]
                                      : Colors.orange[700],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: _currentTab!.isSettled
                                      ? Colors.green[100]
                                      : Colors.orange[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _currentTab!.isSettled ? 'SETTLED' : 'OPEN',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: _currentTab!.isSettled
                                        ? Colors.green[800]
                                        : Colors.orange[800],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Tab Items List
                Expanded(
                  child: _tabItems.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.receipt_outlined,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No items in this tab',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (!_currentTab!.isSettled)
                                Text(
                                  'Add items using the + button',
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                  ),
                                ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _tabItems.length,
                          itemBuilder: (context, index) {
                            final item = _tabItems[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                title: Text(
                                  item.productName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500),
                                ),
                                subtitle: Text(
                                  'Added: ${DateFormat('MMM dd, yyyy').format(item.addedDate)}',
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '₱${item.price.toStringAsFixed(2)} × ${item.quantity}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                        Text(
                                          '₱${item.totalPrice.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (!_currentTab!.isSettled) ...[
                                      const SizedBox(width: 8),
                                      IconButton(
                                        onPressed: () => _deleteTabItem(item),
                                        icon: const Icon(Icons.delete_outline),
                                        color: Colors.red[400],
                                        iconSize: 20,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: _currentTab != null && !_currentTab!.isSettled
          ? FloatingActionButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AddTabItemScreen(tabId: _currentTab!.id!),
                  ),
                );
                if (result == true) {
                  _loadTabItems();
                }
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
