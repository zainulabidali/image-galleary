import 'package:hive/hive.dart';

part 'image_model.g.dart';

@HiveType(typeId: 0)
class ImageModel extends HiveObject {
  @HiveField(0)
  late String path;

  @HiveField(1)
  late String name;

  ImageModel({required this.path, required this.name});
}