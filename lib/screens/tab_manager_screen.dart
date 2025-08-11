import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/customer_tab.dart';
import '../services/database_service.dart';
import 'tab_details_screen.dart';
import 'add_customer_tab_screen.dart';

class TabManagerScreen extends StatefulWidget {
  const TabManagerScreen({super.key});

  @override
  State<TabManagerScreen> createState() => _TabManagerScreenState();
}

class _TabManagerScreenState extends State<TabManagerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<CustomerTab> _openTabs = [];
  List<CustomerTab> _settledTabs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadTabs();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadTabs() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final openTabs = await DatabaseService.getOpenTabs();
      final settledTabs = await DatabaseService.getSettledTabs();

      setState(() {
        _openTabs = openTabs;
        _settledTabs = settledTabs;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading tabs: $e')),
        );
      }
    }
  }

  Future<void> _settleTab(CustomerTab tab) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settle Tab'),
        content: Text(
          'Are you sure you want to settle ${tab.customerName}\'s tab?\n'
          'Total amount: ₱${tab.totalAmount.toStringAsFixed(2)}',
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

    if (confirm == true && tab.id != null) {
      try {
        await DatabaseService.settleTab(tab.id!);
        _loadTabs();
        if (mounted) {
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

  Future<void> _deleteTab(CustomerTab tab) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Tab'),
          content: Text(
            'Are you sure you want to delete ${tab.customerName}\'s tab? This action cannot be undone.',
          ),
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
        );
      },
    );

    if (confirm == true && tab.id != null) {
      try {
        await DatabaseService.deleteCustomerTab(tab.id!);
        _loadTabs();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${tab.customerName}\'s tab has been deleted'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting tab: $e')),
          );
        }
      }
    }
  }

  Future<void> _restoreTab(CustomerTab tab) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Restore Tab'),
          content: Text(
            'Are you sure you want to restore ${tab.customerName}\'s tab to open status?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Restore'),
            ),
          ],
        );
      },
    );

    if (confirm == true && tab.id != null) {
      try {
        await DatabaseService.restoreTab(tab.id!);
        _loadTabs();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text('${tab.customerName}\'s tab has been restored to open'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error restoring tab: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tab Manager'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: 'Open Tabs',
              icon: Badge(
                label: Text('${_openTabs.length}'),
                child: const Icon(Icons.receipt_long),
              ),
            ),
            Tab(
              text: 'Settled Tabs',
              icon: Badge(
                label: Text('${_settledTabs.length}'),
                child: const Icon(Icons.check_circle_outline),
              ),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildOpenTabsView(),
                _buildSettledTabsView(),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddCustomerTabScreen(),
            ),
          );
          if (result == true) {
            _loadTabs();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildOpenTabsView() {
    if (_openTabs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No open tabs',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create a new tab using the + button',
              style: TextStyle(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadTabs,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _openTabs.length,
        itemBuilder: (context, index) {
          final tab = _openTabs[index];
          return _buildTabCard(tab, isOpen: true);
        },
      ),
    );
  }

  Widget _buildSettledTabsView() {
    if (_settledTabs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No settled tabs',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Settled tabs will appear here',
              style: TextStyle(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadTabs,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _settledTabs.length,
        itemBuilder: (context, index) {
          final tab = _settledTabs[index];
          return _buildTabCard(tab, isOpen: false);
        },
      ),
    );
  }

  Widget _buildTabCard(CustomerTab tab, {required bool isOpen}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TabDetailsScreen(tab: tab),
            ),
          );
          if (result == true) {
            _loadTabs();
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor:
                        isOpen ? Colors.orange[100] : Colors.green[100],
                    child: Text(
                      tab.customerName.isNotEmpty
                          ? tab.customerName[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        color: isOpen ? Colors.orange[800] : Colors.green[800],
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
                          tab.customerName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Created on ${DateFormat('MMM dd, yyyy').format(tab.createdDate)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '₱${tab.totalAmount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isOpen ? Colors.orange[700] : Colors.green[700],
                    ),
                  ),
                ],
              ),
              if (!isOpen && tab.settledDate != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Settled on ${DateFormat('MMM dd, yyyy').format(tab.settledDate!)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.green[800],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        TextButton.icon(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TabDetailsScreen(tab: tab),
                              ),
                            );
                            if (result == true) {
                              _loadTabs();
                            }
                          },
                          icon: const Icon(Icons.edit, size: 16),
                          label: const Text('Edit'),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: () => _deleteTab(tab),
                          icon: const Icon(Icons.delete, size: 16),
                          label: const Text('Delete'),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isOpen)
                    ElevatedButton.icon(
                      onPressed: () => _settleTab(tab),
                      icon: const Icon(Icons.check, size: 16),
                      label: const Text('Settle'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () => _restoreTab(tab),
                      icon: const Icon(Icons.restore, size: 16),
                      label: const Text('Restore'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
