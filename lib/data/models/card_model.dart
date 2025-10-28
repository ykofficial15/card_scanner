import '../../domain/entities/card_entity.dart';

class CardModel extends CardEntity {
  const CardModel({
    super.name,
    super.email,
    super.phone,
    super.rawText,
    super.imagePath,
  });

  factory CardModel.fromMap(Map<String, dynamic> map) => CardModel(
    name: map['name'],
    email: map['email'],
    phone: map['phone'],
    rawText: map['raw'],
    imagePath: map['imagePath'],
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'email': email,
    'phone': phone,
    'raw': rawText,
    'imagePath': imagePath,
  };
}
