import 'package:card_scanner/domain/entities/card_entity.dart';

abstract class CardEvent {}

class CaptureImageEvent extends CardEvent {}

class ProcessImageEvent extends CardEvent {
  final String imagePath;
  ProcessImageEvent(this.imagePath);
}

class SaveCardEvent extends CardEvent {
  final CardEntity card;
  SaveCardEvent(this.card);
}

class LoadSavedCardsEvent extends CardEvent {}

class ResetCardStateEvent extends CardEvent {}
