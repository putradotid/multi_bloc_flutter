import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/dosen/bloc/dosen_event.dart';
import 'package:multi_bloc/dosen/bloc/dosen_state.dart';

class DosenBloc extends Bloc<DosenEvent, DosenState> {
  DosenBloc() : super(DosenState("-", "-", "-")) {
    on<DosenInitEvent>((event, emit) {
      emit(DosenState("05060001", "Nandang Hermanto", "nandang007@gmail.com"));
    });

    on<DosenResetEvent>((event, emit) {
      emit(DosenState("-", "-", "-"));
    });
    
    on<DosenEditEvent>((event, emit) {
      emit(DosenState(event.nidn, event.nama, event.email));
    });
  }
}
