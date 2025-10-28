import 'package:equatable/equatable.dart';

class CardEntity extends Equatable {
  final String? name;
  final String? email;
  final String? phone;
  final String? rawText;
  final String? imagePath;

  const CardEntity({
    this.name,
    this.email,
    this.phone,
    this.rawText,
    this.imagePath,
  });

  @override
  List<Object?> get props => [name, email, phone, rawText, imagePath];
}
