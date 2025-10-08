import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/story_model.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final topStoriesProvider = FutureProvider<List<Story>>((ref) async {
  return ref.read(apiServiceProvider).fetchStories('topstories');
});

final bestStoriesProvider = FutureProvider<List<Story>>((ref) async {
  return ref.read(apiServiceProvider).fetchStories('beststories');
});

final newStoriesProvider = FutureProvider<List<Story>>((ref) async {
  return ref.read(apiServiceProvider).fetchStories('newstories');
});

final storyDetailsProvider = FutureProvider.family<Story, int>((ref, id) async {
  return ref.read(apiServiceProvider).fetchStory(id);
});

final commentsProvider = FutureProvider.family<List<Comment>, List<int>>((
  ref,
  commentIds,
) async {
  return ref.read(apiServiceProvider).fetchComments(commentIds);
});
