import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:admin_panel/models/daybook_entry.dart';
// // DayBookEntry model
// class DayBookEntry {
//   final String userMobile;
//   final int parentNos;
//   final double capitalUsed;
//   final double totalGain;
//   final double maxGainToDistribute;
//   final String tradeDT;
//   final String status;
//   final double distributedAmt;
//   final double forfeitedAmt;
//   bool isSelected;

//   DayBookEntry({
//     required this.userMobile,
//     required this.parentNos,
//     required this.capitalUsed,
//     required this.totalGain,
//     required this.maxGainToDistribute,
//     required this.tradeDT,
//     required this.status,
//     required this.distributedAmt,
//     required this.forfeitedAmt,
//     this.isSelected = false,
//   });
// }

// StatusChip widget
class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color chipColor;
    switch (status.toLowerCase()) {
      case 'active':
        chipColor = const Color(0xFF28A745);
        break;
      case 'settled':
        chipColor = const Color(0xFF17A2B8);
        break;
      case 'pending':
        chipColor = const Color(0xFFFFC107);
        break;
      case 'disputed':
        chipColor = const Color(0xFFDC3545);
        break;
      default:
        chipColor = const Color(0xFF6C757D);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class DayBookScreen extends StatefulWidget {
  const DayBookScreen({super.key});

  @override
  State<DayBookScreen> createState() => _DayBookScreenState();
}

class _DayBookScreenState extends State<DayBookScreen>
    with SingleTickerProviderStateMixin {
  String selectedFilter = 'All Status';
  String searchQuery = '';
  bool selectAll = false;
  DateTime? selectedDate;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  List<DayBookEntry> dayBookEntries = [
    DayBookEntry(userMobile: '9876543210', parentNos: 3, capitalUsed: 50000, totalGain: 8500, maxGainToDistribute: 7000, tradeDT: '2024-08-10', status: 'Active', distributedAmt: 6500, forfeitedAmt: 500),
    DayBookEntry(userMobile: '9876543211', parentNos: 5, capitalUsed: 75000, totalGain: 12300, maxGainToDistribute: 10000, tradeDT: '2024-08-09', status: 'Settled', distributedAmt: 9800, forfeitedAmt: 200),
    DayBookEntry(userMobile: '9876543212', parentNos: 2, capitalUsed: 30000, totalGain: 4200, maxGainToDistribute: 3500, tradeDT: '2024-08-11', status: 'Active', distributedAmt: 3200, forfeitedAmt: 300),
    DayBookEntry(userMobile: '9876543213', parentNos: 4, capitalUsed: 60000, totalGain: 9800, maxGainToDistribute: 8200, tradeDT: '2024-08-08', status: 'Settled', distributedAmt: 7900, forfeitedAmt: 300),
    DayBookEntry(userMobile: '9876543214', parentNos: 1, capitalUsed: 25000, totalGain: 3500, maxGainToDistribute: 2800, tradeDT: '2024-08-12', status: 'Active', distributedAmt: 2500, forfeitedAmt: 300),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                _buildHeader('DayBook', size),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.all(_getResponsivePadding(size)),
                      child: Column(
                        children: [
                          _buildStatsCards([
                            {'number': '₹2.4L', 'label': 'Total Capital Used', 'icon': Icons.account_balance_wallet},
                            {'number': '₹45K', 'label': 'Total Gain', 'icon': Icons.trending_up},
                            {'number': '₹38K', 'label': 'Distributed Amount', 'icon': Icons.money},
                          ], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildActionButtons(['Start Settlement', 'Make A/C Entry'], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildSearchAndFilterWithDate(['All Status', 'Active', 'Settled'], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildDayBookTable(size),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _getResponsivePadding(Size size) {
    if (size.width <= 600) return 16.0; // Mobile
    if (size.width <= 1024) return 20.0; // Tablet
    return 24.0; // Desktop
  }

  double _getResponsiveSpacing(Size size) {
    if (size.width <= 600) return 16.0; // Mobile
    if (size.width <= 1024) return 20.0; // Tablet
    return 24.0; // Desktop
  }

  Widget _buildHeader(String title, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 16 : isTablet ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.1),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.book,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: _buildBackButton(isMobile),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Icon(
                      Icons.book,
                      color: Colors.white,
                      size: isTablet ? 28 : 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: isTablet ? 24 : 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    _buildBackButton(isMobile),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildBackButton(bool isMobile) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.pop(context),
      icon: const Icon(Icons.arrow_back, size: 20),
      label: Text(isMobile ? 'Back' : 'Back to Menu'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.2),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 20,
          vertical: isMobile ? 8 : 12,
        ),
      ),
    );
  }

  Widget _buildStatsCards(List<Map<String, dynamic>> stats, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    if (isMobile) {
      return Column(
        children: stats.map((stat) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          child: _buildStatCard(stat, size),
        )).toList(),
      );
    }

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: stats.map((stat) => SizedBox(
        width: isTablet 
          ? (size.width - 64) / 2 
          : (size.width - 88) / 3,
        child: _buildStatCard(stat, size),
      )).toList(),
    );
  }

  Widget _buildStatCard(Map<String, dynamic> stat, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 16 : isTablet ? 18 : 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: isMobile
              ? Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        stat['icon'],
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stat['number']!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stat['label']!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.8),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: isTablet ? 52 : 56,
                          height: isTablet ? 52 : 56,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            stat['icon'],
                            color: Colors.white,
                            size: isTablet ? 26 : 28,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 4,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.white, Colors.transparent],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      stat['number']!,
                      style: TextStyle(
                        fontSize: isTablet ? 28 : 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      stat['label']!,
                      style: TextStyle(
                        fontSize: isTablet ? 13 : 14,
                        color: Colors.white.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(List<String> buttons, Size size) {
    final isMobile = size.width <= 600;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 16 : 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: isMobile
              ? Column(
                  children: buttons.map((button) {
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: buttons.last == button ? 0 : 12),
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(_getButtonIcon(button), size: 20),
                        label: Text(button),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF28A745),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 4,
                        ),
                      ),
                    );
                  }).toList(),
                )
              : Row(
                  children: buttons.map<Widget>((button) {
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.only(right: buttons.last == button ? 0 : 12),
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(_getButtonIcon(button), size: 20),
                          label: Text(button),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF28A745),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 4,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ),
      ),
    );
  }

  IconData _getButtonIcon(String button) {
    if (button.contains('Settlement')) return Icons.account_balance;
    if (button.contains('A/C')) return Icons.assignment;
    return Icons.add;
  }

  Widget _buildSearchAndFilterWithDate(List<String> filterOptions, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 16 : 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: isMobile
              ? Column(
                  children: [
                    _buildSearchField(),
                    const SizedBox(height: 12),
                    _buildDatePicker(),
                    const SizedBox(height: 12),
                    _buildFilterDropdown(filterOptions),
                  ],
                )
              : isTablet
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Expanded(flex: 2, child: _buildSearchField()),
                            const SizedBox(width: 12),
                            Expanded(child: _buildDatePicker()),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildFilterDropdown(filterOptions),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(flex: 2, child: _buildSearchField()),
                        const SizedBox(width: 16),
                        Expanded(child: _buildDatePicker()),
                        const SizedBox(width: 16),
                        Expanded(child: _buildFilterDropdown(filterOptions)),
                      ],
                    ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      onChanged: (value) {
        setState(() {
          searchQuery = value;
        });
      },
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search by mobile...',
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.7)),
      ),
    );
  }

  Widget _buildDatePicker() {
    return TextField(
      readOnly: true,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: selectedDate?.toString().split(' ')[0] ?? 'Select Date',
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        suffixIcon: Icon(Icons.calendar_today, color: Colors.white.withOpacity(0.7)),
      ),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF764ba2),
                  onPrimary: Colors.white,
                  surface: Colors.white,
                  onSurface: Colors.black,
                ),
              ),
              child: child!,
            );
          },
        );
        if (date != null) {
          setState(() {
            selectedDate = date;
          });
        }
      },
    );
  }

  Widget _buildFilterDropdown(List<String> filterOptions) {
    return DropdownButtonFormField<String>(
      value: selectedFilter,
      onChanged: (value) {
        setState(() {
          selectedFilter = value!;
        });
      },
      style: const TextStyle(color: Colors.white),
      dropdownColor: const Color(0xFF764ba2),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      items: filterOptions
          .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status, style: const TextStyle(color: Colors.white)),
              ))
          .toList(),
    );
  }

  Widget _buildDayBookTable(Size size) {
    final isMobile = size.width <= 600;
    
    var filteredEntries = dayBookEntries.where((entry) {
      bool matchesSearch = entry.userMobile.contains(searchQuery);
      bool matchesFilter = selectedFilter == 'All Status' || entry.status == selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: size.height * 0.3,
            maxHeight: size.height * 0.6,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: isMobile
              ? _buildMobileDayBookList(filteredEntries)
              : _buildDesktopDayBookTable(filteredEntries),
        ),
      ),
    );
  }

  Widget _buildMobileDayBookList(List<DayBookEntry> filteredEntries) {
    return Column(
      children: [
        // Mobile header with select all
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.2)),
            ),
          ),
          child: Row(
            children: [
              Checkbox(
                value: selectAll,
                onChanged: (value) {
                  setState(() {
                    selectAll = value!;
                    for (var entry in filteredEntries) {
                      entry.isSelected = selectAll;
                    }
                  });
                },
                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                checkColor: const Color(0xFF764ba2),
              ),
              const SizedBox(width: 8),
              const Text('Select All', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        // Mobile list items
        Expanded(
          child: ListView.builder(
            itemCount: filteredEntries.length,
            itemBuilder: (context, index) {
              final entry = filteredEntries[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: entry.isSelected,
                          onChanged: (value) {
                            setState(() {
                              entry.isSelected = value!;
                            });
                          },
                          fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                          checkColor: const Color(0xFF764ba2),
                        ),
                        Expanded(
                          child: Text(
                            entry.userMobile,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        StatusChip(status: entry.status),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildMobileRowItem('Parent Nos', '${entry.parentNos}'),
                    _buildMobileRowItem('Capital Used', '₹${entry.capitalUsed.toStringAsFixed(0)}'),
                    _buildMobileRowItem('Total Gain', '₹${entry.totalGain.toStringAsFixed(0)}'),
                    _buildMobileRowItem('Max Gain to Distribute', '₹${entry.maxGainToDistribute.toStringAsFixed(0)}'),
                    _buildMobileRowItem('Trade DT', entry.tradeDT),
                    _buildMobileRowItem('Distributed Amt', '₹${entry.distributedAmt.toStringAsFixed(0)}'),
                    _buildMobileRowItem('Forfeited Amt', '₹${entry.forfeitedAmt.toStringAsFixed(0)}'),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMobileRowItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopDayBookTable(List<DayBookEntry> filteredEntries) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.1)),
          headingTextStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          dataTextStyle: TextStyle(
            color: Colors.white.withOpacity(0.9),
          ),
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
                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                checkColor: const Color(0xFF764ba2),
              ),
            ),
            const DataColumn(label: Text('User Mobile')),
            const DataColumn(label: Text('Parent Nos')),
            const DataColumn(label: Text('Capital Used')),
            const DataColumn(label: Text('Total Gain')),
            const DataColumn(label: Text('Max Gain to Distribute')),
            const DataColumn(label: Text('Trade DT')),
            const DataColumn(label: Text('Status')),
            const DataColumn(label: Text('Distributed Amt')),
            const DataColumn(label: Text('Forfeited Amt')),
          ],
          rows: filteredEntries.map((entry) {
            return DataRow(
              color: MaterialStateProperty.all(Colors.transparent),
              cells: [
                DataCell(
                  Checkbox(
                    value: entry.isSelected,
                    onChanged: (value) {
                      setState(() {
                        entry.isSelected = value!;
                      });
                    },
                    fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                    checkColor: const Color(0xFF764ba2),
                  ),
                ),
                DataCell(Text(entry.userMobile)),
                DataCell(Text('${entry.parentNos}')),
                DataCell(Text('₹${entry.capitalUsed.toStringAsFixed(0)}')),
                DataCell(Text('₹${entry.totalGain.toStringAsFixed(0)}')),
                DataCell(Text('₹${entry.maxGainToDistribute.toStringAsFixed(0)}')),
                DataCell(Text(entry.tradeDT)),
                DataCell(StatusChip(status: entry.status)),
                DataCell(Text('₹${entry.distributedAmt.toStringAsFixed(0)}')),
                DataCell(Text('₹${entry.forfeitedAmt.toStringAsFixed(0)}')),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}