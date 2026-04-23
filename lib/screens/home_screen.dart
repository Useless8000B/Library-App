import 'package:flutter/material.dart';
import 'package:library_app/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WelcomeSection(textTheme: textTheme),
            const SizedBox(height: 28),
            _SectionHeader(
              title: 'Currently Reading',
              actionText: 'VIEW ALL',
              onTap: () {},
            ),
            const SizedBox(height: 14),
            const _CurrentlyReadingList(),
            const SizedBox(height: 28),
            _SectionHeader(title: 'Recommended for You', onTap: () {}),
            const SizedBox(height: 14),
            const _RecommendationsList(),
            const SizedBox(height: 28),
            _SectionHeader(title: 'Explore Genres', onTap: () {}),
            const SizedBox(height: 14),
            const _GenreGrid(),
          ],
        ),
      ),
    );
  }
}

class _WelcomeSection extends StatelessWidget {
  const _WelcomeSection({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WELCOME BACK',
          style: textTheme.labelMedium?.copyWith(
            letterSpacing: 1.5,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Good morning, Julian',
          style: textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search by title, author, or ISBN...',
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
            filled: true,
            fillColor: const Color(0xFF171C20),
            prefixIcon: Icon(Icons.search, color: Colors.white.withValues(alpha: 0.6)),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.onTap,
    this.actionText,
  });

  final String title;
  final String? actionText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasAction = actionText != null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        if (hasAction)
          TextButton.icon(
            onPressed: onTap,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            icon: const Icon(Icons.chevron_right, size: 18),
            label: Text(
              actionText ?? '',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
      ],
    );
  }
}

class _CurrentlyReadingList extends StatelessWidget {
  const _CurrentlyReadingList();

  @override
  Widget build(BuildContext context) {
    const books = [
      _ReadingBook(
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        progressLabel: '68% Complete',
        pagesLabel: '122/180 pgs',
        progressValue: 0.68,
        imageUrl:
            'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=900',
      ),
      _ReadingBook(
        title: 'Meditations',
        author: 'Marcus Aurelius',
        progressLabel: '12% Complete',
        pagesLabel: '30/250 pgs',
        progressValue: 0.12,
        imageUrl:
            'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=900',
      ),
    ];

    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, index) => _ReadingCard(book: books[index]),
      ),
    );
  }
}

class _ReadingCard extends StatelessWidget {
  const _ReadingCard({required this.book});

  final _ReadingBook book;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              book.imageUrl,
              width: 92,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  book.author,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        book.progressLabel,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      book.pagesLabel,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 6,
                    value: book.progressValue,
                    backgroundColor: Colors.white.withValues(alpha: 0.15),
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationsList extends StatelessWidget {
  const _RecommendationsList();

  @override
  Widget build(BuildContext context) {
    const items = [
      _SimpleBook(
        title: 'Moby Dick',
        author: 'Herman Melville',
        imageUrl:
            'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=900',
      ),
      _SimpleBook(
        title: 'Crime and Punishment',
        author: 'Fyodor Dostoevsky',
        imageUrl:
            'https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=900',
      ),
      _SimpleBook(
        title: 'Ulysses',
        author: 'James Joyce',
        imageUrl:
            'https://images.unsplash.com/photo-1491841573634-28140fc7ced7?w=900',
      ),
      _SimpleBook(
        title: 'The Odyssey',
        author: 'Homer',
        imageUrl:
            'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=900',
      ),
      _SimpleBook(
        title: 'Wuthering Heights',
        author: 'Emily Bronte',
        imageUrl:
            'https://images.unsplash.com/photo-1515098506762-79e1384e9d8e?w=900',
      ),
    ];

    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, index) => _RecommendationCard(book: items[index]),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.book});

  final _SimpleBook book;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(book.imageUrl, fit: BoxFit.cover, width: double.infinity),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
          Text(
            book.author.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 11,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _GenreGrid extends StatelessWidget {
  const _GenreGrid();

  @override
  Widget build(BuildContext context) {
    const genres = <Map<String, dynamic>>[
      {'name': 'History', 'icon': Icons.history},
      {'name': 'Science', 'icon': Icons.science},
      {'name': 'Fiction', 'icon': Icons.castle},
      {'name': 'Philosophy', 'icon': Icons.psychology},
      {'name': 'Poetry', 'icon': Icons.auto_stories},
      {'name': 'Technology', 'icon': Icons.biotech},
      {'name': 'Arts', 'icon': Icons.palette},
      {'name': 'More', 'icon': Icons.grid_view},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: genres.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.6,
      ),
      itemBuilder: (_, index) {
        final item = genres[index];
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            gradient: const LinearGradient(
              colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item['icon'] as IconData, color: AppColors.primary),
              const SizedBox(height: 6),
              Text(
                (item['name'] as String).toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.8),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ReadingBook {
  const _ReadingBook({
    required this.title,
    required this.author,
    required this.progressLabel,
    required this.pagesLabel,
    required this.progressValue,
    required this.imageUrl,
  });

  final String title;
  final String author;
  final String progressLabel;
  final String pagesLabel;
  final double progressValue;
  final String imageUrl;
}

class _SimpleBook {
  const _SimpleBook({
    required this.title,
    required this.author,
    required this.imageUrl,
  });

  final String title;
  final String author;
  final String imageUrl;
}