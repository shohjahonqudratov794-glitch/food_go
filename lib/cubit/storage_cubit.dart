import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:foodgo/cubit/storage_state.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class StorageCubit extends Cubit<StorageState> {
  StorageCubit() : super(StorageInitialState());

  Future<void> saveFileToStorage(String link) async {
    emit(StorageLoadingState());
    print('holat ishga tushdi');
    try {
      final result = await http.get(Uri.parse(link));

      if (result.statusCode == 200) {
        print('status 200 boldi');
        final file = await saveToCache(DateTime.now().toString() + '.png');
        await file.writeAsBytes(result.bodyBytes);
        print('yozildi ${file.path}');
        emit(StorageSuccesState());
      } else {
        throw Exception('zagruska chiqmadi');
      }
    } catch (e) {
      emit(StorageErrorState());
    }
  }

  Future<File> saveToCache(String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final path = p.join(directory.path, fileName);
      return File(path);
    } catch (e) {
      throw Exception('yozishda xato chiqdi');
    }
  }
}
