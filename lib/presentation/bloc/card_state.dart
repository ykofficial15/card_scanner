import '../../../domain/entities/card_entity.dart';

abstract class CardState {}

class CardInitial extends CardState {}

class CardLoading extends CardState {}

class CardLoaded extends CardState {
  final List<CardEntity> cards;
  CardLoaded(this.cards);
}

class CardProcessed extends CardState {
  final CardEntity card;
  CardProcessed(this.card);
}

class CardError extends CardState {
  final String message;
  CardError(this.message);
}
