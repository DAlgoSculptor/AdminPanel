import 'package:flutter/material.dart';
import 'dart:ui';
// Make sure these import paths are correct for your project structure
// import '../widgets/dashboard_card.dart'; // Commented out since not used
import 'unclear_orders_screen.dart';
import 'daybook_screen.dart' as daybook;
import 'trade_journal_screen.dart';
import 'pnl_screen.dart';
import 'wallet_manager_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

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
    final isMobile = size.width <= 600;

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
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(_getResponsivePadding(size)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Header Section with Glassmorphism
                          _buildGlassmorphicHeader(size),
                          SizedBox(height: _getResponsiveSpacing(size)),
                          
                          // Dashboard Cards Grid
                          _buildResponsiveGrid(size),
                          
                          // Bottom padding for mobile
                          if (isMobile) const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  double _getResponsivePadding(Size size) {
    if (size.width <= 600) return 16.0; // Mobile
    if (size.width <= 1024) return 24.0; // Tablet
    return 32.0; // Desktop
  }

  double _getResponsiveSpacing(Size size) {
    if (size.width <= 600) return 24.0; // Mobile
    if (size.width <= 1024) return 32.0; // Tablet
    return 40.0; // Desktop
  }

  Widget _buildGlassmorphicHeader(Size size) {
    final isMobile = size.width <= 600;
    final isTablet = size.width > 600 && size.width <= 1024;

    return ClipRRect(
      borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            maxWidth: size.width > 1200 ? 800 : double.infinity,
          ),
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 24 : isTablet ? 32 : 40,
            horizontal: isMobile ? 20 : isTablet ? 24 : 30,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [Colors.white, Color(0xFFF0F0F0)],
                ).createShader(bounds),
                child: Text(
                  isMobile ? 'Admin Panel' : 'Admin Panel Dashboard',
                  style: TextStyle(
                    fontSize: _getResponsiveTitleSize(size),
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: isMobile ? 0.8 : 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: isMobile ? 8 : 12),
              Text(
                isMobile ? 'Management System' : 'Modern Management System',
                style: TextStyle(
                  fontSize: _getResponsiveSubtitleSize(size),
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isMobile ? 6 : 8),
              Container(
                width: isMobile ? 60 : 80,
                height: 3,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.white, Colors.transparent],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _getResponsiveTitleSize(Size size) {
    if (size.width <= 600) return 24.0; // Mobile
    if (size.width <= 1024) return 28.0; // Tablet
    return 32.0; // Desktop
  }

  double _getResponsiveSubtitleSize(Size size) {
    if (size.width <= 600) return 14.0; // Mobile
    if (size.width <= 1024) return 16.0; // Tablet
    return 18.0; // Desktop
  }

  Widget _buildResponsiveGrid(Size size) {
    final crossAxisCount = _getCrossAxisCount(size);
    final childAspectRatio = _getChildAspectRatio(size);
    final spacing = _getGridSpacing(size);

    // For very large screens, limit the grid width
    if (size.width > 1400) {
      return Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildGridView(crossAxisCount, childAspectRatio, spacing),
        ),
      );
    }

    return _buildGridView(crossAxisCount, childAspectRatio, spacing);
  }

  Widget _buildGridView(int crossAxisCount, double childAspectRatio, double spacing) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: spacing,
      mainAxisSpacing: spacing,
      childAspectRatio: childAspectRatio,
      children: _buildDashboardCards(),
    );
  }

  int _getCrossAxisCount(Size size) {
    if (size.width <= 600) return 1; // Mobile: 1 column
    if (size.width <= 900) return 2; // Small tablet: 2 columns
    if (size.width <= 1200) return 2; // Large tablet: 2 columns
    if (size.width <= 1600) return 3; // Small desktop: 3 columns
    return 3; // Large desktop: 3 columns (max)
  }

  double _getChildAspectRatio(Size size) {
    if (size.width <= 600) return 1.4; // Mobile: taller cards
    if (size.width <= 900) return 1.2; // Small tablet
    if (size.width <= 1200) return 1.1; // Large tablet
    return 1.0; // Desktop: square-ish cards
  }

  double _getGridSpacing(Size size) {
    if (size.width <= 600) return 16.0; // Mobile
    if (size.width <= 1024) return 20.0; // Tablet
    return 24.0; // Desktop
  }

  List<Widget> _buildDashboardCards() {
    final cardData = [
      {
        'icon': Icons.assignment_late_outlined,
        'gradient': [const Color(0xFFff6b6b), const Color(0xFFee5a52)],
        'title': 'Unclear Orders',
        'description': 'Manage and rectify unclear orders',
        'screen': 'Unclear Orders',
      },
      {
        'icon': Icons.bar_chart_outlined,
        'gradient': [const Color(0xFF4ecdc4), const Color(0xFF44a08d)],
        'title': 'DayBook',
        'description': 'Daily trading records and settlements',
        'screen': 'DayBook',
      },
      {
        'icon': Icons.group_outlined,
        'gradient': [const Color(0xFFffa726), const Color(0xFFff8a65)],
        'title': 'Trade Journal',
        'description': 'Community trading transactions',
        'screen': 'Community Trade Journal',
      },
      {
        'icon': Icons.trending_up_outlined,
        'gradient': [const Color(0xFFab47bc), const Color(0xFF8e24aa)],
        'title': 'Community PnL',
        'description': 'Profit and Loss statements',
        'screen': 'Community PnL',
      },
      {
        'icon': Icons.account_balance_wallet_outlined,
        'gradient': [const Color(0xFF26a69a), const Color(0xFF00897b)],
        'title': 'Wallet Manager',
        'description': 'Wallet transactions and distributions',
        'screen': 'Wallet Manager',
      },
    ];

    return cardData.map((data) => _buildGlassmorphicCard(data)).toList();
  }

  Widget _buildGlassmorphicCard(Map<String, dynamic> data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = MediaQuery.of(context).size;
        final isMobile = size.width <= 600;
        final isTablet = size.width > 600 && size.width <= 1024;

        return GestureDetector(
          onTap: () => _navigateToSection(context, data['screen']),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.2),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isMobile ? 16 : isTablet ? 18 : 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon with gradient background
                      Container(
                        width: _getResponsiveIconSize(size),
                        height: _getResponsiveIconSize(size),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: List<Color>.from(data['gradient']),
                          ),
                          borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
                          boxShadow: [
                            BoxShadow(
                              color: (data['gradient'][0] as Color).withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          data['icon'] as IconData,
                          color: Colors.white,
                          size: _getResponsiveIconSize(size) * 0.5,
                        ),
                      ),
                      SizedBox(height: isMobile ? 12 : 16),
                      
                      // Title
                      Text(
                        data['title'] as String,
                        style: TextStyle(
                          fontSize: _getResponsiveCardTitleSize(size),
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: isMobile ? 6 : 8),
                      
                      // Description
                      Flexible(
                        child: Text(
                          data['description'] as String,
                          style: TextStyle(
                            fontSize: _getResponsiveCardDescSize(size),
                            color: Colors.white.withOpacity(0.8),
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: isMobile ? 3 : 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: isMobile ? 8 : 12),
                      
                      // Arrow indicator
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white.withOpacity(0.7),
                        size: isMobile ? 14 : 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  double _getResponsiveIconSize(Size size) {
    if (size.width <= 600) return 48.0; // Mobile
    if (size.width <= 1024) return 56.0; // Tablet
    return 60.0; // Desktop
  }

  double _getResponsiveCardTitleSize(Size size) {
    if (size.width <= 600) return 16.0; // Mobile
    if (size.width <= 1024) return 17.0; // Tablet
    return 18.0; // Desktop
  }

  double _getResponsiveCardDescSize(Size size) {
    if (size.width <= 600) return 12.0; // Mobile
    if (size.width <= 1024) return 12.5; // Tablet
    return 13.0; // Desktop
  }

  void _navigateToSection(BuildContext context, String section) {
    Widget? screen;
    
    try {
      switch (section) {
        case 'Unclear Orders':
          screen = const UnclearOrdersScreen();
          break;
        case 'DayBook':
          screen = const daybook.DayBookScreen();
          break;
        case 'Community Trade Journal':
          screen = TradeJournalScreen();
          break;
        case 'Community PnL':
          screen = PnLScreen();
          break;
        case 'Wallet Manager':
          screen = WalletManagerScreen();
          break;
        default:
          screen = const UnclearOrdersScreen();
      }

      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => screen!,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;

            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        ),
      );
        } catch (e) {
      // Handle navigation errors gracefully
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error navigating to $section: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}