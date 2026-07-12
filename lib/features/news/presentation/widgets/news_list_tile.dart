import 'package:flutter/material.dart';
import 'package:newsapp/features/news/data/models/news.dart';
import 'package:newsapp/core/utils/time_formatter.dart';

/// Displays a single news article as a row with image, headline,
/// source, and relative timestamp.
class NewsListTile extends StatelessWidget {
  const NewsListTile({
    super.key,
    required this.news,
    required this.onTap,
    required this.onMoreTap,
  });

  final News news;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (news.image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  news.image!,
                  width: 90,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(
                    width: 90,
                    height: 100,
                    child: Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
            const SizedBox(width: 10),
            InkWell(
              onTap: onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 1.6,
                    child: Text(
                      news.headline ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: 'SourceSanPro',
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'Source: ${news.source ?? 'Unknown'}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Roboto',
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  if (news.time != null)
                    Text(
                      formatRelativeTime(news.time!),
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Roboto',
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                ],
              ),
            ),
            InkWell(
              onTap: onMoreTap,
              child: const Icon(Icons.more_vert_outlined),
            ),
          ],
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
