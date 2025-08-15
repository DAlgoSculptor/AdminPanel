import 'package:flutter/material.dart';
import 'dart:ui';

// TradeJournalEntry model
class TradeJournalEntry {
  final String userMobile;
  final String receivedByMobile;
  final String paidByMobile;
  final double amount;
  final String transactionDT;
  final String? settledDT;
  final String status;
  bool isSelected;

  TradeJournalEntry({
    required this.userMobile,
    required this.receivedByMobile,
    required this.paidByMobile,
    required this.amount,
    required this.transactionDT,
    this.settledDT,
    required this.status,
    this.isSelected = false,
  });
}

// StatusChip widget
class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color chipColor;
    IconData statusIcon;
    
    switch (status.toLowerCase()) {
      case 'settled':
        chipColor = const Color(0xFF28A745);
        statusIcon = Icons.check_circle;
        break;
      case 'pending':
        chipColor = const Color(0xFFFFC107);
        statusIcon = Icons.access_time;
        break;
      case 'processing':
        chipColor = const Color(0xFF17A2B8);
        statusIcon = Icons.sync;
        break;
      case 'failed':
        chipColor = const Color(0xFFDC3545);
        statusIcon = Icons.error;
        break;
      default:
        chipColor = const Color(0xFF6C757D);
        statusIcon = Icons.help;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: chipColor.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusIcon,
            color: Colors.white,
            size: 14,
          ),
          const SizedBox(width: 4),
          Text(
            status,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class TradeJournalScreen extends StatefulWidget {
  const TradeJournalScreen({super.key});

  @override
  State<TradeJournalScreen> createState() => _TradeJournalScreenState();
}

class _TradeJournalScreenState extends State<TradeJournalScreen>
    with SingleTickerProviderStateMixin {
  String selectedFilter = 'All Status';
  String searchQuery = '';
  bool selectAll = false;
  DateTime? selectedDate;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<TradeJournalEntry> tradeJournalEntries = [
    TradeJournalEntry(userMobile: '9876543210', receivedByMobile: '9876543211', paidByMobile: '9876543212', amount: 15000, transactionDT: '2024-08-10 14:30', settledDT: '2024-08-10 16:45', status: 'Settled'),
    TradeJournalEntry(userMobile: '9876543213', receivedByMobile: '9876543214', paidByMobile: '9876543215', amount: 22500, transactionDT: '2024-08-11 10:15', settledDT: null, status: 'Pending'),
    TradeJournalEntry(userMobile: '9876543216', receivedByMobile: '9876543217', paidByMobile: '9876543218', amount: 8750, transactionDT: '2024-08-09 16:22', settledDT: '2024-08-09 18:30', status: 'Settled'),
    TradeJournalEntry(userMobile: '9876543219', receivedByMobile: '9876543220', paidByMobile: '9876543221', amount: 12000, transactionDT: '2024-08-08 12:45', settledDT: null, status: 'Pending'),
    TradeJournalEntry(userMobile: '9876543222', receivedByMobile: '9876543223', paidByMobile: '9876543224', amount: 18500, transactionDT: '2024-08-07 09:30', settledDT: '2024-08-07 11:15', status: 'Settled'),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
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
              Color(0xFF4A90E2),
              Color(0xFF7B68EE),
              Color(0xFF50C878),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                children: [
                  _buildHeader('Community Trade Journal', size),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.all(_getResponsivePadding(size)),
                        child: Column(
                          children: [
                            _buildStatsCards([
                              {'number': '156', 'label': 'Total Transactions', 'icon': Icons.swap_horiz},
                              {'number': '₹1.2M', 'label': 'Total Amount', 'icon': Icons.account_balance_wallet},
                              {'number': '89%', 'label': 'Settlement Rate', 'icon': Icons.trending_up},
                            ], size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildActionButtons(['Credit to Wallets', 'Export Report'], size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildSearchAndFilterWithDate(['All Status', 'Settled', 'Pending', 'Processing', 'Failed'], size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildTradeJournalTable(size),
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
      ),
    );
  }

  double _getResponsivePadding(Size size) {
    if (size.width <= 600) return 16.0;
    if (size.width <= 1024) return 20.0;
    return 24.0;
  }

  double _getResponsiveSpacing(Size size) {
    if (size.width <= 600) return 16.0;
    if (size.width <= 1024) return 20.0;
    return 24.0;
  }

  Widget _buildHeader(String title, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(32),
        bottomRight: Radius.circular(32),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 20 : isTablet ? 24 : 28),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.3),
                Colors.white.withOpacity(0.15),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.25),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.book_outlined,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: _buildBackButton(isMobile),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isTablet ? 10 : 12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.book_outlined,
                        color: Colors.white,
                        size: isTablet ? 28 : 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: isTablet ? 26 : 30,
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
      icon: const Icon(Icons.arrow_back_ios, size: 18),
      label: Text(isMobile ? 'Back' : 'Back to Menu'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.25),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.white.withOpacity(0.4)),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 24,
          vertical: isMobile ? 12 : 16,
        ),
      ),
    );
  }

  Widget _buildStatsCards(List<Map<String, dynamic>> stats, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    if (isMobile) {
      return Column(
        children: stats.asMap().entries.map((entry) {
          final index = entry.key;
          final stat = entry.value;
          return AnimatedContainer(
            duration: Duration(milliseconds: 600 + (index * 200)),
            curve: Curves.easeOutBack,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            child: _buildStatCard(stat, size, index),
          );
        }).toList(),
      );
    }

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: stats.asMap().entries.map((entry) {
        final index = entry.key;
        final stat = entry.value;
        return AnimatedContainer(
          duration: Duration(milliseconds: 600 + (index * 200)),
          curve: Curves.easeOutBack,
          width: isTablet 
            ? (size.width - 68) / 2 
            : (size.width - 96) / 3,
          child: _buildStatCard(stat, size, index),
        );
      }).toList(),
    );
  }

  Widget _buildStatCard(Map<String, dynamic> stat, Size size, int index) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    List<List<Color>> gradientColors = [
      [Color(0xFF667eea), Color(0xFF764ba2)],
      [Color(0xFFf093fb), Color(0xFFf5576c)],
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 20 : isTablet ? 22 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.3),
                Colors.white.withOpacity(0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradientColors[index % gradientColors.length],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: gradientColors[index % gradientColors.length][0].withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        stat['icon'],
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stat['number']!,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            stat['label']!,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.85),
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
                          width: isTablet ? 60 : 64,
                          height: isTablet ? 60 : 64,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: gradientColors[index % gradientColors.length],
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: gradientColors[index % gradientColors.length][0].withOpacity(0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Icon(
                            stat['icon'],
                            color: Colors.white,
                            size: isTablet ? 30 : 32,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 6,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.white, Colors.transparent],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      stat['number']!,
                      style: TextStyle(
                        fontSize: isTablet ? 32 : 36,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      stat['label']!,
                      style: TextStyle(
                        fontSize: isTablet ? 14 : 16,
                        color: Colors.white.withOpacity(0.85),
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
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.12),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Column(
                  children: buttons.map((button) {
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: buttons.last == button ? 0 : 16),
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(_getButtonIcon(button), size: 22),
                        label: Text(button),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF50C878),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 6,
                          shadowColor: const Color(0xFF50C878).withOpacity(0.4),
                        ),
                      ),
                    );
                  }).toList(),
                )
              : Row(
                  children: buttons.map<Widget>((button) {
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.only(right: buttons.last == button ? 0 : 16),
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(_getButtonIcon(button), size: 22),
                          label: Text(button),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF50C878),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            elevation: 6,
                            shadowColor: const Color(0xFF50C878).withOpacity(0.4),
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
    if (button.contains('Credit')) return Icons.account_balance_wallet;
    if (button.contains('Export')) return Icons.file_download;
    return Icons.add;
  }

  Widget _buildSearchAndFilterWithDate(List<String> filterOptions, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.12),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Column(
                  children: [
                    _buildSearchField(),
                    const SizedBox(height: 16),
                    _buildDatePicker(),
                    const SizedBox(height: 16),
                    _buildFilterDropdown(filterOptions),
                  ],
                )
              : isTablet
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Expanded(flex: 2, child: _buildSearchField()),
                            const SizedBox(width: 16),
                            Expanded(child: _buildDatePicker()),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildFilterDropdown(filterOptions),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(flex: 2, child: _buildSearchField()),
                        const SizedBox(width: 20),
                        Expanded(child: _buildDatePicker()),
                        const SizedBox(width: 20),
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
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: 'Search by mobile number...',
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        prefixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.search, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return TextField(
      readOnly: true,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: selectedDate?.toString().split(' ')[0] ?? 'Select Date',
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        suffixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.calendar_today, color: Colors.white, size: 20),
        ),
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
                  primary: Color(0xFF7B68EE),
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
      style: const TextStyle(color: Colors.white, fontSize: 16),
      dropdownColor: const Color(0xFF7B68EE),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        prefixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.filter_list, color: Colors.white, size: 20),
        ),
      ),
      items: filterOptions
          .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status, style: const TextStyle(color: Colors.white)),
              ))
          .toList(),
    );
  }

  Widget _buildTradeJournalTable(Size size) {
    final isMobile = size.width <= 600;
    
    var filteredEntries = tradeJournalEntries.where((entry) {
      bool matchesSearch = entry.userMobile.contains(searchQuery) ||
          entry.receivedByMobile.contains(searchQuery) ||
          entry.paidByMobile.contains(searchQuery);
      bool matchesFilter = selectedFilter == 'All Status' || entry.status == selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: size.height * 0.4,
            maxHeight: size.height * 0.65,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.12),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? _buildMobileTradeList(filteredEntries)
              : _buildDesktopTradeTable(filteredEntries),
        ),
      ),
    );
  }

  Widget _buildMobileTradeList(List<TradeJournalEntry> filteredEntries) {
    return Column(
      children: [
        // Mobile header with select all
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.25), width: 1),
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
                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.9)),
                checkColor: const Color(0xFF7B68EE),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(width: 12),
              const Text(
                'Select All Transactions',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        // Mobile list items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredEntries.length,
            itemBuilder: (context, index) {
              final entry = filteredEntries[index];
              return AnimatedContainer(
                duration: Duration(milliseconds: 300 + (index * 100)),
                curve: Curves.easeOutBack,
                margin: const EdgeInsets.only(bottom: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.all(20),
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
                        border: Border.all(color: Colors.white.withOpacity(0.25)),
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
                                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.9)),
                                checkColor: const Color(0xFF7B68EE),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.userMobile,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '₹${entry.amount.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              StatusChip(status: entry.status),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white.withOpacity(0.2)),
                            ),
                            child: Column(
                              children: [
                                _buildMobileDetailRow('Received By', entry.receivedByMobile, Icons.call_received),
                                _buildMobileDetailRow('Paid By', entry.paidByMobile, Icons.payment),
                                _buildMobileDetailRow('Transaction Time', entry.transactionDT, Icons.access_time),
                                _buildMobileDetailRow('Settled Time', entry.settledDT ?? 'Not settled', Icons.check_circle_outline),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMobileDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4A90E2), Color(0xFF7B68EE)],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopTradeTable(List<TradeJournalEntry> filteredEntries) {
    return Column(
      children: [
        // Desktop header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.15),
                Colors.white.withOpacity(0.08),
              ],
            ),
            border: Border(
              bottom: BorderSide(color: Colors.white.withOpacity(0.25), width: 1),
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
                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.9)),
                checkColor: const Color(0xFF7B68EE),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(width: 16),
              const Text(
                'Select All',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        // Desktop table
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.1)),
                headingTextStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                dataTextStyle: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 13,
                ),
                columnSpacing: 40,
                horizontalMargin: 24,
                columns: const [
                  DataColumn(label: SizedBox.shrink()),
                  DataColumn(label: Text('User Mobile')),
                  DataColumn(label: Text('Received By')),
                  DataColumn(label: Text('Paid By')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Transaction Time')),
                  DataColumn(label: Text('Settled Time')),
                  DataColumn(label: Text('Status')),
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
                          fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.9)),
                          checkColor: const Color(0xFF7B68EE),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                      DataCell(Text(entry.userMobile)),
                      DataCell(Text(entry.receivedByMobile)),
                      DataCell(Text(entry.paidByMobile)),
                      DataCell(
                        Text(
                          '₹${entry.amount.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      DataCell(Text(entry.transactionDT)),
                      DataCell(Text(entry.settledDT ?? '-')),
                      DataCell(StatusChip(status: entry.status)),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}