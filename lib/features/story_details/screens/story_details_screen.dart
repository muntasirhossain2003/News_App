import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers/story_provider.dart';

class StoryDetailsScreen extends ConsumerWidget {
  final int storyId;
  final String previousRoute;

  const StoryDetailsScreen({
    super.key,
    required this.storyId,
    this.previousRoute = '/top',
  });

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storyAsync = ref.watch(storyDetailsProvider(storyId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Story Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(previousRoute),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: storyAsync.when(
        data: (story) {
          final commentsAsync = story.kids != null && story.kids!.isNotEmpty
              ? ref.watch(commentsProvider(story.kids!))
              : null;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.person, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'By ${story.by}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat.yMMMd().format(
                        DateTime.fromMillisecondsSinceEpoch(story.time * 1000),
                      ),
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                if (story.score != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.arrow_upward, size: 16, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        '${story.score} points',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
                const Divider(height: 32),
                if (story.text != null && story.text!.isNotEmpty) ...[
                  Text(
                    'Content',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Html(
                        data: story.text!,
                        style: {
                          "body": Style(
                            fontSize: FontSize(16),
                            lineHeight: LineHeight(1.6),
                            margin: Margins.zero,
                          ),
                          "p": Style(margin: Margins.only(bottom: 12)),
                          "a": Style(
                            color: Colors.blue,
                            textDecoration: TextDecoration.underline,
                          ),
                        },
                        onLinkTap: (url, attributes, element) {
                          if (url != null) _launchURL(url);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ] else ...[
                  Card(
                    color: Colors.grey[100],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.grey[600]),
                          const SizedBox(width: 8),
                          Text(
                            'No text content available',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (story.url != null) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(story.url!),
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Read Full Article'),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (story.kids != null && story.kids!.isNotEmpty) ...[
                  Row(
                    children: [
                      Text(
                        'Comments',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${story.kids!.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (commentsAsync != null)
                    commentsAsync.when(
                      data: (comments) {
                        if (comments.isEmpty) {
                          return Card(
                            color: Colors.grey[100],
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'No comments available',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          );
                        }
                        return Column(
                          children: comments.map((comment) {
                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              elevation: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 12,
                                          backgroundColor: Colors.orange[100],
                                          child: Icon(
                                            Icons.person,
                                            size: 14,
                                            color: Colors.orange[700],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          comment.by,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          DateFormat.yMMMd().format(
                                            DateTime.fromMillisecondsSinceEpoch(
                                              comment.time * 1000,
                                            ),
                                          ),
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (comment.text != null) ...[
                                      const SizedBox(height: 12),
                                      Html(
                                        data: comment.text!,
                                        style: {
                                          "body": Style(
                                            fontSize: FontSize(14),
                                            lineHeight: LineHeight(1.5),
                                            margin: Margins.zero,
                                          ),
                                          "p": Style(
                                            margin: Margins.only(bottom: 8),
                                          ),
                                          "a": Style(
                                            color: Colors.blue,
                                            textDecoration:
                                                TextDecoration.underline,
                                          ),
                                        },
                                        onLinkTap: (url, attributes, element) {
                                          if (url != null) _launchURL(url);
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      error: (error, stack) => Card(
                        color: Colors.red[50],
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            'Error loading comments: $error',
                            style: TextStyle(color: Colors.red[700]),
                          ),
                        ),
                      ),
                    ),
                ] else ...[
                  Card(
                    color: Colors.grey[100],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(Icons.comment_outlined, color: Colors.grey[600]),
                          const SizedBox(width: 8),
                          Text(
                            'No comments yet',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: Colors.red[300]),
                const SizedBox(height: 16),
                Text(
                  'Error loading story',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '$error',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
