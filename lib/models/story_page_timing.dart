import '../features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';

class StoryPageTiming {
  final int pageIndex;
  final double audioStart;
  final double audioEnd;
  final String imageUrl;

  const StoryPageTiming({
    required this.pageIndex,
    required this.audioStart,
    required this.audioEnd,
    required this.imageUrl,
  });

  bool containsPosition(double position) {
    if (audioEnd == 0) return position >= audioStart;
    return audioStart <= position && position < audioEnd;
  }
}

class PageTimingHelper {
  static List<StoryPageTiming> buildTimings(List<Page> pages) {
    final timings = <StoryPageTiming>[];
    
    for (int i = 0; i < pages.length; i++) {
      final page = pages[i];
      final imageUrl = page.images?.ar ?? '';
      
      if (imageUrl.isEmpty) continue;
      
      final timing = page.accentTimings?.arEg;
      final audioStart = timing?.audioStart ?? 0.0;
      final audioEnd = timing?.audioEnd ?? 0.0;
      
      timings.add(StoryPageTiming(
        pageIndex: i,
        audioStart: audioStart,
        audioEnd: audioEnd,
        imageUrl: imageUrl,
      ));
    }
    
    return timings;
  }

  static int? findPageForPosition(
    List<StoryPageTiming> timings,
    double position,
  ) {
    if (timings.isEmpty) return null;
    
    StoryPageTiming? bestMatch;
    
    for (final timing in timings) {
      if (timing.containsPosition(position)) {
        if (bestMatch == null || 
            (position - timing.audioStart).abs() < 
            (position - bestMatch.audioStart).abs()) {
          bestMatch = timing;
        }
      }
    }
    
    if (bestMatch != null) return bestMatch.pageIndex;
    
    StoryPageTiming? closest;
    double closestDistance = double.infinity;
    
    for (final timing in timings) {
      final distance = (position - timing.audioStart).abs();
      if (distance < closestDistance) {
        closestDistance = distance;
        closest = timing;
      }
    }
    
    return closest?.pageIndex;
  }

  static int pageIndexToSpreadIndex(int pageIndex) {
    return pageIndex ~/ 2;
  }
}