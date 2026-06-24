import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/app_colors.dart';

class CaptureImagesView extends StatefulWidget {
  final String title;

  const CaptureImagesView({
    super.key,
    required this.title,
  });

  @override
  State<CaptureImagesView> createState() => _CaptureImagesViewState();
}

class _CaptureImagesViewState extends State<CaptureImagesView> {
  final List<File> _images = [];
  final ImagePicker _picker = ImagePicker();

  /// اختيار مصدر الصورة
  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("التقاط صورة"),
                onTap: () async {
                  Navigator.pop(context);
                  await _getImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("اختيار من المعرض"),
                onTap: () async {
                  Navigator.pop(context);
                  await _getImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// جلب الصورة فعليًا
  Future<void> _getImage(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (picked != null) {
      setState(() {
        _images.add(File(picked.path));
      });
    }
  }

  /// حذف صورة
  void _removeImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(widget.title),
      ),

      /// ===== زر تأكيد الصور =====
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 54,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor:
              _images.isEmpty ? Colors.grey : AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: _images.isEmpty
                ? null
                : () {
              Navigator.pop(context, true);
            },
            child: Text(
              _images.isEmpty
                  ? 'أضف صور أولاً'
                  : 'تأكيد الصور (${_images.length})',
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'الصور المطلوبة',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'من فضلك التقط صور واضحة للسيارة من جميع الزوايا',
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 20),

            /// ===== Grid الصور الحقيقية =====
            Expanded(
              child: GridView.builder(
                itemCount: _images.length + 1,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  if (index == _images.length) {
                    return _AddImageCard(onTap: _pickImage);
                  }

                  return _RealImageCard(
                    image: _images[index],
                    onDelete: () => _removeImage(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= ADD IMAGE CARD ================= */

class _AddImageCard extends StatelessWidget {
  final VoidCallback onTap;

  const _AddImageCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: const Center(
              child: Icon(
                Icons.add_a_photo,
                color: AppColors.primary,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= REAL IMAGE CARD ================= */

class _RealImageCard extends StatelessWidget {
  final File image;
  final VoidCallback onDelete;

  const _RealImageCard({
    required this.image,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.file(
            image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),

        /// زر حذف الصورة
        Positioned(
          top: 6,
          right: 6,
          child: GestureDetector(
            onTap: onDelete,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
