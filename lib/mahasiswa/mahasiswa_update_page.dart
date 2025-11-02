import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_block.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_event.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_state.dart';

class MahasiswaUpdatePage extends StatelessWidget {
  const MahasiswaUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
      final blocMahasiswa = context.read<MahasiswaBlock>();
    
    return Scaffold(
      appBar: AppBar(title: Text("Update Mahasiswa"),),
      body: BlocBuilder<MahasiswaBlock, MahasiswaState>(
        builder: (context, state) {
          TextEditingController nimCtrl = TextEditingController(text: state.nim);
          TextEditingController namaCtrl = TextEditingController(text: state.nama);
          TextEditingController emailCtrl = TextEditingController(text: state.email);
        
          return Column(
            children: [
              TextField(
                controller: nimCtrl,
                decoration: InputDecoration(label: Text("NIM")),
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
                  blocMahasiswa.add(
                    MahasiswaEditEvent(
                      nimCtrl.text,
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
      )
    );
  }
}