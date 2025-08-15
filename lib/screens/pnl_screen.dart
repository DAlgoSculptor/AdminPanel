import 'package:flutter/material.dart';
import 'dart:ui';

// PnLEntry model
class PnLEntry {
  final String userMobile;
  final double totalGiven;
  final double totalReceived;
  final double netPnL;
  final String remark;
  bool isSelected;

  PnLEntry({
    required this.userMobile,
    required this.totalGiven,
    required this.totalReceived,
    required this.netPnL,
    required this.remark,
    this.isSelected = false,
  });

  double get profitPercentage => totalGiven > 0 ? (netPnL / totalGiven) * 100 : 0;
  String get performanceCategory {
    if (netPnL >= 5000) return 'Excellent';
    if (netPnL >= 2000) return 'Good';
    if (netPnL >= 0) return 'Average';
    if (netPnL >= -3000) return 'Poor';
    return 'Critical';
  }
}

// PnL Performance Chip
class PnLChip extends StatelessWidget {
  final double netPnL;
  final double percentage;

  const PnLChip({super.key, required this.netPnL, required this.percentage});

  @override
  Widget build(BuildContext context) {
    Color chipColor;
    IconData statusIcon;
    String displayText;

    if (netPnL >= 5000) {
      chipColor = const Color(0xFF00C851);
      statusIcon = Icons.trending_up;
      displayText = 'Excellent';
    } else if (netPnL >= 2000) {
      chipColor = const Color(0xFF007E33);
      statusIcon = Icons.arrow_upward;
      displayText = 'Good';
    } else if (netPnL >= 0) {
      chipColor = const Color(0xFF17A2B8);
      statusIcon = Icons.drag_handle;
      displayText = 'Average';
    } else if (netPnL >= -3000) {
      chipColor = const Color(0xFFFF8800);
      statusIcon = Icons.trending_down;
      displayText = 'Poor';
    } else {
      chipColor = const Color(0xFFCC0000);
      statusIcon = Icons.warning;
      displayText = 'Critical';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [chipColor, chipColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: chipColor.withOpacity(0.4),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            displayText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class PnLScreen extends StatefulWidget {
  const PnLScreen({super.key});

  @override
  State<PnLScreen> createState() => _PnLScreenState();
}

class _PnLScreenState extends State<PnLScreen>
    with SingleTickerProviderStateMixin {
  String selectedFilter = 'All Users';
  String searchQuery = '';
  bool selectAll = false;
  DateTime? selectedDate;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Define filter options
  final List<String> filterOptions = [
    'All Users',
    'Profitable',
    'Loss Making',
    'Break Even'
  ];

  List<PnLEntry> pnlEntries = [
    PnLEntry(userMobile: '9876543210', totalGiven: 45000, totalReceived: 52000, netPnL: 7000, remark: 'Consistent performer'),
    PnLEntry(userMobile: '9876543211', totalGiven: 38000, totalReceived: 35500, netPnL: -2500, remark: 'Recent losses'),
    PnLEntry(userMobile: '9876543212', totalGiven: 62000, totalReceived: 68200, netPnL: 6200, remark: 'Good trading strategy'),
    PnLEntry(userMobile: '9876543213', totalGiven: 29000, totalReceived: 31500, netPnL: 2500, remark: 'Moderate gains'),
    PnLEntry(userMobile: '9876543214', totalGiven: 55000, totalReceived: 48000, netPnL: -7000, remark: 'High risk trades'),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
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
              Color(0xFF6A11CB),
              Color(0xFF2575FC),
              Color(0xFF00C9FF),
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                children: [
                  _buildHeader('Community P&L Analysis', size),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.all(_getResponsivePadding(size)),
                        child: Column(
                          children: [
                            _buildStatsCards([
                              {'number': '₹890K', 'label': 'Total Given', 'icon': Icons.call_made, 'trend': 'up'},
                              {'number': '₹945K', 'label': 'Total Received', 'icon': Icons.call_received, 'trend': 'up'},
                              {'number': '₹55K', 'label': 'Net Profit', 'icon': Icons.trending_up, 'trend': 'up'},
                            ], size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildPerformanceOverview(size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildActionButtons(['Generate Report', 'Export Data', 'Send Notifications'], size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildSearchAndFilterWithDate(filterOptions, size),
                            SizedBox(height: _getResponsiveSpacing(size)),
                            _buildPnLTable(size),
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
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 20 : isTablet ? 24 : 28),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.35),
                Colors.white.withOpacity(0.18),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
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
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6A11CB).withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.analytics_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: _buildBackButton(isMobile),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isTablet ? 12 : 14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6A11CB).withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.analytics_outlined,
                        color: Colors.white,
                        size: isTablet ? 30 : 34,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: isTablet ? 26 : 30,
                          fontWeight: FontWeight.w900,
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
      icon: const Icon(Icons.arrow_back_ios_new, size: 18),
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
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.search, color: Colors.white, size: 20),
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
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.calendar_today, color: Colors.white, size: 20),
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
                  primary: Color(0xFF6A11CB),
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
      dropdownColor: const Color(0xFF6A11CB),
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
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.filter_list, color: Colors.white, size: 20),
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

  Widget _buildStatsCards(List<Map<String, dynamic>> stats, Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    if (isMobile) {
      return Column(
        children: stats.asMap().entries.map((entry) {
          final index = entry.key;
          final stat = entry.value;
          return AnimatedContainer(
            duration: Duration(milliseconds: 800 + (index * 300)),
            curve: Curves.elasticOut,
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
          duration: Duration(milliseconds: 800 + (index * 300)),
          curve: Curves.elasticOut,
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
      [const Color(0xFFFF6B6B), const Color(0xFFEE5A24)], // Red gradient for Total Given
      [const Color(0xFF4ECDC4), const Color(0xFF44A08D)], // Teal gradient for Total Received  
      [const Color(0xFF45B7D1), const Color(0xFF96CEB4)], // Blue-green for Net Profit
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 22 : isTablet ? 24 : 26),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.35),
                Colors.white.withOpacity(0.18),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: isMobile
              ? Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: gradientColors[index],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: gradientColors[index][0].withOpacity(0.5),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(
                        stat['icon'],
                        color: Colors.white,
                        size: 30,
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
                              fontWeight: FontWeight.w600,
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
                          width: isTablet ? 68 : 72,
                          height: isTablet ? 68 : 72,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: gradientColors[index],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: gradientColors[index][0].withOpacity(0.5),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(
                            stat['icon'],
                            color: Colors.white,
                            size: isTablet ? 32 : 36,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 8,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.white, Colors.transparent],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      stat['number']!,
                      style: TextStyle(
                        fontSize: isTablet ? 34 : 38,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      stat['label']!,
                      style: TextStyle(
                        fontSize: isTablet ? 15 : 16,
                        color: Colors.white.withOpacity(0.85),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildPerformanceOverview(Size size) {
    final isMobile = size.width <= 600;
    
    int profitableUsers = pnlEntries.where((entry) => entry.netPnL > 0).length;
    int lossUsers = pnlEntries.where((entry) => entry.netPnL < 0).length;
    double avgPnL = pnlEntries.map((e) => e.netPnL).reduce((a, b) => a + b) / pnlEntries.length;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF6B6B), Color(0xFFEE5A24)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.bar_chart, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Performance Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              isMobile
                  ? Column(
                      children: [
                        _buildOverviewItem('Profitable Users', '$profitableUsers', Icons.trending_up, Colors.green),
                        const SizedBox(height: 12),
                        _buildOverviewItem('Loss Making Users', '$lossUsers', Icons.trending_down, Colors.red),
                        const SizedBox(height: 12),
                        _buildOverviewItem('Average P&L', '₹${avgPnL.toStringAsFixed(0)}', Icons.analytics, avgPnL >= 0 ? Colors.green : Colors.red),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: _buildOverviewItem('Profitable Users', '$profitableUsers', Icons.trending_up, Colors.green)),
                        const SizedBox(width: 16),
                        Expanded(child: _buildOverviewItem('Loss Making Users', '$lossUsers', Icons.trending_down, Colors.red)),
                        const SizedBox(width: 16),
                        Expanded(child: _buildOverviewItem('Average P&L', '₹${avgPnL.toStringAsFixed(0)}', Icons.analytics, avgPnL >= 0 ? Colors.green : Colors.red)),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewItem(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.8), fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(List<String> actions, Size size) {
    final isMobile = size.width <= 600;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: actions.map((action) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 8),
          child: ElevatedButton(
            onPressed: () {
              // TODO: Implement action handlers
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$action pressed')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.2),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white.withOpacity(0.3)),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 18 : 28,
                vertical: isMobile ? 12 : 16,
              ),
              textStyle: TextStyle(
                fontSize: isMobile ? 14 : 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: Text(action),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSearchAndFilterWithDate(List<String> filterOptions, Size size) {
    final isMobile = size.width <= 600;
    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSearchField(),
              const SizedBox(height: 12),
              _buildFilterDropdown(filterOptions),
              const SizedBox(height: 12),
              _buildDatePicker(),
            ],
          )
        : Row(
            children: [
              Expanded(child: _buildSearchField()),
              const SizedBox(width: 16),
              Expanded(child: _buildFilterDropdown(filterOptions)),
              const SizedBox(width: 16),
              SizedBox(
                width: 220,
                child: _buildDatePicker(),
              ),
            ],
          );
  }

  Widget _buildPnLTable(Size size) {
    final filteredEntries = pnlEntries.where((entry) {
      final matchesSearch = entry.userMobile.contains(searchQuery);
      bool matchesFilter = true;
      if (selectedFilter == 'Profitable') {
        matchesFilter = entry.netPnL > 0;
      } else if (selectedFilter == 'Loss Making') {
        matchesFilter = entry.netPnL < 0;
      } else if (selectedFilter == 'Break Even') {
        matchesFilter = entry.netPnL == 0;
      }
      return matchesSearch && matchesFilter;
    }).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.18),
                Colors.white.withOpacity(0.08),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.25),
              width: 1.2,
            ),
          ),
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.15)),
            dataRowColor: MaterialStateProperty.all(Colors.white.withOpacity(0.08)),
            columns: [
              DataColumn(
                label: Checkbox(
                  value: selectAll,
                  onChanged: (value) {
                    setState(() {
                      selectAll = value ?? false;
                      for (var entry in filteredEntries) {
                        entry.isSelected = selectAll;
                      }
                    });
                  },
                  activeColor: const Color(0xFF6A11CB),
                  checkColor: Colors.white,
                ),
              ),
              const DataColumn(label: Text('Mobile', style: TextStyle(color: Colors.white))),
              const DataColumn(label: Text('Given', style: TextStyle(color: Colors.white))),
              const DataColumn(label: Text('Received', style: TextStyle(color: Colors.white))),
              const DataColumn(label: Text('Net P&L', style: TextStyle(color: Colors.white))),
              const DataColumn(label: Text('Performance', style: TextStyle(color: Colors.white))),
              const DataColumn(label: Text('Remark', style: TextStyle(color: Colors.white))),
            ],
            rows: filteredEntries.map((entry) {
              return DataRow(
                selected: entry.isSelected,
                onSelectChanged: (value) {
                  setState(() {
                    entry.isSelected = value ?? false;
                  });
                },
                cells: [
                  DataCell(
                    Checkbox(
                      value: entry.isSelected,
                      onChanged: (value) {
                        setState(() {
                          entry.isSelected = value ?? false;
                        });
                      },
                      activeColor: const Color(0xFF6A11CB),
                      checkColor: Colors.white,
                    ),
                  ),
                  DataCell(Text(entry.userMobile, style: const TextStyle(color: Colors.white))),
                  DataCell(Text('₹${entry.totalGiven.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white))),
                  DataCell(Text('₹${entry.totalReceived.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white))),
                  DataCell(Text('₹${entry.netPnL.toStringAsFixed(0)}', style: TextStyle(color: entry.netPnL >= 0 ? Colors.greenAccent : Colors.redAccent))),
                  DataCell(PnLChip(netPnL: entry.netPnL, percentage: entry.profitPercentage)),
                  DataCell(Text(entry.remark, style: const TextStyle(color: Colors.white))),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}