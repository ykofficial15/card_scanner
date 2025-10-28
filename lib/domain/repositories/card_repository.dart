import '../entities/card_entity.dart';

abstract class CardRepository {
  Future<List<CardEntity>> getSavedCards();
  Future<void> saveCard(CardEntity card);
  Future<CardEntity> extractText(String imagePath);
}
