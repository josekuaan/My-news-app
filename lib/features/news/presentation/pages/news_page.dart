import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/news/bloc/news_cubit.dart';
import 'package:newsapp/features/news/presentation/widgets/news_list_tile.dart';
import 'package:newsapp/features/news/presentation/widgets/bookmark_bottom_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

/// Main page that displays the news feed.
///
/// Uses [NewsCubit] to fetch and display articles.
/// Supports pull-to-refresh via [RefreshIndicator].
class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  late final NewsCubit _newsCubit;

  @override
  void initState() {
    super.initState();
    _newsCubit = NewsCubit()..getNews();
  }

  Future<void> _launchUrl(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $uri');
    }
  }

  Future<void> _refreshPage() async {
    await _newsCubit.getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'News Flash',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: 'SourceSanPro',
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xff001A6E),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshPage,
        child: BlocBuilder<NewsCubit, NewsState>(
          bloc: _newsCubit,
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is NewsLoaded) {
              final articles = state.newsResponse.news;
              if (articles.isEmpty) {
                return const _EmptyState();
              }
              return ListView.builder(
                itemCount: articles.length,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  return NewsListTile(
                    news: articles[index],
                    onTap: () => _launchUrl(articles[index].url ?? ''),
                    onMoreTap: () => BookmarkBottomSheet.show(context),
                  );
                },
              );
            }

            if (state is NewsError) {
              return _ErrorState(
                message: state.error,
                onRetry: _refreshPage,
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

/// Displayed when the news list is empty.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xffFFF3ED),
            child: Icon(Icons.article_outlined, color: Colors.black),
          ),
          SizedBox(height: 12),
          Text(
            'No news articles available',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: 'SourceSanPro',
              color: Colors.black54,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

/// Displayed when the news fetch fails. Provides a retry button.
class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'SourceSanPro',
                color: Colors.black87,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
