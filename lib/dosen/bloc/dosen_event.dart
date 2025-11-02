abstract class DosenEvent {}

class DosenInitEvent extends DosenEvent {}

class DosenResetEvent extends DosenEvent {}

class DosenEditEvent extends DosenEvent {
  final String nidn;
  final String nama;
  final String email;

  DosenEditEvent(this.nidn, this.nama, this.email);
}
