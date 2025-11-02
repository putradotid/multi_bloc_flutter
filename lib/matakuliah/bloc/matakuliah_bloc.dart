import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_state.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_event.dart';

class MatakuliahBloc extends Bloc<MatakuliahEvent, MatakuliahState> {
  MatakuliahBloc() : super(MatakuliahState("-", "-", 0)) {
    on<MatakuliahInitEvent>((event, emit) {
      emit(MatakuliahState("MK001", "Pemrograman Mobile", 3));
    });

    on<MatakuliahResetEvent>((event, emit) {
      emit(MatakuliahState("-", "-", 0));
    });
    
    on<MatakuliahEditEvent>((event, emit) {
      emit(MatakuliahState(event.kode, event.nama, event.sks));
    });
  }
}