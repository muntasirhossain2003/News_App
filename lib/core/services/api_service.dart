import 'package:dio/dio.dart';

import '../models/story_model.dart';
import 'database_service.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://hacker-news.firebaseio.com/v0'),
  );
  final _dbService = DatabaseService.instance;

  Future<List<Story>> fetchStories(String type) async {
    try {
      // Fetch from API - Fixed URL format
      final response = await _dio.get('/${type}.json');
      List<int> storyIds = List<int>.from(response.data);
      List<Story> stories = [];

      for (var id in storyIds.take(30)) {
        try {
          final storyResponse = await _dio.get('/item/$id.json');
          final story = Story.fromJson(storyResponse.data);
          stories.add(story);

          // Save to local storage
          await _dbService.saveStory(story.toJson());
        } catch (e) {
          print('Error fetching story $id: $e');
        }
      }

      return stories;
    } catch (e) {
      print('Error fetching stories: $e');
      // If API fails, try to get from cache
      final cachedStories = await _dbService.getStoriesByType(type);
      if (cachedStories.isNotEmpty) {
        return cachedStories.map((json) => Story.fromJson(json)).toList();
      }
      rethrow;
    }
  }

  Future<Story> fetchStory(int id) async {
    try {
      // Fetch from API
      final response = await _dio.get('/item/$id.json');
      final story = Story.fromJson(response.data);

      // Save to local storage
      await _dbService.saveStory(story.toJson());

      return story;
    } catch (e) {
      print('Error fetching story $id: $e');
      // Try cache if API fails
      final cached = await _dbService.getStory(id);
      if (cached != null) {
        return Story.fromJson(cached);
      }
      rethrow;
    }
  }

  Future<List<Comment>> fetchComments(List<int> commentIds) async {
    List<Comment> comments = [];

    for (var id in commentIds.take(10)) {
      try {
        final response = await _dio.get('/item/$id.json');
        if (response.data != null &&
            response.data['deleted'] != true &&
            response.data['text'] != null) {
          final comment = Comment.fromJson(response.data);
          comments.add(comment);

          // Save to local storage
          await _dbService.saveComment(comment.toJson());
        }
      } catch (e) {
        print('Error fetching comment $id: $e');
      }
    }

    return comments;
  }
}
