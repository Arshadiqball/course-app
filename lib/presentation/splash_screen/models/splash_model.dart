import '../../../core/app_export.dart';

/// This class is used in the [SplashScreen] screen.

// ignore_for_file: must_be_immutable
class SplashModel extends Equatable {
  SplashModel({this.id}) {
    id = id ?? "";
  }

  String? id;

  SplashModel copyWith({
    String? id,
  }) {
    return SplashModel(
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [id];
}
