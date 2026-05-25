import 'package:flutter/material.dart';
import 'package:tecnar_tok/domain/entities/video_post.dart';
import 'package:tecnar_tok/infraestructure/local_video_model.dart';
import 'package:tecnar_tok/shared/data/local_video_post.dart';


class DiscoverProvider extends ChangeNotifier {
  bool initialLoading = true;
  List<VideoPost> videos = [];


  Future<void> loadNextPage() async {
    // await Future.delayed( const Duration(seconds: 2) );
    final List<VideoPost> newVideos = videoPosts.map((video) => LocalVideoModel.fromJson(video).toVideoPostEntity())
        .toList();
    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}