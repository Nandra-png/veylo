import 'package:get/get.dart';

import '../models/scan_report.dart';
import 'storage_service.dart';

class HistoryService extends GetxService {
  HistoryService(this._storage);

  static const _key = 'scan_history';
  static const _limit = 40;

  final StorageService _storage;
  final reports = <ScanReport>[].obs;

  Future<HistoryService> init() async {
    final stored = _storage.readJsonList(_key);
    reports.assignAll(stored.map(ScanReport.fromJson).toList());
    return this;
  }

  List<ScanReport> get recent => reports.take(3).toList();

  Future<void> add(ScanReport report) async {
    reports.removeWhere((item) => item.target == report.target);
    reports.insert(0, report);
    if (reports.length > _limit) reports.removeRange(_limit, reports.length);
    await _persist();
  }

  Future<void> remove(String id) async {
    reports.removeWhere((item) => item.id == id);
    await _persist();
  }

  Future<void> clear() async {
    reports.clear();
    await _storage.remove(_key);
  }

  Future<void> _persist() => _storage.writeJsonList(
        _key,
        reports.map((item) => item.toJson()).toList(),
      );
}
