abstract class MatakuliahEvent {}

class MatakuliahInitEvent extends MatakuliahEvent {}

class MatakuliahResetEvent extends MatakuliahEvent {}

class MatakuliahEditEvent extends MatakuliahEvent {
  final String kode;
  final String nama;
  final int sks;

  MatakuliahEditEvent(this.kode, this.nama, this.sks);
}