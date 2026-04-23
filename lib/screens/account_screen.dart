import 'package:flutter/material.dart';
import 'package:library_app/colors.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ProfileHeaderSection(),
                SizedBox(height: 26),
                _IdentityAndActionsSection(),
                SizedBox(height: 30),
                _RecentActivitySection(),
                SizedBox(height: 30),
                _AccountSettingsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileHeaderSection extends StatelessWidget {
  const _ProfileHeaderSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        final avatar = Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 128,
              height: 128,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: Image.network(
                  'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=900',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              right: -4,
              bottom: -8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.auto_awesome, size: 13, color: Color(0xFF001E2C)),
                    SizedBox(width: 4),
                    Text(
                      'PREMIUM SCHOLAR',
                      style: TextStyle(
                        color: Color(0xFF001E2C),
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );

        final detailsContent = Column(
          crossAxisAlignment:
              compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            Text(
              'Zé preto',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '"Seeking the quiet between the lines."',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              alignment: compact ? WrapAlignment.center : WrapAlignment.start,
              spacing: 8,
              runSpacing: 8,
              children: const [
                _StatItem(value: '142', label: 'VOLUMES'),
                _StatItem(value: '12', label: 'COLLECTIONS'),
                _StatItem(value: '8.4k', label: 'PAGES'),
              ],
            ),
          ],
        );

        if (compact) {
          return Column(
            children: [
              avatar,
              const SizedBox(height: 22),
              detailsContent,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            avatar,
            const SizedBox(width: 28),
            Expanded(child: detailsContent),
          ],
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.48),
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityAndActionsSection extends StatelessWidget {
  const _IdentityAndActionsSection();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 760;
        if (stacked) {
          return const Column(
            children: [
              _IdentityCard(),
              SizedBox(height: 14),
              _QuickActionButton(
                icon: Icons.bookmark_added,
                label: 'MANAGE ARCHIVE',
              ),
              SizedBox(height: 10),
              _QuickActionButton(
                icon: Icons.cloud_download,
                label: 'OFFLINE ACCESS',
              ),
            ],
          );
        }
        return const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: _IdentityCard()),
            SizedBox(width: 14),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  _QuickActionButton(
                    icon: Icons.bookmark_added,
                    label: 'MANAGE ARCHIVE',
                  ),
                  SizedBox(height: 10),
                  _QuickActionButton(
                    icon: Icons.cloud_download,
                    label: 'OFFLINE ACCESS',
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ATHENAEUM IDENTITY',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Member Pass',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Icon(Icons.account_balance, size: 38, color: AppColors.primary),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(child: _IdentityMeta()),
              const SizedBox(width: 10),
              _PseudoQr(),
            ],
          ),
        ],
      ),
    );
  }
}

class _IdentityMeta extends StatelessWidget {
  const _IdentityMeta();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'SCHOLAR ID',
          style: TextStyle(color: Color(0xFF64748B), fontSize: 10, letterSpacing: 1.4),
        ),
        SizedBox(height: 2),
        Text(
          'ATH-882-991-EV',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            letterSpacing: 2.2,
            fontFamily: 'monospace',
          ),
        ),
        SizedBox(height: 12),
        Text(
          'VALID THRU',
          style: TextStyle(color: Color(0xFF64748B), fontSize: 10, letterSpacing: 1.4),
        ),
        SizedBox(height: 2),
        Text('12 / 2026', style: TextStyle(color: Colors.white)),
      ],
    );
  }
}

class _PseudoQr extends StatelessWidget {
  final List<int> pattern = const [
    1, 0, 1, 1,
    0, 1, 0, 0,
    1, 0, 1, 1,
    1, 1, 0, 1,
  ];

  const _PseudoQr();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SizedBox(
        width: 74,
        height: 74,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
          ),
          itemCount: pattern.length,
          itemBuilder: (_, index) => DecoratedBox(
            decoration: BoxDecoration(
              color: pattern[index] == 1 ? const Color(0xFF0F172A) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},
      child: Container(
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0x661E293B),
          border: Border.all(color: const Color(0x80334151)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentActivitySection extends StatelessWidget {
  const _RecentActivitySection();

  @override
  Widget build(BuildContext context) {
    const activities = [
      _ActivityItem(
        title: 'The Haunting of Hill House',
        subtitle: 'Shirley Jackson • 85% Completed',
        when: '2 hours ago',
        completed: false,
        imageUrl:
            'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=900',
      ),
      _ActivityItem(
        title: 'Architecture of the Soul',
        subtitle: 'Marcus Thorne • Completed',
        when: 'Yesterday',
        completed: true,
        imageUrl:
            'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=900',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Activity',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
              child: const Text(
                'VIEW ALL',
                style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...activities.map((item) => _ActivityTile(item: item)),
      ],
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({required this.item});

  final _ActivityItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2024),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(item.imageUrl, width: 44, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Last read',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
              Text(item.when, style: const TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
          const SizedBox(width: 6),
          Icon(
            item.completed ? Icons.check_circle : Icons.chevron_right,
            color: item.completed ? AppColors.primary : Colors.white.withValues(alpha: 0.45),
          ),
        ],
      ),
    );
  }
}

class _AccountSettingsSection extends StatelessWidget {
  const _AccountSettingsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account Settings',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: const [
              _SettingRow(
                icon: Icons.security,
                label: 'Privacy & Scholarly Security',
                showDivider: true,
              ),
              _SettingRow(
                icon: Icons.notifications,
                label: 'Curated Notifications',
                showDivider: true,
              ),
              _SettingRow(
                icon: Icons.palette,
                label: 'Reading Interface (Aesthetics)',
                showDivider: true,
              ),
              _SettingRow(icon: Icons.logout, label: 'Depart Athenaeum', isDestructive: true),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.label,
    this.showDivider = false,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final bool showDivider;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final iconColor = isDestructive ? const Color(0xFFFFB4AB) : const Color(0xFF94A3B8);
    final textColor = isDestructive ? const Color(0xFFFFB4AB) : Colors.white;
    return Column(
      children: [
        InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            child: Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(label, style: TextStyle(color: textColor, fontSize: 15)),
                ),
                if (!isDestructive)
                  Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.35)),
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(height: 1, thickness: 1, color: Colors.white.withValues(alpha: 0.09)),
      ],
    );
  }
}

class _ActivityItem {
  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.when,
    required this.completed,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String when;
  final bool completed;
  final String imageUrl;
}