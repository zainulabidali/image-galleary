import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/image_model.dart';
import '../providers/gallery_provider.dart';

class SavedGalleryGrid extends StatelessWidget {
  final List<ImageModel> images;

  const SavedGalleryGrid({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    final galleryProvider = Provider.of<GalleryProvider>(context, listen: false);

    if (images.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text('No images saved yet.'),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        final image = images[index];
        return GridTile(
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.file(
                  File(image.path),
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: GestureDetector(
                  onTap: () => galleryProvider.deleteImage(image),
                  child: const CircleAvatar(
                    radius: 15,
                    backgroundColor: Color.fromARGB(67, 125, 122, 122),
                    child: Icon(Icons.delete_outline_rounded, color: Color.fromARGB(255, 249, 63, 63), size: 16),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}