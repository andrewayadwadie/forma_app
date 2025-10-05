import 'dart:developer';

import '../helpers/file_helpers.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../features/workout/data/models/circuit-model/circuit_model.dart';
import '../../features/workout/data/models/day-model/day_model.dart';
import '../../features/workout/data/models/exercise-model/exercise_model.dart';
import '../../features/workout/data/models/note-model/note_model.dart';
import '../helpers/file_encrypt_manager.dart';

@singleton
class HiveHelper {
  Future<void> init() async {
    // Initialize Hive
    await Hive.initFlutter();

    // Register the ProgramModel adapter
    Hive.registerAdapter(DayModelAdapter());
    Hive.registerAdapter(NoteModelAdapter());
    Hive.registerAdapter(CircuitModelAdapter());
    Hive.registerAdapter(ExerciseModelAdapter());

    // Ensure encryption key is generated and stored securely
    await FileEncryptionHelper.generateAndStoreEncryptionKey();
  }

  /// Save ProgramDetails with encrypted files
  Future<void> saveDatDetails(
      DayModel day, Function(int, int) onProgress) async {
    try {
      if (day.id == null) {
        throw Exception('Program ID cannot be null.');
      }

      // Download, encrypt, and save the image locally
      if (day.image != null && day.image!.isNotEmpty) {
        day = day.copyWith(
          image: await FileHelper.downloadAndEncryptFile(
              day.image!, 'image_${day.id}.jpg', onProgress),
        );
      }

      // Download, encrypt, and save the home video locally
      if (day.video != null && day.video!.isNotEmpty) {
        day = day.copyWith(
          video: await FileHelper.downloadAndEncryptFile(
              day.video!, 'video_${day.id}.mp4', onProgress),
        );
      }

      // Save the updated program to Hive
      final box = await _getDayDetailsBox();
      await box.put(day.id, day);

      log('Program details saved successfully with encrypted files!');
    } catch (e) {
      log('Error saving program details: $e');
    }
  }

  /// Get ProgramDetails from Hive
  Future<DayModel?> getDayDetails(int id) async {
    try {
      final box = await _getDayDetailsBox();
      final program = box.get(id);

      if (program != null) {
        // Decrypt files if necessary
        if (program.image != null) {
          await FileEncryptionHelper.decryptFile(program.image!);
        }
        if (program.video != null) {
          await FileEncryptionHelper.decryptFile(program.video!);
        }
      }

      return program;
    } catch (e) {
      log('Error retrieving day details: $e');
      return null;
    }
  }

  /// Get all ProgramDetails from Hive
  Future<List<DayModel>> getAllDownloadedDaysList() async {
    try {
      final box = await _getDayDetailsBox();
      final allPrograms = box.values.toList().cast<DayModel>();

      // Decrypt files if necessary
      for (var program in allPrograms) {
        if (program.image != null) {
          await FileEncryptionHelper.decryptFile(program.image!);
        }
        if (program.video != null) {
          await FileEncryptionHelper.decryptFile(program.video!);
        }
      }

      return allPrograms;
    } catch (e) {
      log('Error retrieving all program details: $e');
      return [];
    }
  }

  /// Delete ProgramDetails from Hive
  Future<void> deleteProgramDetails(int id) async {
    try {
      final box = await _getDayDetailsBox();
      await box.delete(id);
      log('Program details deleted successfully!');
    } catch (e) {
      log('Error deleting program details: $e');
    }
  }

  /// Helper method to get the ProgramDetails box
  Future<Box<DayModel>> _getDayDetailsBox() async {
    return await Hive.openBox<DayModel>('dayDetailsBox');
  }
}
