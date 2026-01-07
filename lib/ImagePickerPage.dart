import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'dart:io';
class ImagePickerPage extends StatefulWidget {
  const ImagePickerPage({super.key});

  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickFromCamera() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> pickFromGallery() async {
    final XFile? pickedFile =
    await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Image_",
              style: TextStyle(
                fontSize: 30,
              ),
            ),
            Text("Picker",
              style: TextStyle(
                fontSize: 30,
                color: Colors.blue,
              ),
            )
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _image == null
              ? Center(child: const Text('لم يتم اختيار صورة'))
              : Image.file(_image!, height: 500,),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: pickFromCamera,
            child: const Text('التقاط صورة بالكاميرا',
            style: TextStyle(
              fontSize: 25,
              color: Colors.black,
            ),
            ),
          ),
          SizedBox(height: 5,),
          ElevatedButton(
            onPressed: pickFromGallery,
            child: const Text('اختيار صورة من المعرض',
            style: TextStyle(
              fontSize: 25,
              color: Colors.black,
            ),
            ),
          ),
        ],
      ),
    );
  }
}