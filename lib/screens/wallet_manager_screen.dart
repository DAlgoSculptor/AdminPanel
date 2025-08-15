import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/wallet_entry.dart';
import '../widgets/status_chip.dart';



class WalletManagerScreen extends StatefulWidget {
  const WalletManagerScreen({super.key});

  @override
  _WalletManagerScreenState createState() => _WalletManagerScreenState();
}

class _WalletManagerScreenState extends State<WalletManagerScreen> {
  String selectedFilter = 'All Transactions';
  String searchQuery = '';
  bool selectAll = false;

  List<WalletEntry> walletEntries = [
    WalletEntry(mobile: '9876543210', credit: 5000, deductionFromWallet: 0, narration: 'Profit distribution', transactionType: 'Credit', ifDeductionToDistribute: 'No', distributionStatus: 'Completed'),
    WalletEntry(mobile: '9876543211', credit: 0, deductionFromWallet: 3000, narration: 'Trade loss coverage', transactionType: 'Debit', ifDeductionToDistribute: 'Yes', distributionStatus: 'Pending'),
    WalletEntry(mobile: '9876543212', credit: 2500, deductionFromWallet: 0, narration: 'Bonus credit', transactionType: 'Credit', ifDeductionToDistribute: 'No', distributionStatus: 'Completed'),
    WalletEntry(mobile: '9876543213', credit: 1200, deductionFromWallet: 0, narration: 'Settlement bonus', transactionType: 'Credit', ifDeductionToDistribute: 'No', distributionStatus: 'Completed'),
    WalletEntry(mobile: '9876543214', credit: 0, deductionFromWallet: 1500, narration: 'Risk coverage', transactionType: 'Debit', ifDeductionToDistribute: 'Yes', distributionStatus: 'Pending'),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1024;

    double headingFont = isMobile ? 20 : isTablet ? 24 : 28;
    double baseFont = isMobile ? 14 : isTablet ? 16 : 18;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _glassContainer(
                  child: _buildHeader('Wallet Manager', headingFont),
                ),
                _glassContainer(
                  child: _buildStatsCards(
                    [
                      {'number': '₹2.1M', 'label': 'Total Wallet Balance'},
                      {'number': '₹180K', 'label': 'Pending Distribution'},
                      {'number': '324', 'label': 'Active Wallets'},
                    ],
                    screenWidth,
                    baseFont,
                  ),
                ),
                _glassContainer(
                  child: _buildActionButtons(
                    ['Process Distribution', 'Add Funds'],
                    baseFont,
                  ),
                ),
                _glassContainer(
                  child: _buildWalletSearchAndFilter(isMobile),
                ),
                Expanded(
                  child: _glassContainer(
                    child: _buildWalletTableResponsive(
                      walletEntries,
                      isMobile,
                      baseFont,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassContainer({required Widget child}) {
    return Container(
      margin: EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(String title, double headingFont) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: headingFont, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        ElevatedButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back),
          label: Text('Back'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black.withOpacity(0.6),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards(List<Map<String, String>> stats, double screenWidth, double baseFont) {
    int crossAxisCount = screenWidth < 600 ? 1 : (screenWidth < 1024 ? 2 : 3);
    return GridView.count(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: stats.map((stat) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(stat['number']!, style: TextStyle(fontSize: baseFont + 10, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 4),
              Text(stat['label']!, style: TextStyle(fontSize: baseFont, color: Colors.white70)),
            ],
          ),
        );
      }).toList(),
    );
  }

  /// FIXED VERSION - No overflow
  Widget _buildActionButtons(List<String> buttons, double baseFont) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isNarrow = constraints.maxWidth < 400;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.start,
          children: buttons.map((button) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: isNarrow ? double.infinity : 120,
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.withOpacity(0.6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(button, style: TextStyle(fontSize: baseFont)),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  /// FIXED VERSION - No overflow
  Widget _buildWalletSearchAndFilter(bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isNarrow = constraints.maxWidth < 500;
        if (isMobile || isNarrow) {
          return Column(
            children: [
              _searchField(),
              SizedBox(height: 12),
              _filterDropdown(),
            ],
          );
        }
        return Row(
          children: [
            Expanded(flex: 2, child: _searchField()),
            SizedBox(width: 12),
            Expanded(child: _filterDropdown()),
          ],
        );
      },
    );
  }

  Widget _searchField() {
    return TextField(
      onChanged: (value) {
        setState(() => searchQuery = value);
      },
      decoration: InputDecoration(
        hintText: 'Search by mobile...',
        hintStyle: TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      style: TextStyle(color: Colors.white),
    );
  }

  Widget _filterDropdown() {
    return DropdownButtonFormField<String>(
      dropdownColor: Colors.black87,
      value: selectedFilter,
      onChanged: (value) => setState(() => selectedFilter = value!),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      items: ['All Transactions', 'Credit', 'Debit']
          .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status, style: TextStyle(color: Colors.white)),
              ))
          .toList(),
    );
  }

  Widget _buildWalletTableResponsive(List<WalletEntry> entries, bool isMobile, double baseFont) {
    var filteredEntries = entries.where((entry) {
      bool matchesSearch = entry.mobile.contains(searchQuery);
      bool matchesFilter = selectedFilter == 'All Transactions' || entry.transactionType == selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    if (isMobile) {
      return ListView.builder(
        itemCount: filteredEntries.length,
        itemBuilder: (context, index) {
          final entry = filteredEntries[index];
          return Card(
            color: Colors.white.withOpacity(0.15),
            margin: EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              title: Text(entry.mobile, style: TextStyle(color: Colors.white, fontSize: baseFont)),
              subtitle: Text(
                '${entry.transactionType} • ${entry.narration}',
                style: TextStyle(color: Colors.white70, fontSize: baseFont - 2),
                overflow: TextOverflow.ellipsis,
              ),
              trailing: StatusChip(status: entry.distributionStatus),
            ),
          );
        },
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.2)),
        columns: [
          DataColumn(
            label: Checkbox(
              value: selectAll,
              onChanged: (value) {
                setState(() {
                  selectAll = value!;
                  for (var entry in filteredEntries) {
                    entry.isSelected = selectAll;
                  }
                });
              },
            ),
          ),
          DataColumn(label: _tableHeader('Mobile')),
          DataColumn(label: _tableHeader('Credit')),
          DataColumn(label: _tableHeader('Deduction from Wallet')),
          DataColumn(label: _tableHeader('Narration')),
          DataColumn(label: _tableHeader('Transaction Type')),
          DataColumn(label: _tableHeader('If Deduction to Distribute')),
          DataColumn(label: _tableHeader('Distribution Status')),
        ],
        rows: filteredEntries.map((entry) {
          return DataRow(cells: [
            DataCell(
              Checkbox(
                value: entry.isSelected,
                onChanged: (value) => setState(() => entry.isSelected = value!),
              ),
            ),
            DataCell(Text(entry.mobile, style: TextStyle(color: Colors.white))),
            DataCell(Text(entry.credit > 0 ? '₹${entry.credit.toStringAsFixed(0)}' : '-', style: TextStyle(color: Colors.white))),
            DataCell(Text(entry.deductionFromWallet > 0 ? '₹${entry.deductionFromWallet.toStringAsFixed(0)}' : '-', style: TextStyle(color: Colors.white))),
            DataCell(Text(entry.narration, style: TextStyle(color: Colors.white))),
            DataCell(Text(entry.transactionType, style: TextStyle(color: Colors.white))),
            DataCell(Text(entry.ifDeductionToDistribute, style: TextStyle(color: Colors.white))),
            DataCell(StatusChip(status: entry.distributionStatus)),
          ]);
        }).toList(),
      ),
    );
  }

  Widget _tableHeader(String text) {
    return Text(text, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white));
  }
}
