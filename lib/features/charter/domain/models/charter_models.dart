class CharterAudioTrack {
  const CharterAudioTrack({
    required this.id,
    required this.title,
    required this.speakerName,
    required this.durationLabel,
    required this.durationSeconds,
    required this.audioUrl,
    this.summary,
  });

  final String id;
  final String title;
  final String speakerName;
  final String durationLabel;
  final int durationSeconds;
  final String audioUrl;
  final String? summary;
}

class CharterArticle {
  const CharterArticle({
    required this.id,
    required this.chapterTitle,
    required this.articleNumber,
    required this.title,
    required this.body,
  });

  final String id;
  final String chapterTitle;
  final int articleNumber;
  final String title;
  final String body;
}

class ClubCharterData {
  const ClubCharterData({
    required this.versionLabel,
    required this.lastUpdatedLabel,
    required this.audioTrack,
    required this.articles,
  });

  final String versionLabel;
  final String lastUpdatedLabel;
  final CharterAudioTrack audioTrack;
  final List<CharterArticle> articles;
}