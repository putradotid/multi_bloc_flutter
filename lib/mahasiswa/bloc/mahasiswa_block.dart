import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_event.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_state.dart';

class MahasiswaBlock extends Bloc<MahasiswaEvent, MahasiswaState> {
  MahasiswaBlock() : super(MahasiswaState("-", "-", "-")) {
    on<MahasiswaInitEvent>((event, emit) {
      emit(MahasiswaState("23SA11A082", "Apriliyanto Dwi Saputra", "putra@gmail.com"));
    });

    on<MahasiswaResetEvent>((event, emit) {
      emit(MahasiswaState("-", "-", "-"));
    });

    on<MahasiswaEditEvent>((event, emit) {
      emit(MahasiswaState(event.nim, event.nama, event.email));
    });
  }
}
