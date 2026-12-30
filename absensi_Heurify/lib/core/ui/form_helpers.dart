import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';

void say(final BuildContext context, final String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

String apiError(final Object error) {
  if (error is DioException) {
    final body = error.response?.data;
    if (body is Map && body['message'] != null) return '${body['message']}';
    return 'Tidak bisa terhubung ke server.';
  }
  return 'Terjadi kesalahan: $error';
}

Map<String, dynamic> asMap(final dynamic v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

List<Map<String, dynamic>> asList(final dynamic v) =>
    v is List ? v.map(asMap).toList() : <Map<String, dynamic>>[];

String isoDate(final DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String showDate(final Object? value) {
  final d = DateTime.tryParse('$value');
  if (d == null) return '-';
  return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

const Map<String, String> statusLabels = {
  'pending': 'Menunggu admin',
  'forwarded': 'Menunggu atasan',
  'approved': 'Disetujui',
  'rejected': 'Ditolak',
};

class PickedDocument {
  const PickedDocument(this.name, this.bytes);

  final String name;
  final Uint8List bytes;
}

Future<PickedDocument?> pickDocument() async {
  final file = await openFile(
    acceptedTypeGroups: const [
      XTypeGroup(
        label: 'PDF atau gambar',
        extensions: ['pdf', 'png', 'jpg', 'jpeg'],
        mimeTypes: ['application/pdf', 'image/png', 'image/jpeg'],
        uniformTypeIdentifiers: ['com.adobe.pdf', 'public.png', 'public.jpeg'],
      ),
    ],
  );
  if (file == null) return null;
  return PickedDocument(file.name, await file.readAsBytes());
}

Widget formField(
  final TextEditingController controller,
  final String label, {
  final TextInputType? keyboard,
  final int lines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      keyboardType: keyboard,
      maxLines: lines,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
    ),
  );
}
