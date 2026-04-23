import 'package:flutter/material.dart';
import 'package:library_app/colors.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 1024;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HeroSection(),
                  const SizedBox(height: 26),
                  const _SearchFilterBar(),
                  const SizedBox(height: 26),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isDesktop) const _FilterSidebar(),
                      if (isDesktop) const SizedBox(width: 24),
                      const Expanded(child: _BookGridSection()),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Discover Your Next Chapter',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Explore our curated collection of rare manuscripts, classical '
          'literature, and modern intellectual discourse.',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: Colors.white.withValues(alpha: 0.65)),
        ),
      ],
    );
  }
}

class _SearchFilterBar extends StatelessWidget {
  const _SearchFilterBar();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stack = constraints.maxWidth < 800;
        if (stack) {
          return const Column(
            children: [
              _SearchField(),
              SizedBox(height: 12),
              _RefineButton(),
            ],
          );
        }
        return const Row(
          children: [
            Expanded(child: _SearchField()),
            SizedBox(width: 16),
            _RefineButton(),
          ],
        );
      },
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search by title, author, or ISBN...',
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
        filled: true,
        fillColor: const Color(0xFF0A0F12),
        prefixIcon: Icon(Icons.search, color: Colors.white.withValues(alpha: 0.6)),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}

class _RefineButton extends StatelessWidget {
  const _RefineButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        backgroundColor: const Color(0xFF1B2024),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: const Icon(Icons.tune, size: 18),
      label: const Text(
        'REFINE COLLECTION',
        style: TextStyle(letterSpacing: 1.1, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}

class _FilterSidebar extends StatelessWidget {
  const _FilterSidebar();

  @override
  Widget build(BuildContext context) {
    const categories = ['Philosophy', 'History', 'Fiction', 'Science', 'Art'];
    return SizedBox(
      width: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FilterTitle('Availability'),
          const SizedBox(height: 10),
          _CheckItem(label: 'Available Now'),
          _CheckItem(label: 'Waitlist Only'),
          const SizedBox(height: 20),
          _FilterTitle('Categories'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: categories
                .map(
                  (category) => Chip(
                    label: Text(category),
                    backgroundColor: const Color(0xFF1B2024),
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
                    labelStyle: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          _FilterTitle('Publication Era'),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: 'All Eras',
            items: const [
              DropdownMenuItem(value: 'All Eras', child: Text('All Eras')),
              DropdownMenuItem(
                value: 'Pre-18th Century',
                child: Text('Pre-18th Century'),
              ),
              DropdownMenuItem(value: '19th Century', child: Text('19th Century')),
              DropdownMenuItem(
                value: 'Modern Classics',
                child: Text('Modern Classics'),
              ),
              DropdownMenuItem(value: 'Contemporary', child: Text('Contemporary')),
            ],
            onChanged: (_) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF1B2024),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTitle extends StatelessWidget {
  const _FilterTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        color: AppColors.primary,
        letterSpacing: 1.2,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
    );
  }
}

class _CheckItem extends StatelessWidget {
  const _CheckItem({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: false,
          onChanged: (_) {},
          side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
          activeColor: AppColors.primary,
        ),
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.85))),
      ],
    );
  }
}

class _BookGridSection extends StatelessWidget {
  const _BookGridSection();

  @override
  Widget build(BuildContext context) {
    const books = [
      _CatalogBook(
        title: 'The Echo of Antiquity',
        author: 'Julian Thorne',
        actionLabel: 'Reserve',
        available: true,
        rating: 4,
        imageUrl:
            'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=900',
      ),
      _CatalogBook(
        title: 'Silence in the Archive',
        author: 'Elena Rossi',
        actionLabel: 'Join List',
        available: false,
        rating: 5,
        imageUrl:
            'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=900',
      ),
      _CatalogBook(
        title: 'The Last Scribe',
        author: 'Marcus Aurelius II',
        actionLabel: 'Reserve',
        available: true,
        rating: 3,
        imageUrl:
            'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?w=900',
      ),
      _CatalogBook(
        title: 'Tonal Theory',
        author: 'Sarah Jenkins',
        actionLabel: 'Reserve',
        available: true,
        rating: 4,
        imageUrl:
            'https://images.unsplash.com/photo-1513001900722-370f803f498d?w=900',
      ),
      _CatalogBook(
        title: 'Cognitive Flow',
        author: 'Dr. Arthur Vance',
        actionLabel: 'Join List',
        available: false,
        rating: 5,
        imageUrl:
            'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=900',
      ),
      _CatalogBook(
        title: 'The Midnight Library',
        author: 'Isabelle Gray',
        actionLabel: 'Reserve',
        available: true,
        rating: 4,
        imageUrl:
            'https://images.unsplash.com/photo-1531988042231-d39a9cc12a9a?w=900',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 1;
        if (constraints.maxWidth >= 1200) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth >= 640) {
          crossAxisCount = 2;
        }
        return Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: books.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.53,
              ),
              itemBuilder: (_, index) => _CatalogBookCard(book: books[index]),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _PagerButton(icon: Icons.chevron_left, onTap: () {}),
                const SizedBox(width: 10),
                const Text(
                  'Page 1 of 12',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 10),
                _PagerButton(icon: Icons.chevron_right, onTap: () {}),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _CatalogBookCard extends StatelessWidget {
  const _CatalogBookCard({required this.book});

  final _CatalogBook book;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(book.imageUrl, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: book.available ? AppColors.primary : AppColors.tertiary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        book.available ? 'AVAILABLE' : 'WAITLIST',
                        style: const TextStyle(
                          color: Color(0xFF001E2C),
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 3),
          Text(book.author, style: TextStyle(color: Colors.white.withValues(alpha: 0.65))),
          const Spacer(),
          Row(
            children: [
              for (int i = 1; i <= 5; i++)
                Icon(
                  Icons.star,
                  size: 16,
                  color: i <= book.rating
                      ? AppColors.primary
                      : Colors.white.withValues(alpha: 0.35),
                ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(foregroundColor: AppColors.primary),
                child: Text(
                  book.actionLabel.toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PagerButton extends StatelessWidget {
  const _PagerButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Icon(icon, color: Colors.white.withValues(alpha: 0.75)),
      ),
    );
  }
}

class _CatalogBook {
  const _CatalogBook({
    required this.title,
    required this.author,
    required this.actionLabel,
    required this.available,
    required this.rating,
    required this.imageUrl,
  });

  final String title;
  final String author;
  final String actionLabel;
  final bool available;
  final int rating;
  final String imageUrl;
}