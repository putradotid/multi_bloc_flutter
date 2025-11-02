abstract class MahasiswaEvent {}

class MahasiswaInitEvent extends MahasiswaEvent {}

class MahasiswaResetEvent extends MahasiswaEvent {}

class MahasiswaEditEvent extends MahasiswaEvent {
  final String nim;
  final String nama;
  final String email;

  MahasiswaEditEvent(this.nim, this.nama, this.email);
}
