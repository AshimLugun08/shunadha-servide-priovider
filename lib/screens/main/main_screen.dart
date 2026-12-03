import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/partner_provider.dart';
import '../../widgets/offline_banner.dart';
import '../home/home_screen.dart';
import '../opportunities/opportunities_screen.dart';
import '../schedule/schedule_screen.dart';
import '../services/my_services_screen.dart';
import '../wallet/wallet_screen.dart';
import 'widgets/partner_app_bar.dart';

/// Root authenticated shell: persistent top bar + 5-tab bottom navigation.
///
/// Tabs are kept alive in an [IndexedStack] so scroll position and loaded
/// data survive tab switches.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.bolt_outlined),
      selectedIcon: Icon(Icons.bolt_rounded),
      label: 'Leads',
    ),
    NavigationDestination(
      icon: Icon(Icons.auto_awesome_outlined),
      selectedIcon: Icon(Icons.auto_awesome_rounded),
      label: 'Services',
    ),
    NavigationDestination(
      icon: Icon(Icons.calendar_month_outlined),
      selectedIcon: Icon(Icons.calendar_month_rounded),
      label: 'Schedule',
    ),
    NavigationDestination(
      icon: Icon(Icons.account_balance_wallet_outlined),
      selectedIcon: Icon(Icons.account_balance_wallet_rounded),
      label: 'Wallet',
    ),
  ];

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const _pages = <Widget>[
    HomeScreen(),
    OpportunitiesScreen(),
    MyServicesScreen(),
    ScheduleScreen(),
    WalletScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final partner = context.read<PartnerProvider>();
      if (partner.partner == null && !partner.isLoading) partner.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

    return PopScope(
      // Back from a non-home tab returns to Home instead of exiting.
      canPop: nav.tab == AppTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) nav.goTo(AppTab.home);
      },
      child: Scaffold(
        appBar: const PartnerAppBar(),
        body: Column(
          children: [
            const OfflineBanner(),
            Expanded(child: IndexedStack(index: nav.index, children: _pages)),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.divider)),
            boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 20, offset: Offset(0, -4))],
          ),
          child: NavigationBar(
            selectedIndex: nav.index,
            destinations: MainScreen._destinations,
            onDestinationSelected: (i) {
              HapticFeedback.selectionClick();
              nav.goTo(AppTab.values[i]);
            },
          ),
        ),
      ),
    );
  }
}
