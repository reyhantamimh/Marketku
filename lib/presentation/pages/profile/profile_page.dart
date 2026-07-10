// profile/profile_page.dart
import 'package:flutter/material.dart';
import '../../../core/services/session_manager.dart';
import '../../../core/services/database_helper.dart';
import '../auth/login_page.dart';
import '../history/transaction_history_page.dart';

// ============= STYLES =============
class ProfileStyles {
  // Colors
  static const Color primaryBackgroundColor = Color(0xFFF5F5F5);
  static const Color cardBackgroundColor = Colors.white;
  static const Color adminColor = Colors.blue;
  static const Color defaultColor = Colors.black;
  static const Color logoutColor = Colors.red;

  static final Color textSecondaryColor = Colors.grey[600]!;
  static final Color dividerColor = Colors.grey[300]!;
  static final Color menuIconBackgroundColor = Colors.grey[100]!;
  static final Color menuIconColor = Colors.grey[700]!;
  static final Color logoutBackgroundColor = Colors.red[50]!;
  static final Color logoutIconColor = Colors.red[600]!;
  static final Color arrowIconColor = Colors.grey[400]!;

  // Text Styles
  static const TextStyle userNameTextStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static TextStyle usernameTextStyle = TextStyle(
    fontSize: 16,
    color: textSecondaryColor,
  );

  static const TextStyle statNumberTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle statLabelTextStyle = TextStyle(
    color: textSecondaryColor,
    fontSize: 12,
  );

  static TextStyle roleTextStyle(bool isAdmin) => TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: isAdmin ? adminColor : defaultColor,
      );

  static const TextStyle menuTitleTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static TextStyle menuSubtitleTextStyle = TextStyle(
    fontSize: 12,
    color: textSecondaryColor,
  );

  static TextStyle logoutTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: logoutIconColor,
  );

  static TextStyle logoutSubtitleTextStyle = TextStyle(
    fontSize: 12,
    color: textSecondaryColor,
  );

  static const TextStyle dialogTitleTextStyle = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  static const TextStyle dialogButtonTextStyle = TextStyle(
    color: Colors.grey,
  );

  // Decorations
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.grey.withOpacity(0.1),
      spreadRadius: 1,
      blurRadius: 10,
      offset: const Offset(0, 2),
    ),
  ];

  static BoxDecoration cardDecoration = BoxDecoration(
    color: cardBackgroundColor,
    borderRadius: BorderRadius.circular(16),
    boxShadow: cardShadow,
  );

  static BoxDecoration avatarDecoration(bool isAdmin) => BoxDecoration(
        color: isAdmin ? adminColor : defaultColor,
        borderRadius: BorderRadius.circular(40),
      );

  static BoxDecoration iconContainerDecoration(Color backgroundColor) =>
      BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      );

  // Button Styles
  static ButtonStyle logoutButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: logoutColor,
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static RoundedRectangleBorder dialogShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  );

  // Dimensions
  static const double avatarSize = 80.0;
  static const double avatarIconSize = 40.0;
  static const double menuIconSize = 20.0;
  static const double arrowIconSize = 16.0;
  static const double logoutIconSize = 16.0;
  static const double borderRadius = 16.0;
  static const double dividerHeight = 1.0;
  static const double dividerWidth = 1.0;
  static const double dividerStatHeight = 30.0;

  // Padding & Margins
  static const EdgeInsets screenPadding = EdgeInsets.all(20);
  static const EdgeInsets cardPadding = EdgeInsets.all(20);
  static const EdgeInsets menuItemPadding = EdgeInsets.all(16);
  static const EdgeInsets iconContainerPadding = EdgeInsets.all(8);
  static const EdgeInsets dialogContentPadding = EdgeInsets.all(20.0);

  // Spacing
  static const SizedBox smallVerticalSpacing = SizedBox(height: 4);
  static const SizedBox mediumVerticalSpacing = SizedBox(height: 8);
  static const SizedBox largeVerticalSpacing = SizedBox(height: 16);
  static const SizedBox extraLargeVerticalSpacing = SizedBox(height: 24);
  static const SizedBox maxVerticalSpacing = SizedBox(height: 40);

  static const SizedBox smallHorizontalSpacing = SizedBox(width: 4);
  static const SizedBox mediumHorizontalSpacing = SizedBox(width: 8);
  static const SizedBox largeHorizontalSpacing = SizedBox(width: 16);
  static const SizedBox extraLargeHorizontalSpacing = SizedBox(width: 10);

  // Icons
  static IconData getAvatarIcon(bool isAdmin) {
    return isAdmin ? Icons.admin_panel_settings : Icons.person;
  }

  static const IconData logoutIcon = Icons.logout;
  static const IconData arrowIcon = Icons.arrow_forward_ios;
  static const IconData historyIcon = Icons.history;
  static const IconData errorIcon = Icons.error_outline;

  // Durations
  static const Duration logoutDelay = Duration(milliseconds: 800);
  static const Duration navigationDelay = Duration(milliseconds: 300);
  static const Duration errorSnackBarDuration = Duration(seconds: 3);
}

// ============= PROFILE PAGE =============
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with WidgetsBindingObserver {
  final SessionManager _sessionManager = SessionManager();
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  String? _currentUserName;
  String? _currentUsername;
  List<Map<String, dynamic>> _transactions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadUserData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshTransactionData();
    }
  }

  void _loadUserData() async {
    try {
      final name = await _sessionManager.getName();
      final username = await _sessionManager.getUsername();
      final userId = await _sessionManager.getUserId();

      if (userId != null) {
        final transactions = await _databaseHelper.getUserTransactions(userId);

        if (mounted) {
          setState(() {
            _currentUserName = name;
            _currentUsername = username;
            _transactions = transactions;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading user data: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _refreshTransactionData() async {
    try {
      final userId = await _sessionManager.getUserId();
      if (userId != null) {
        final transactions = await _databaseHelper.getUserTransactions(userId);

        if (mounted) {
          setState(() {
            _transactions = transactions;
          });
        }
      }
    } catch (e) {
      debugPrint('Error refreshing transaction data: $e');
    }
  }

  String _getUserRole() {
    if (_currentUsername?.toLowerCase() == 'admin') {
      return 'Admin';
    }
    return 'Kasir';
  }

  bool _isAdmin() {
    return _currentUsername?.toLowerCase() == 'admin';
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(ProfileStyles.logoutIcon, color: ProfileStyles.logoutColor),
            ProfileStyles.mediumHorizontalSpacing,
            Text("Konfirmasi Logout"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_currentUserName != null) ...[
              Text(
                "Halo, $_currentUserName",
                style: ProfileStyles.dialogTitleTextStyle,
              ),
              ProfileStyles.mediumVerticalSpacing,
            ],
            const Text("Apakah Anda yakin ingin keluar dari aplikasi?"),
          ],
        ),
        shape: ProfileStyles.dialogShape,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              "Batal",
              style: ProfileStyles.dialogButtonTextStyle,
            ),
          ),
          ElevatedButton(
            onPressed: () => _performLogout(),
            style: ProfileStyles.logoutButtonStyle,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(ProfileStyles.logoutIcon,
                    size: ProfileStyles.logoutIconSize),
                ProfileStyles.smallHorizontalSpacing,
                Text("Logout"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _performLogout() async {
    Navigator.of(context).pop();

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => const Center(
        child: Card(
          child: Padding(
            padding: ProfileStyles.dialogContentPadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                ProfileStyles.largeVerticalSpacing,
                Text('Logging out...'),
              ],
            ),
          ),
        ),
      ),
    );

    try {
      await Future.delayed(ProfileStyles.logoutDelay);
      await _sessionManager.clearSession();

      if (!mounted) return;
      Navigator.of(context).pop();

      await Future.delayed(ProfileStyles.navigationDelay);

      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(ProfileStyles.errorIcon,
                  color: ProfileStyles.cardBackgroundColor),
              ProfileStyles.extraLargeHorizontalSpacing,
              Text('Gagal logout: ${e.toString()}'),
            ],
          ),
          backgroundColor: ProfileStyles.logoutColor,
          duration: ProfileStyles.errorSnackBarDuration,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileStyles.primaryBackgroundColor,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SafeArea(
              child: RefreshIndicator(
                onRefresh: () async {
                  await _refreshTransactionData();
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: ProfileStyles.screenPadding,
                  child: Column(
                    children: [
                      // Profile Header
                      Container(
                        padding: ProfileStyles.cardPadding,
                        decoration: ProfileStyles.cardDecoration,
                        child: Column(
                          children: [
                            // Avatar
                            Container(
                              width: ProfileStyles.avatarSize,
                              height: ProfileStyles.avatarSize,
                              decoration:
                                  ProfileStyles.avatarDecoration(_isAdmin()),
                              child: Icon(
                                ProfileStyles.getAvatarIcon(_isAdmin()),
                                size: ProfileStyles.avatarIconSize,
                                color: ProfileStyles.cardBackgroundColor,
                              ),
                            ),
                            ProfileStyles.largeVerticalSpacing,

                            // User Info
                            Text(
                              _currentUserName ?? 'Unknown User',
                              style: ProfileStyles.userNameTextStyle,
                            ),
                            ProfileStyles.smallVerticalSpacing,
                            Text(
                              '@${_currentUsername ?? 'unknown'}',
                              style: ProfileStyles.usernameTextStyle,
                            ),
                            ProfileStyles.largeVerticalSpacing,

                            // Stats
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${_transactions.length}',
                                      style: ProfileStyles.statNumberTextStyle,
                                    ),
                                    Text(
                                      'Transaksi',
                                      style: ProfileStyles.statLabelTextStyle,
                                    ),
                                  ],
                                ),
                                Container(
                                  height: ProfileStyles.dividerStatHeight,
                                  width: ProfileStyles.dividerWidth,
                                  color: ProfileStyles.dividerColor,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      _getUserRole(),
                                      style: ProfileStyles.roleTextStyle(
                                          _isAdmin()),
                                    ),
                                    Text(
                                      'Role',
                                      style: ProfileStyles.statLabelTextStyle,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      ProfileStyles.extraLargeVerticalSpacing,

                      // Menu Options
                      Container(
                        decoration: ProfileStyles.cardDecoration,
                        child: Column(
                          children: [
                            _buildMenuTile(
                              icon: ProfileStyles.historyIcon,
                              title: 'Riwayat Transaksi',
                              subtitle: '${_transactions.length} transaksi',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const TransactionHistoryPage(),
                                  ),
                                );
                                _refreshTransactionData();
                              },
                            ),
                          ],
                        ),
                      ),

                      ProfileStyles.extraLargeVerticalSpacing,

                      // Logout Button
                      Container(
                        width: double.infinity,
                        decoration: ProfileStyles.cardDecoration,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _logout,
                            borderRadius: BorderRadius.circular(
                                ProfileStyles.borderRadius),
                            child: Padding(
                              padding: ProfileStyles.menuItemPadding,
                              child: Row(
                                children: [
                                  Container(
                                    padding: ProfileStyles.iconContainerPadding,
                                    decoration:
                                        ProfileStyles.iconContainerDecoration(
                                      ProfileStyles.logoutBackgroundColor,
                                    ),
                                    child: Icon(
                                      ProfileStyles.logoutIcon,
                                      color: ProfileStyles.logoutIconColor,
                                      size: ProfileStyles.menuIconSize,
                                    ),
                                  ),
                                  ProfileStyles.largeHorizontalSpacing,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Logout',
                                          style: ProfileStyles.logoutTextStyle,
                                        ),
                                        Text(
                                          'Keluar dari aplikasi',
                                          style: ProfileStyles
                                              .logoutSubtitleTextStyle,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    ProfileStyles.arrowIcon,
                                    size: ProfileStyles.arrowIconSize,
                                    color: ProfileStyles.logoutIconColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      ProfileStyles.maxVerticalSpacing,
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: ProfileStyles.menuItemPadding,
          child: Row(
            children: [
              Container(
                padding: ProfileStyles.iconContainerPadding,
                decoration: ProfileStyles.iconContainerDecoration(
                  ProfileStyles.menuIconBackgroundColor,
                ),
                child: Icon(
                  icon,
                  color: ProfileStyles.menuIconColor,
                  size: ProfileStyles.menuIconSize,
                ),
              ),
              ProfileStyles.largeHorizontalSpacing,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ProfileStyles.menuTitleTextStyle,
                    ),
                    Text(
                      subtitle,
                      style: ProfileStyles.menuSubtitleTextStyle,
                    ),
                  ],
                ),
              ),
              Icon(
                ProfileStyles.arrowIcon,
                size: ProfileStyles.arrowIconSize,
                color: ProfileStyles.arrowIconColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
