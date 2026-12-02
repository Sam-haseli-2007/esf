import 'package:esf/features/charter/domain/models/charter_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

enum DisciplinaryDecisionType {
  statement('بیانیه رسمی'),
  warning('تذکر کتبی'),
  suspension('محرومیت موقت'),
  ruling('رای انضباطی');

  const DisciplinaryDecisionType(this.label);
  final String label;
}

class DisciplinaryMember {
  const DisciplinaryMember({
    required this.id,
    required this.fullName,
    required this.roleTitle,
    required this.bio,
    this.avatarUrl,
    this.isChair = false,
  });

  final String id;
  final String fullName;
  final String roleTitle;
  final String bio;
  final String? avatarUrl;
  final bool isChair;
}

class DisciplinaryDecision {
  const DisciplinaryDecision({
    required this.id,
    required this.title,
    required this.type,
    required this.dateLabel,
    required this.summary,
    required this.fullText,
    this.targetReference,
  });

  final String id;
  final String title;
  final DisciplinaryDecisionType type;
  final String dateLabel;
  final String summary;
  final String fullText;
  final String? targetReference;
}

class DisciplinaryCaseReport {
  const DisciplinaryCaseReport({
    required this.id,
    required this.subjectTitle,
    required this.involvedParty,
    required this.description,
    required this.createdAt,
    required this.reporterId,
    required this.reporterName,
    this.plateCode,
    this.evidenceNote,
  });

  final String id;
  final String subjectTitle;
  final String involvedParty;
  final String description;
  final DateTime createdAt;
  final String reporterId;
  final String reporterName;
  final String? plateCode;
  final String? evidenceNote;

  Map<String, dynamic> toMap() {
    return {
      'subject_title': subjectTitle,
      'involved_party': involvedParty,
      'description': description,
      'plate_code': plateCode,
      'evidence_note': evidenceNote,
      'reporter_id': reporterId,
      'reporter_name': reporterName,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class NewDisciplinaryCaseInput {
  const NewDisciplinaryCaseInput({
    required this.subjectTitle,
    required this.involvedParty,
    required this.description,
    this.plateCode,
    this.evidenceNote,
  });

  final String subjectTitle;
  final String involvedParty;
  final String description;
  final String? plateCode;
  final String? evidenceNote;
}

class DisciplinaryOverviewData {
  const DisciplinaryOverviewData({
    required this.members,
    required this.decisions,
    required this.charterArticles,
    required this.charterAudio,
  });

  final List<DisciplinaryMember> members;
  final List<DisciplinaryDecision> decisions;
  final List<CharterArticle> charterArticles;
  final CharterAudioTrack charterAudio;
}

class DisciplinaryActorExtension {
  static bool canReportCase(InquiryActor actor) => actor.role != AppUserRole.guest;
}