import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/card_repository.dart';
import 'card_event.dart';
import 'card_state.dart';

class CardBloc extends Bloc<CardEvent, CardState> {
  final CardRepository repository;

  CardBloc(this.repository) : super(CardInitial()) {
    on<ProcessImageEvent>((event, emit) async {
      emit(CardLoading());
      try {
        final card = await repository.extractText(event.imagePath);
        emit(CardProcessed(card));
      } catch (e) {
        emit(CardError(e.toString()));
      }
    });

    on<SaveCardEvent>((event, emit) async {
      await repository.saveCard(event.card);
      final cards = await repository.getSavedCards();
      emit(CardLoaded(cards));
    });

    on<LoadSavedCardsEvent>((event, emit) async {
      emit(CardLoading());
      final cards = await repository.getSavedCards();
      emit(CardLoaded(cards));
    });

    on<ResetCardStateEvent>((event, emit) {
      emit(CardInitial());
    });
  }
}
