import 'package:flutter/material.dart';

import 'package:esf/core/session/esf_session_controller.dart';
import 'package:esf/core/supabase/supabase_auth_repository.dart';
import 'package:esf/core/supabase/supabase_clubs_repository.dart';
import 'package:esf/core/supabase/supabase_profile_repository.dart';
import 'package:esf/core/supabase/supabase_races_repository.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/drawer/esf_drawer.dart';
import 'package:esf/core/widgets/navigation/esf_navigation_bar.dart';
import 'package:esf/features/auction/presentation/pages/auctions_list_page.dart';
import 'package:esf/features/auth/presentation/pages/auth_flow_page.dart';
import 'package:esf/features/charter/presentation/pages/charter_page.dart';
import 'package:esf/features/clubs/presentation/pages/clubs_list_page.dart';
import 'package:esf/features/disciplinary/presentation/pages/disciplinary_page.dart';
import 'package:esf/features/finance/presentation/pages/finance_page.dart';
import 'package:esf/features/inquiry/presentation/pages/inquiry_page.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/loft/presentation/pages/my_loft_page.dart';
import 'package:esf/features/profile/presentation/pages/profile_page.dart';
import 'package:esf/features/races/presentation/pages/races_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.themeMode = ThemeMode.system,
    this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EsfSessionController _sessionController = EsfSessionController.instance;
  final SupabaseAuthRepository _authRepo = SupabaseAuthRepository();
  final SupabaseClubsRepository _clubsRepo = SupabaseClubsRepository();
  final SupabaseProfileRepository _profileRepo = SupabaseProfileRepository();
  final SupabaseRacesRepository _racesRepo = SupabaseRacesRepository();

  int _navIndex = 2;

  @override
  void initState() {
    super.initState();
    _sessionController.addListener(_onSessionChanged);
  }

  @override
  void dispose() {
    _sessionController.removeListener(_onSessionChanged);
    super.dispose();
  }

  void _onSessionChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _openAuthFlow({bool startAtWelcome = false}) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => AuthFlowPage(
          repository: _authRepo,
          startAtWelcome: startAtWelcome,
          onAuthenticated: (result) {
            _sessionController.setSession(result);
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _openPage(Widget page) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => page),
    );
  }

  void _handleDrawerItemPressed(String itemId) {
    final session = _sessionController.session;
    final actor = session.actor;
    final loftOwner = LoftOwnerSummary(
      trainerId: actor.id,
      trainerName: actor.fullName,
      loftName: session.loftName.isEmpty ? 'لافت عضو مجمع' : session.loftName,
      clubName: actor.clubName,
    );

    switch (itemId) {
      case 'profile':
        setState(() => _navIndex = 0);
      case 'clubs':
        setState(() => _navIndex = 1);
      case 'my_loft':
        setState(() => _navIndex = 2);
      case 'inquiry':
        setState(() => _navIndex = 3);
      case 'races':
        setState(() => _navIndex = 4);
      case 'auctions':
        _openPage(AuctionsListPage(currentUser: actor));
      case 'charter':
        _openPage(const CharterPage());
      case 'disciplinary':
        _openPage(DisciplinaryPage(currentUser: actor));
      case 'finance':
        _openPage(const FinancePage());
      case 'my_loft_full':
        _openPage(MyLoftPage(owner: loftOwner));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final session = _sessionController.session;
    final actor = session.actor;
    final isGuest = _sessionController.isGuest;

    final loftOwner = LoftOwnerSummary(
      trainerId: actor.id,
      trainerName: actor.fullName,
      loftName: session.loftName.isEmpty ? 'لافت عضو مجمع' : session.loftName,
      clubName: actor.clubName,
    );

    final navItems = [
      const EsfNavigationItem(icon: Icons.person_rounded, label: 'پروفایل'),
      const EsfNavigationItem(icon: Icons.groups_rounded, label: 'باشگاه‌ها'),
      const EsfNavigationItem(icon: Icons.home_work_rounded, label: 'لافت من'),
      const EsfNavigationItem(icon: Icons.radar_rounded, label: 'استعلام'),
      const EsfNavigationItem(icon: Icons.emoji_events_rounded, label: 'مسابقات'),
    ];

    final drawerSections = [
      const EsfDrawerSection(
        title: 'بخش‌های اصلی',
        items: [
          EsfDrawerItem(
            id: 'races',
            label: 'مسابقات',
            icon: Icons.emoji_events_rounded,
          ),
          EsfDrawerItem(
            id: 'my_loft',
            label: 'لافت من',
            icon: Icons.home_work_rounded,
          ),
          EsfDrawerItem(
            id: 'inquiry',
            label: 'استعلام',
            icon: Icons.radar_rounded,
          ),
          EsfDrawerItem(
            id: 'clubs',
            label: 'باشگاه‌ها',
            icon: Icons.groups_rounded,
          ),
          EsfDrawerItem(
            id: 'auctions',
            label: 'مزایده',
            icon: Icons.gavel_rounded,
          ),
        ],
      ),
      const EsfDrawerSection(
        title: 'سازمانی',
        items: [
          EsfDrawerItem(
            id: 'charter',
            label: 'اساس‌نامه',
            icon: Icons.menu_book_rounded,
          ),
          EsfDrawerItem(
            id: 'disciplinary',
            label: 'انضباطی',
            icon: Icons.balance_rounded,
          ),
          EsfDrawerItem(
            id: 'finance',
            label: 'مالی',
            icon: Icons.account_balance_wallet_rounded,
          ),
          EsfDrawerItem(
            id: 'profile',
            label: 'پروفایل',
            icon: Icons.person_rounded,
          ),
        ],
      ),
    ];

    final selectedDrawerId = switch (_navIndex) {
      0 => 'profile',
      1 => 'clubs',
      2 => 'my_loft',
      3 => 'inquiry',
      4 => 'races',
      _ => null,
    };

    final avatarUrl = session.avatarUrl;
    final ImageProvider? avatarProvider =
        (avatarUrl != null && avatarUrl.trim().isNotEmpty)
            ? NetworkImage(avatarUrl.trim())
            : null;

    final pages = [
      ProfilePage(currentUser: actor, repository: _profileRepo),
      ClubsListPage(repository: _clubsRepo),
      _buildHomeContent(
        scheme: scheme,
        session: session,
        actor: actor,
        isGuest: isGuest,
        loftOwner: loftOwner,
      ),
      InquiryPage(currentUser: actor),
      RacesListPage(currentUser: actor, repository: _racesRepo),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        drawer: EsfDrawer(
          profile: EsfDrawerProfile(
            name: actor.fullName,
            subtitle: isGuest
                ? 'حساب مهمان'
                : '${actor.clubName ?? 'عضو مجمع'} • ${loftOwner.loftName}',
            actionLabel: 'مشاهده پروفایل',
            avatar: avatarProvider,
          ),
          onProfilePressed: () => setState(() => _navIndex = 0),
          sections: drawerSections,
          selectedId: selectedDrawerId,
          onItemPressed: _handleDrawerItemPressed,
          themeMode: widget.themeMode,
          onThemeModeChanged: widget.onThemeModeChanged,
          logoutLabel: 'ورود / تغییر حساب',
          onLogout: () => _openAuthFlow(startAtWelcome: false),
        ),
        appBar: AppBar(
          title: Text(_titleForTab(_navIndex)),
          actions: [
            IconButton(
              tooltip: 'مزایده',
              onPressed: () => _openPage(AuctionsListPage(currentUser: actor)),
              icon: const Icon(Icons.gavel_rounded),
            ),
            IconButton(
              tooltip: 'ورود / تغییر حساب',
              onPressed: () => _openAuthFlow(startAtWelcome: false),
              icon: const Icon(Icons.login_rounded),
            ),
          ],
        ),
        body: IndexedStack(index: _navIndex, children: pages),
        bottomNavigationBar: EsfNavigationBar(
          items: navItems,
          selectedIndex: _navIndex,
          onSelected: (index) => setState(() => _navIndex = index),
        ),
      ),
    );
  }

  String _titleForTab(int index) {
    return switch (index) {
      0 => 'پروفایل',
      1 => 'باشگاه‌ها',
      2 => 'مجمع کبوتران مسافتی اصفهان',
      3 => 'استعلام',
      4 => 'مسابقات',
      _ => 'مجمع کبوتران مسافتی اصفهان',
    };
  }

  Widget _buildHomeContent({
    required ColorScheme scheme,
    required dynamic session,
    required dynamic actor,
    required bool isGuest,
    required LoftOwnerSummary loftOwner,
  }) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(EsfSpacing.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLowest,
            borderRadius: EsfRadius.lgAll,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: scheme.primaryContainer,
                child: Icon(
                  isGuest ? Icons.person_outline_rounded : Icons.home_work_rounded,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: EsfSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isGuest ? 'حساب مهمان' : loftOwner.loftName,
                      style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    Text(
                      isGuest
                          ? actor.fullName
                          : '${actor.fullName} • ${actor.clubName ?? 'عضو مجمع'}',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.tonal(
                onPressed: () => _openPage(MyLoftPage(owner: loftOwner)),
                child: const Text('لافت من'),
              ),
            ],
          ),
        ),
        const SizedBox(height: EsfSpacing.md),
        _MenuTile(
          icon: Icons.emoji_events_rounded,
          title: 'مسابقات',
          onTap: () => setState(() => _navIndex = 4),
        ),
        _MenuTile(
          icon: Icons.home_work_rounded,
          title: 'لافت من',
          onTap: () => _openPage(MyLoftPage(owner: loftOwner)),
        ),
        _MenuTile(
          icon: Icons.radar_rounded,
          title: 'استعلام',
          onTap: () => setState(() => _navIndex = 3),
        ),
        _MenuTile(
          icon: Icons.gavel_rounded,
          title: 'مزایده',
          onTap: () => _openPage(AuctionsListPage(currentUser: actor)),
        ),
        _MenuTile(
          icon: Icons.groups_rounded,
          title: 'باشگاه‌ها',
          onTap: () => setState(() => _navIndex = 1),
        ),
        _MenuTile(
          icon: Icons.menu_book_rounded,
          title: 'اساس‌نامه',
          onTap: () => _openPage(const CharterPage()),
        ),
        _MenuTile(
          icon: Icons.balance_rounded,
          title: 'انضباطی',
          onTap: () => _openPage(DisciplinaryPage(currentUser: actor)),
        ),
        _MenuTile(
          icon: Icons.account_balance_wallet_rounded,
          title: 'مالی',
          onTap: () => _openPage(const FinancePage()),
        ),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: EsfSpacing.xs),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.lgAll,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: ListTile(
        leading: Icon(icon, size: EsfSizes.iconMd, color: scheme.primary),
        title: Text(
          title,
          style: EsfTypography.body.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(Icons.chevron_left_rounded, color: scheme.onSurfaceVariant),
        onTap: onTap,
      ),
    );
  }
}