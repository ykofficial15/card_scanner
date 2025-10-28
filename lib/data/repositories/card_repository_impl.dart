import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/repositories/card_repository.dart';
import '../models/card_model.dart';
import '../datasources/local_datasource.dart';

class CardRepositoryImpl implements CardRepository {
  final LocalDataSource localDataSource;

  CardRepositoryImpl(this.localDataSource);

  @override
  Future<List<CardEntity>> getSavedCards() => localDataSource.getCards();

  @override
  Future<void> saveCard(CardEntity card) async => localDataSource.saveCard(
    CardModel(
      name: card.name,
      email: card.email,
      phone: card.phone,
      rawText: card.rawText,
      imagePath: card.imagePath,
    ),
  );

  @override
  Future<CardEntity> extractText(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    final result = await recognizer.processImage(inputImage);
    await recognizer.close();

    final text = result.text;
    return _parseText(text, imagePath);
  }

  CardEntity _parseText(String raw, String imagePath) {
    final emailReg = RegExp(r'[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\\.[a-zA-Z0-9-.]+');
    final phoneReg = RegExp(
      r'((?:\\+?\\d{1,3}[\\s-]?)?(?:\\d{2,4}[\\s-]?){2,4}\\d{2,4})',
    );

    String email = emailReg.firstMatch(raw)?.group(0) ?? '';
    String phone = phoneReg.firstMatch(raw)?.group(0) ?? '';
    String name = raw
        .split('\n')
        .firstWhere(
          (line) => !line.contains('@') && !phoneReg.hasMatch(line),
          orElse: () => '',
        );

    return CardModel(
      name: name,
      email: email,
      phone: phone,
      rawText: raw,
      imagePath: imagePath,
    );
  }
}
