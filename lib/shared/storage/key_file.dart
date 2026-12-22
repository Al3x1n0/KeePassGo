import 'package:flutter/foundation.dart';
import 'package:kpasslib/kpasslib.dart';

import 'file_storage.dart';

/// Genera un file chiave XML 2.0 (`.keyx`) con checksum SHA-256 sui dati.
Future<PickedFile?> createKeyFile(FileStorage storage) async {
  final bytes = Uint8List.fromList(
    KdbxCredentials.createRandomKeyFile(version: 2),
  );
  try {
    final ref = await storage.create(
      suggestedName: 'keepass.keyx',
      bytes: bytes,
    );
    if (ref == null) return null;
    final saved = await storage.read(ref);
    if (!listEquals(saved.bytes, bytes)) throw const FileWriteException();
    return PickedFile(ref: saved.ref);
  } finally {
    bytes.fillRange(0, bytes.length, 0);
  }
}
