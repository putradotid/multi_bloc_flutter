import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_bloc.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_event.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_state.dart';

class MatakuliahUpdatePage extends StatelessWidget {
  const MatakuliahUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final blocMatakuliah = context.read<MatakuliahBloc>();

    return Scaffold(
      appBar: AppBar(title: Text("Update Matakuliah"),),
      body: BlocBuilder<MatakuliahBloc, MatakuliahState>(builder: (context, state) {
        TextEditingController kodeCtrl = TextEditingController(text: state.kode);
        TextEditingController namaCtrl = TextEditingController(text: state.nama);
        TextEditingController sksCtrl = TextEditingController(text: state.sks.toString());

        return Column(
          children: [
            TextField(
              controller: kodeCtrl,
              decoration: InputDecoration(label: Text("Kode")),
            ),
            TextField(
              controller: namaCtrl,
              decoration: InputDecoration(label: Text("Nama")),
            ),
            TextField(
              controller: sksCtrl,
              decoration: InputDecoration(label: Text("SKS")),
              keyboardType: TextInputType.number,
            ),

            ElevatedButton(
              onPressed: (){
                blocMatakuliah.add(
                  MatakuliahEditEvent(
                    kodeCtrl.text,
                    namaCtrl.text,
                    sksCtrl.hashCode,
                    )
                );
              Navigator.pop(context);
              },
              child: Text("Update")
            )
          ],
        );
      },)
    );
  }
}