import '../models/pigeon_inquiry_models.dart';

abstract class InquiryRepository {
  Future<PigeonInquiryRecord?> submitInquiry({
    required ParsedPigeonPlate plate,
    required InquiryActor inquirer,
    String? locationNote,
  });

  Future<List<PigeonInquiryRecord>> getFoundBirdInquiriesForOwner(
    String ownerId,
  );
}
