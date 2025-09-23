import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatefulWidget {
  const ImagePickerWidget({super.key});

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  XFile? file;
  final ImagePicker _picker = ImagePicker();
  List<XFile>? files;

  Future<void> _pickImage() async {
    try {
      final List<XFile>? photos = await _picker.pickMultiImage();
      // final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
      if (photos != null) {
        setState(() {
          files = photos;
        });
        for (int i = 0; i < files!.length; i++) {
          print(files?[i].path);
        }
      } else {
        print('No image selected');
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Picker'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.grey.shade200,
              child: Center(
                child: file == null
                    ? Text('Image not picked',
                        style: TextStyle(color: Colors.black))
                    : Image.file(
                        fit: BoxFit.cover,
                        File(file!
                            .path)), // Show an empty container if image is picked
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(onPressed: _pickImage, child: Text('Pick Image')),
            ElevatedButton(onPressed: _pickImage, child: Text('Pick Images'))
          ],
        ),
      ),
    );
  }
}
