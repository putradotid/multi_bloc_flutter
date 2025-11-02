import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/dosen/bloc/dosen_bloc.dart';
import 'package:multi_bloc/dosen/bloc/dosen_event.dart';
import 'package:multi_bloc/dosen/bloc/dosen_state.dart';

class DosenUpdatePage extends StatelessWidget {
  const DosenUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final blocDosen = context.read<DosenBloc>();

    return Scaffold(
      appBar: AppBar(title: Text("Update Dosen")),
      body: BlocBuilder<DosenBloc, DosenState>(
        builder: (context, state) {
          TextEditingController nidnCtrl = TextEditingController(
            text: state.nidn,
          );
          TextEditingController namaCtrl = TextEditingController(
            text: state.nama,
          );
          TextEditingController emailCtrl = TextEditingController(
            text: state.email,
          );

          return Column(
            children: [
              TextField(
                controller: nidnCtrl,
                decoration: InputDecoration(label: Text("NIDN")),
              ),
              TextField(
                controller: namaCtrl,
                decoration: InputDecoration(label: Text("Nama")),
              ),
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(label: Text("Email")),
              ),

              ElevatedButton(
                onPressed: () {
                  blocDosen.add(
                    DosenEditEvent(
                      nidnCtrl.text,
                      namaCtrl.text,
                      emailCtrl.text,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: Text("Update"),
              ),
            ],
          );
        },
      ),
    );
  }
}
