class ConversationModel {
  final String id;
  final String userId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String language;
  final String? rollingSummary;
  final Map<String, dynamic>? userProfile;
  final List<Map<String, dynamic>>? lastExchanges;

  const ConversationModel({
    required this.id,
    required this.userId,
    required this.startedAt,
    this.endedAt,
    required this.language,
    this.rollingSummary,
    this.userProfile,
    this.lastExchanges,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      startedAt: DateTime.parse(json['started_at'] as String),
      endedAt: json['ended_at'] != null 
          ? DateTime.parse(json['ended_at'] as String) 
          : null,
      language: json['language'] as String,
      rollingSummary: json['rolling_summary'] as String?,
      userProfile: json['user_profile'] as Map<String, dynamic>?,
      lastExchanges: json['last_exchanges'] != null 
          ? List<Map<String, dynamic>>.from(json['last_exchanges'] as List)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'started_at': startedAt.toIso8601String(),
      'ended_at': endedAt?.toIso8601String(),
      'language': language,
      'rolling_summary': rollingSummary,
      'user_profile': userProfile,
      'last_exchanges': lastExchanges,
    };
  }

  ConversationModel copyWith({
    String? id,
    String? userId,
    DateTime? startedAt,
    DateTime? endedAt,
    String? language,
    String? rollingSummary,
    Map<String, dynamic>? userProfile,
    List<Map<String, dynamic>>? lastExchanges,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      language: language ?? this.language,
      rollingSummary: rollingSummary ?? this.rollingSummary,
      userProfile: userProfile ?? this.userProfile,
      lastExchanges: lastExchanges ?? this.lastExchanges,
    );
  }

  @override
  String toString() {
    return 'ConversationModel(id: $id, userId: $userId, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConversationModel &&
        other.id == id &&
        other.userId == userId &&
        other.language == language;
  }

  @override
  int get hashCode {
    return id.hashCode ^ userId.hashCode ^ language.hashCode;
  }
}

