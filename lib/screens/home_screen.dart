import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gallery_provider.dart';
import '../widgets/image_preview_widget.dart';
import '../widgets/saved_gallery_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final galleryProvider = Provider.of<GalleryProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          '📸 Image Gallery',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        elevation: 0, // iOS flat style
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Buttons
            _buildActionButtons(context, galleryProvider),
            const SizedBox(height: 24),

            // Selected Image Preview Section
            const Text(
              'Selected Image',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ImagePreviewWidget(
                imagePath: galleryProvider.selectedImage?.path,
              ),
            ),
            const SizedBox(height: 12),
            if (galleryProvider.selectedImage != null)
              FilledButton.tonalIcon(
                onPressed: galleryProvider.saveImage,
                icon: const Icon(Icons.save),
                label: const Text('Save Image'),
              ),

            const SizedBox(height: 32),

            // Saved Gallery Section
            const Text(
              'Saved Images',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.left,
            ),
            const SizedBox(height: 10),
            SavedGalleryGrid(images: galleryProvider.savedImages),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context, GalleryProvider galleryProvider) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: galleryProvider.takePhoto,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Take Photo'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.icon(
            onPressed: galleryProvider.pickImageFromGallery,
            icon: const Icon(Icons.photo_library),
            label: const Text('Pick from Gallery'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
