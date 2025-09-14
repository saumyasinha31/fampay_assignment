import 'package:fampay_assignment/network/api_service.dart';
import 'package:flutter/material.dart';
import '../models/card_group_api_response.dart';
import '../utils/card_storage_service.dart';
import 'package:get/get.dart';

class FampayController extends GetxController {
  var isLoading = true.obs;
  var groups = <HcGroup>[].obs;

  final _apiService = FampayApiService();

  @override
  void onInit() {
    super.onInit();
    _handleRemindedCards();
    fetchGroups();
  }

  Future<void> _handleRemindedCards() async {
    try {
      final remindedCards = await CardStorageService.getRemindedCards();
      for (final cardId in remindedCards) {
        await CardStorageService.removeFromReminded(cardId);
      }
    } catch (e) {
      debugPrint("Error handling reminded cards: $e");
    }
  }

  Future<void> fetchGroups() async {
    try {
      isLoading.value = true;
      final data = await _apiService.fetchHcGroups();
      groups.assignAll(data);
    } catch (e) {
      groups.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
