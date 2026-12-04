import 'package:get/get.dart';

import 'storage_service.dart';

class SettingsService extends GetxService {
  SettingsService(this._storage);

  final StorageService _storage;

  final onboardingDone = false.obs;
  final clipboardWatch = true.obs;
  final linkProtection = true.obs;
  final consentGiven = false.obs;

  Future<SettingsService> init() async {
    onboardingDone.value = _storage.readBool('onboarding_done');
    clipboardWatch.value = _storage.readBool('clipboard_watch', fallback: true);
    linkProtection.value = _storage.readBool('link_protection', fallback: true);
    consentGiven.value = _storage.readBool('consent_given', fallback: false);
    return this;
  }

  Future<void> completeOnboarding() async {
    onboardingDone.value = true;
    await _storage.writeBool('onboarding_done', true);
  }

  Future<void> setClipboardWatch(bool value) async {
    clipboardWatch.value = value;
    await _storage.writeBool('clipboard_watch', value);
  }

  Future<void> setLinkProtection(bool value) async {
    linkProtection.value = value;
    await _storage.writeBool('link_protection', value);
  }

  Future<void> setConsent(bool value) async {
    consentGiven.value = value;
    await _storage.writeBool('consent_given', value);
  }

  Future<void> resetOnboarding() async {
    onboardingDone.value = false;
    await _storage.writeBool('onboarding_done', false);
  }
}
