// import 'dart:io';
// import 'dart:math';
//
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// // Add the google_mlkit_document_scanner package in pubspec.yaml:
// // google_mlkit_document_scanner: ^0.4.0
// import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
//
// /// Document Scanner Page
// ///
// /// This page lets the user take a photo (camera) or pick an image, runs the
// /// Google ML Kit document scanner on it, shows detected corner polygon and a
// /// cropped result. The UI is intentionally simple and ready to drop into your
// /// app. Adjust styling and error handling for production.
//
// class DocumentScannerPage extends StatefulWidget {
//   const DocumentScannerPage({Key? key}) : super(key: key);
//
//   @override
//   State<DocumentScannerPage> createState() => _DocumentScannerPageState();
// }
//
// class _DocumentScannerPageState extends State<DocumentScannerPage> {
//   final ImagePicker _picker = ImagePicker();
//   File? _imageFile;
//   File? _croppedFile;
//   List<Point<int>>? _polygon; // detected corner points (image coordinates)
//   bool _isProcessing = false;
//   String? _error;
//
//   // Instantiate the document scanner. The actual constructor may accept
//   // options — consult the package docs if you need to configure.
//   final DocumentScanner _scanner = DocumentScanner(options: DocumentScannerOptions(mode: ScannerMode.full,isGalleryImport: true,documentFormat: DocumentFormat.jpeg));
//
//   @override
//   void dispose() {
//     _scanner.close(); // release native resources if available
//     super.dispose();
//   }
//
//   Future<void> _pickImage(ImageSource source) async {
//     setState(() {
//       _error = null;
//       _isProcessing = true;
//       _polygon = null;
//       _croppedFile = null;
//     });
//
//     try {
//       final XFile? picked = await _picker.pickImage(source: source, imageQuality: 95);
//       if (picked == null) {
//         setState(() {
//           _isProcessing = false;
//         });
//         return;
//       }
//
//       final File file = File(picked.path);
//       setState(() {
//         _imageFile = file;
//       });
//
//       await _processImage(file);
//     } catch (e, st) {
//       setState(() {
//         _error = 'Error picking/processing image: \$e';
//       });
//       // ignore: avoid_print
//      if(kDebugMode)  print(st);
//     } finally {
//       setState(() {
//         _isProcessing = false;
//       });
//     }
//   }
//
//   Future<void> _processImage(File file) async {
//     try {
//       // The package exposes a method to scan documents in an image. The exact
//       // API may vary between versions — consult the package README if this
//       // call needs adapting. The typical flow is:
//       // 1. Convert File -> InputImage
//       // 2. Call scanner.processImage(inputImage) to get detected document(s)
//       // 3. From result, read polygon (corners) and optionally a cropped image
//
//       final inputImage = InputImage.fromFilePath(file.path);
//
//       final List<Document> documents = await _scanner.processImage(inputImage);
//
//       if (documents.isEmpty) {
//         setState(() {
//           _error = 'No document found in the image.';
//         });
//         return;
//       }
//
//       // Pick first detected document
//       final Document doc = documents.first;
//
//       // doc.polygon is expected to be a list of points — convert to int points
//       final corners = doc.polygon
//           .map((p) => Point<int>(p.x.round(), p.y.round()))
//           .toList();
//
//       // If the library can produce a cropped image, request it; otherwise you
//       // may need to implement perspective crop using a package such as `image`.
//       File? cropped;
//       if (doc.hasCroppedImage) {
//         // This is a hypothetical property — replace with the actual API method
//         // for obtaining the cropped image bytes if available.
//         final bytes = await doc.getCroppedImageBytes();
//         final temp = File('${Directory.systemTemp.path}/scanned_cropped.jpg');
//         await temp.writeAsBytes(bytes);
//         cropped = temp;
//       }
//
//       setState(() {
//         _polygon = corners;
//         _croppedFile = cropped;
//       });
//     } catch (e, st) {
//       setState(() {
//         _error = 'Failed scanning document: \$e';
//       });
//       // ignore: avoid_print
//      if(kDebugMode)  print(st);
//     }
//   }
//
//   Widget _buildImagePreview() {
//     if (_imageFile == null) return const SizedBox.shrink();
//
//     return LayoutBuilder(builder: (context, constraints) {
//       return Stack(
//         children: [
//           Image.file(_imageFile!, width: double.infinity, fit: BoxFit.contain),
//           if (_polygon != null) CustomPaint(size: Size(constraints.maxWidth, constraints.maxHeight), painter: _PolygonPainter(_polygon!)),
//         ],
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Document Scanner'),
//         actions: [
//           if (_imageFile != null)
//             IconButton(
//               icon: const Icon(Icons.save_alt),
//               onPressed: _croppedFile != null ? _saveCroppedImage : null,
//             )
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Expanded(
//               child: Center(
//                 child: _isProcessing
//                     ? const CircularProgressIndicator()
//                     : _imageFile == null
//                     ? const Text('Take a photo or pick an image to scan')
//                     : _buildImagePreview(),
//               ),
//             ),
//             if (_croppedFile != null) ...[
//               const SizedBox(height: 8),
//               Text('Cropped result:'),
//               const SizedBox(height: 8),
//               SizedBox(height: 150, child: Image.file(_croppedFile!, fit: BoxFit.contain)),
//             ],
//             if (_error != null) ...[
//               const SizedBox(height: 8),
//               Text(_error!, style: const TextStyle(color: Colors.red)),
//             ],
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.photo_camera),
//                     label: const Text('Camera'),
//                     onPressed: () => _pickImage(ImageSource.camera),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.photo),
//                     label: const Text('Gallery'),
//                     onPressed: () => _pickImage(ImageSource.gallery),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _saveCroppedImage() async {
//     if (_croppedFile == null) return;
//     // Implement save to gallery / share as needed.
//     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cropped image ready (implement save/share).')));
//   }
// }
//
// class _PolygonPainter extends CustomPainter {
//   final List<Point<int>> polygon;
//   _PolygonPainter(this.polygon);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     if (polygon.isEmpty) return;
//
//     final paint = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3;
//
//     final path = Path();
//     // Simple drawing: map polygon points proportionally onto the current widget
//     // size. This assumes the displayed image fits the widget proportionally.
//     // For pixel-perfect overlay you must map image -> widget coordinates.
//     final xs = polygon.map((p) => p.x).toList();
//     final ys = polygon.map((p) => p.y).toList();
//     final minX = xs.reduce((a, b) => a < b ? a : b);
//     final minY = ys.reduce((a, b) => a < b ? a : b);
//
//     for (var i = 0; i < polygon.length; i++) {
//       final p = polygon[i];
//       final dx = (p.x - minX).toDouble();
//       final dy = (p.y - minY).toDouble();
//       if (i == 0) path.moveTo(dx, dy);
//       else path.lineTo(dx, dy);
//     }
//     path.close();
//
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }
