import 'dart:io';
import 'package:camera_gallery_app/models/image_model.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';

class GalleryProvider with ChangeNotifier {
  final ImagePicker _picker = ImagePicker();
  final _hiveBox = Hive.box<ImageModel>('gallery_images');
  XFile? _selectedImage;

  XFile? get selectedImage => _selectedImage;
  List<ImageModel> get savedImages => _hiveBox.values.toList();

  // lib/providers/gallery_provider.dart
  
Future<void> pickMultipleImagesFromGallery() async {
  try {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      // Logic to handle multiple selected images
      // E.g., add them to a temporary list or save them directly
      Fluttertoast.showToast(msg: "${images.length} images selected.");
    }
  } catch (e) {
    Fluttertoast.showToast(msg: "Failed to pick images from gallery.");
  }
}


  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _selectedImage = image;
        notifyListeners();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to pick image from gallery.");
    }
  }

  Future<void> takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        _selectedImage = photo;
        notifyListeners();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to take photo.");
    }
  }

  Future<void> saveImage() async {
    if (_selectedImage == null) {
      Fluttertoast.showToast(msg: "No image selected to save.");
      return;
    }

    // Request storage permission
    var status = await Permission.storage.request();
    if (status.isDenied) {
      Fluttertoast.showToast(msg: "Storage permission is required to save image.");
      return;
    }

    try {
      final appDir = await getApplicationDocumentsDirectory();
      final localPath = '${appDir.path}/app_images';
      final savedDir = Directory(localPath);

      if (!await savedDir.exists()) {
        await savedDir.create(recursive: true);
      }

      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final newPath = '${savedDir.path}/$fileName';
      final File imageFile = File(_selectedImage!.path);
      await imageFile.copy(newPath);

      final newImage = ImageModel(path: newPath, name: fileName);
      await _hiveBox.add(newImage);
      _selectedImage = null; // Clear the selected image after saving
      notifyListeners();
      Fluttertoast.showToast(msg: "Image saved successfully!");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to save image: $e");
    }
  }

  Future<void> deleteImage(ImageModel image) async {
    try {
      final file = File(image.path);
      if (await file.exists()) {
        await file.delete();
      }
      await image.delete();
      notifyListeners();
      Fluttertoast.showToast(msg: "Image deleted successfully!");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to delete image: $e");
    }
  }
}