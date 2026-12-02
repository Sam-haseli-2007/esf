import 'package:esf/features/charter/domain/models/charter_models.dart';
import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';
import 'package:esf/features/disciplinary/domain/repositories/disciplinary_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class MockDisciplinaryRepository implements DisciplinaryRepository {
  final List<DisciplinaryCaseReport> _reports = [];

  static final DisciplinaryOverviewData _overview = DisciplinaryOverviewData(
    members: const [
      DisciplinaryMember(
        id: 'dm_1',
        fullName: 'دکتر محمدرضا صفوی',
        roleTitle: 'رییس کمیته انضباطی مجمع',
        bio:
            'حقوقدان و داور باسابقه مسابقات کبوتران مسافتی؛ مسئول بررسی اعتراضات و صدور آرای انضباطی.',
        isChair: true,
      ),
      DisciplinaryMember(
        id: 'dm_2',
        fullName: 'اصغر رحیمی',
        roleTitle: 'عضو ارشد و ناظر فنی',
        bio:
            'دارای بیش از ۱۵ سال سابقه داوری و بازرسی پلاک و ساعت‌زنی در مسابقات مجمع اصفهان.',
      ),
      DisciplinaryMember(
        id: 'dm_3',
        fullName: 'کامران امینی',
        roleTitle: 'دبیر و عضو کمیته',
        bio:
            'مسئول ثبت گزارش‌ها، جمع‌آوری مستندات و ابلاغ بیانیه‌های رسمی کمیته انضباطی.',
      ),
    ],
    decisions: const [
      DisciplinaryDecision(
        id: 'dec_1',
        title: 'بیانیه شماره ۱۲: الزام به رعایت اصول اخلاقی در مسابقات و مزایده‌ها',
        type: DisciplinaryDecisionType.statement,
        dateLabel: '۱۴۰۵/۰۲/۲۴',
        targetReference: 'عموم مربیان و کلوپ‌ها',
        summary:
            'تاکید بر احترام متقابل، پرهیز از حاشیه‌سازی در گروه‌ها و رعایت دقیق زمان‌بندی ثبت نتایج.',
        fullText:
            'کمیته انضباطی مجمع کبوتران مسافتی اصفهان ضمن قدردانی از همراهی مربیان خوش‌نام، اعلام می‌دارد هرگونه تخلف در ثبت زمان، دستکاری اطلاعات یا رفتار غیرورزشی پس از بررسی مستندات توسط سودو مشمول مقررات انضباطی خواهد بود.',
      ),
      DisciplinaryDecision(
        id: 'dec_2',
        title: 'رای انضباطی مربوط به تاخیر در تحویل لیست پرندگان',
        type: DisciplinaryDecisionType.ruling,
        dateLabel: '۱۴۰۵/۰۲/۱۰',
        targetReference: 'پلاک IR-2025-4410928',
        summary:
            'ثبت اخطار رسمی و کسر امتیاز مسابقه هفتگی به دلیل عدم ارائه به موقع اطلاعات پلاک.',
        fullText:
            'پس از بررسی گزارش داوران و استماع توضیحات، کمیته انضباطی ضمن تایید گزارش، رای مربوطه را جهت اجرا و ثبت نهایی به پنل مدیریت سودو ارجاع داد.',
      ),
    ],
    charterAudio: const CharterAudioTrack(
      id: 'disc_audio_1',
      title: 'ویس توضیح اساس‌نامه کمیته انضباطی و روند رسیدگی',
      speakerName: 'رییس کمیته انضباطی مجمع اصفهان',
      durationLabel: '۰۳:۵۰',
      durationSeconds: 230,
      audioUrl: 'https://example.com/esf_disciplinary_charter.mp3',
      summary:
          'شرح نحوه ثبت موارد انضباطی، مهلت بررسی، حقوق طرفین و قوانین تخلفات.',
    ),
    charterArticles: const [
      CharterArticle(
        id: 'da_1',
        chapterTitle: 'اساس‌نامه انضباطی — بخش اول',
        articleNumber: 1,
        title: 'مرجع رسیدگی و تایید نهایی',
        body:
            'موارد انضباطی توسط کاربران احراز هویت‌شده ثبت می‌شوند و بررسی، اعمال رای، ویرایش یا حذف تصمیمات و بیانیه‌ها صرفاً با مدیریت سودو انجام می‌گیرد.',
      ),
      CharterArticle(
        id: 'da_2',
        chapterTitle: 'اساس‌نامه انضباطی — بخش دوم',
        articleNumber: 2,
        title: 'تخلفات مربوط به پلاک، مسابقه و مزایده',
        body:
            'هرگونه مغایرت عمدی در پلاک کبوتر، عدم پایبندی به تعهدات مزایده یا تخلف از آیین‌نامه رهاسازی و ثبت زمان مشمول رسیدگی کمیته انضباطی است.',
      ),
      CharterArticle(
        id: 'da_3',
        chapterTitle: 'اساس‌نامه انضباطی — بخش سوم',
        articleNumber: 3,
        title: 'شفافیت و اطلاع‌رسانی عمومی',
        body:
            'بیانیه‌های عمومی و آرای تاییدشده کمیته انضباطی برای اطلاع و آگاهی تمام اعضای مجمع، مربیان و کاربران در همین بخش منتشر می‌شوند.',
      ),
    ],
  );

  @override
  Future<DisciplinaryOverviewData> getOverview() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _overview;
  }

  @override
  Future<List<DisciplinaryCaseReport>> getSubmittedReports(
    String reporterId,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _reports.where((r) => r.reporterId == reporterId).toList();
  }

  @override
  Future<DisciplinaryCaseReport> submitCaseReport({
    required InquiryActor reporter,
    required NewDisciplinaryCaseInput input,
  }) async {
    if (!DisciplinaryActorExtension.canReportCase(reporter)) {
      throw StateError('کاربر مهمان مجاز به ثبت مورد انضباطی نیست.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
    final created = DisciplinaryCaseReport(
      id: 'disc_rep_${DateTime.now().millisecondsSinceEpoch}',
      subjectTitle: input.subjectTitle.trim(),
      involvedParty: input.involvedParty.trim(),
      description: input.description.trim(),
      plateCode: input.plateCode?.trim().isEmpty == true
          ? null
          : input.plateCode?.trim().toUpperCase(),
      evidenceNote: input.evidenceNote?.trim().isEmpty == true
          ? null
          : input.evidenceNote?.trim(),
      createdAt: DateTime.now(),
      reporterId: reporter.id,
      reporterName: reporter.fullName,
    );

    _reports.insert(0, created);
    return created;
  }
}