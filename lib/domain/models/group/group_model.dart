import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_model.freezed.dart';

@freezed
abstract class GroupModel with _$GroupModel {
  const factory GroupModel({
    required String id,
    required String name,
    String? description,
    required List<String> users,
  }) = _GroupModel;
}
