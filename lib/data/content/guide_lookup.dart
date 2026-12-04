import 'response_guides.dart';

ResponseGuide guideById(String id) {
  return responseGuides.firstWhere(
    (guide) => guide.id == id,
    orElse: () => responseGuides.first,
  );
}
