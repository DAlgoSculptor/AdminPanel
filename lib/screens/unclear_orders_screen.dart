import 'package:flutter/material.dart';
import 'dart:ui';
import '../models/order.dart';
import '../widgets/status_chip.dart';

class UnclearOrdersScreen extends StatefulWidget {
  const UnclearOrdersScreen({super.key});

  @override
  State<UnclearOrdersScreen> createState() => _UnclearOrdersScreenState();
}

class _UnclearOrdersScreenState extends State<UnclearOrdersScreen>
    with SingleTickerProviderStateMixin {
  String selectedFilter = 'All Status';
  String searchQuery = '';
  bool selectAll = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  List<Order> orders = [
    Order(userMobile: '9876543210', orderDate: '2024-08-10', orderId: 'ORD001', orderStatus: 'Pending', brokerId: 'BRK001'),
    Order(userMobile: '9876543211', orderDate: '2024-08-09', orderId: 'ORD002', orderStatus: 'Disputed', brokerId: 'BRK002'),
    Order(userMobile: '9876543212', orderDate: '2024-08-11', orderId: 'ORD003', orderStatus: 'Under Review', brokerId: 'BRK001'),
    Order(userMobile: '9876543213', orderDate: '2024-08-08', orderId: 'ORD004', orderStatus: 'Pending', brokerId: 'BRK003'),
    Order(userMobile: '9876543214', orderDate: '2024-08-12', orderId: 'ORD005', orderStatus: 'Disputed', brokerId: 'BRK001'),
    Order(userMobile: '9876543215', orderDate: '2024-08-07', orderId: 'ORD006', orderStatus: 'Under Review', brokerId: 'BRK004'),
    Order(userMobile: '9876543216', orderDate: '2024-08-13', orderId: 'ORD007', orderStatus: 'Pending', brokerId: 'BRK002'),
    Order(userMobile: '9876543217', orderDate: '2024-08-06', orderId: 'ORD008', orderStatus: 'Disputed', brokerId: 'BRK005'),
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
                _buildHeader('Unclear Orders', size),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.all(_getResponsivePadding(size)),
                      child: Column(
                        children: [
                          _buildStatsCards([
                            {'number': '23', 'label': 'Total Unclear Orders'},
                            {'number': '8', 'label': 'Pending Resolution'},
                            {'number': '15', 'label': 'Under Review'},
                          ], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildActionButtons(['Rectify Selected', 'Move to Dispute'], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildSearchAndFilter(['All Status', 'Pending', 'Disputed', 'Under Review'], size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          _buildOrdersTable(size),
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
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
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

  Widget _buildStatsCards(List<Map<String, String>> stats, Size size) {
    final isMobile = size.width <= 600;

    if (isMobile) {
      return Column(
        children: stats.map((stat) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          child: _buildStatCard(stat, size),
        )).toList(),
      );
    }

    return Row(
      children: stats.map((stat) => Expanded(
        child: Container(
          margin: EdgeInsets.only(right: stats.last == stat ? 0 : 12),
          child: _buildStatCard(stat, size),
        ),
      )).toList(),
    );
  }

  Widget _buildStatCard(Map<String, String> stat, Size size) {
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
              ? Row(
                  children: [
                    Container(
                      width: 4,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
                        ),
                        borderRadius: BorderRadius.circular(2),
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
                    Container(
                      width: double.infinity,
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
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
                    Color buttonColor = button.contains('Rectify') 
                        ? const Color(0xFF28A745) 
                        : const Color(0xFFDC3545);
                    
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: buttons.last == button ? 0 : 12),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 4,
                        ),
                        child: Text(
                          button,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    );
                  }).toList(),
                )
              : Row(
                  children: buttons.map((button) {
                    Color buttonColor = button.contains('Rectify') 
                        ? const Color(0xFF28A745) 
                        : const Color(0xFFDC3545);
                    
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.only(right: buttons.last == button ? 0 : 12),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 4,
                          ),
                          child: Text(
                            button,
                            style: const TextStyle(fontWeight: FontWeight.w600),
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

  Widget _buildSearchAndFilter(List<String> filterOptions, Size size) {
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
                  children: [
                    _buildSearchField(),
                    const SizedBox(height: 12),
                    _buildFilterDropdown(filterOptions),
                  ],
                )
              : Row(
                  children: [
                    Expanded(flex: 2, child: _buildSearchField()),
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
        hintText: 'Search by mobile or order ID...',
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

  Widget _buildOrdersTable(Size size) {
    final isMobile = size.width <= 600;
    var filteredOrders = orders.where((order) {
      bool matchesSearch = order.userMobile.contains(searchQuery) || order.orderId.contains(searchQuery);
      bool matchesFilter = selectedFilter == 'All Status' || order.orderStatus == selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: size.height * 0.4,
            maxHeight: size.height * 0.7,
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
              ? _buildMobileOrdersList(filteredOrders)
              : _buildDesktopOrdersTable(filteredOrders),
        ),
      ),
    );
  }

  Widget _buildMobileOrdersList(List<Order> filteredOrders) {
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
                    for (var order in filteredOrders) {
                      order.isSelected = selectAll;
                    }
                  });
                },
                fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                checkColor: const Color(0xFF764ba2),
              ),
              const Text(
                'Select All Orders',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        // Mobile orders list
        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: filteredOrders.length,
            itemBuilder: (context, index) {
              final order = filteredOrders[index];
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
                          value: order.isSelected,
                          onChanged: (value) {
                            setState(() {
                              order.isSelected = value!;
                            });
                          },
                          fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                          checkColor: const Color(0xFF764ba2),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.orderId,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                order.userMobile,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        StatusChip(status: order.orderStatus),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildMobileInfoItem('Date', order.orderDate),
                        _buildMobileInfoItem('Broker', order.brokerId),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMobileInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 12,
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
    );
  }

  Widget _buildDesktopOrdersTable(List<Order> filteredOrders) {
    return SingleChildScrollView(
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
                  for (var order in filteredOrders) {
                    order.isSelected = selectAll;
                  }
                });
              },
              fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
              checkColor: const Color(0xFF764ba2),
            ),
          ),
          const DataColumn(label: Text('User Mobile')),
          const DataColumn(label: Text('Order Date')),
          const DataColumn(label: Text('Order ID')),
          const DataColumn(label: Text('Order Status')),
          const DataColumn(label: Text('Broker ID')),
        ],
        rows: filteredOrders.map((order) {
          return DataRow(
            color: MaterialStateProperty.all(Colors.transparent),
            cells: [
              DataCell(
                Checkbox(
                  value: order.isSelected,
                  onChanged: (value) {
                    setState(() {
                      order.isSelected = value!;
                    });
                  },
                  fillColor: MaterialStateProperty.all(Colors.white.withOpacity(0.8)),
                  checkColor: const Color(0xFF764ba2),
                ),
              ),
              DataCell(Text(order.userMobile)),
              DataCell(Text(order.orderDate)),
              DataCell(Text(order.orderId)),
              DataCell(StatusChip(status: order.orderStatus)),
              DataCell(Text(order.brokerId)),
            ],
          );
        }).toList(),
      ),
    );
  }
}