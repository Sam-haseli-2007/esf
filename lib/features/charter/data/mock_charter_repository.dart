import 'package:esf/features/charter/domain/models/charter_models.dart';
import 'package:esf/features/charter/domain/repositories/charter_repository.dart';

class MockCharterRepository implements CharterRepository {
  static const ClubCharterData _charter = ClubCharterData(
    versionLabel: 'ویرایش رسمی ۱۴۰۵',
    lastUpdatedLabel: 'به‌روزرسانی توسط مدیریت مجمع (سودو)',
    audioTrack: CharterAudioTrack(
      id: 'charter_audio_1',
      title: 'شرح صوتی مفاد اساس‌نامه مجمع و کلوپ‌ها',
      speakerName: 'دبیرخانه مجمع کبوتران مسافتی اصفهان',
      durationLabel: '۰۴:۳۵',
      durationSeconds: 275,
      audioUrl: 'https://example.com/esf_club_charter_1405.mp3',
      summary:
          'شنیدن توضیح کامل قوانین عضویت، پلاک‌گذاری استاندارد، برگزاری مسابقات و تعامل کلوپ‌ها.',
    ),
    articles: [
      CharterArticle(
        id: 'art_1',
        chapterTitle: 'فصل اول — کلیات و هویت مجمع',
        articleNumber: 1,
        title: 'هدف و ماموریت مجمع کبوتران مسافتی اصفهان',
        body:
            'مجمع کبوتران مسافتی اصفهان با هدف هماهنگی باشگاه‌ها و کلوپ‌های عضو، ارتقای سطح فنی پرورش و مسابقه‌دهی، حفظ اصالت پلاک‌ها و ایجاد شفافیت در مسابقات و مزایده‌ها فعالیت می‌کند.',
      ),
      CharterArticle(
        id: 'art_2',
        chapterTitle: 'فصل اول — کلیات و هویت مجمع',
        articleNumber: 2,
        title: 'سطوح کاربری و حاکمیت قوانین',
        body:
            'تعریف و تغییر اساس‌نامه، آیین‌نامه‌ها، زمان‌بندی مزایده‌ها و مدیریت کلان صرفاً در حیطه اختیارات سودو است. مدیران کلوپ‌ها و مربیان در چارچوب این اساس‌نامه فعالیت می‌کنند.',
      ),
      CharterArticle(
        id: 'art_3',
        chapterTitle: 'فصل دوم — پلاک‌گذاری و استعلام پرندگان',
        articleNumber: 3,
        title: 'ساختار پلاک و ثبت هویت استعلام‌گیرنده',
        body:
            'هر پرنده دارای پلاک استاندارد شامل کد کشور (معمولاً IR)، سال و عدد ۷ رقمی است. استعلام پلاک تنها برای کاربران احراز هویت‌شده مجاز است تا اطلاعات استعلام‌گیرنده در بخش «پرنده‌های پیدا شده» صاحب پرنده ثبت شود.',
      ),
      CharterArticle(
        id: 'art_4',
        chapterTitle: 'فصل سوم — کلوپ‌ها و مسابقات',
        articleNumber: 4,
        title: 'نحوه فعالیت باشگاه‌ها و ثبت نتایج',
        body:
            'هر باشگاه دارای مدیریت مشخص با نشان ستاره طلایی است و مسابقات با مبدا رهاسازی، فاصله‌ها، سرعت متوسط و گالری رسمی زیر نظر سودو منتشر می‌شوند.',
      ),
    ],
  );

  @override
  Future<ClubCharterData> getCharter() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _charter;
  }
}