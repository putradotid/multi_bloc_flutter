import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:multi_bloc/dosen/bloc/dosen_bloc.dart';
import 'package:multi_bloc/dosen/bloc/dosen_event.dart';
import 'package:multi_bloc/dosen/bloc/dosen_state.dart';
import 'package:multi_bloc/dosen/dosen_update_page.dart';

import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_block.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_event.dart';
import 'package:multi_bloc/mahasiswa/bloc/mahasiswa_state.dart';
import 'package:multi_bloc/mahasiswa/mahasiswa_update_page.dart';

import 'package:multi_bloc/matakuliah/bloc/matakuliah_bloc.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_event.dart';
import 'package:multi_bloc/matakuliah/bloc/matakuliah_state.dart';
import 'package:multi_bloc/matakuliah/matakuliah_update_page.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => DosenBloc()),
          BlocProvider(create: (context) => MahasiswaBlock()),
          BlocProvider(create: (context) => MatakuliahBloc()),
        ],
        child: MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dosenBloc = context.read<DosenBloc>();
    final mahasiwaBloc = context.read<MahasiswaBlock>();
    final matakuliahBloc = context.read<MatakuliahBloc>();

    return Scaffold(
      appBar: AppBar(title: Text("Latihan Multi Bloc")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Card(
                color: Colors.teal.shade100,
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: BlocBuilder<DosenBloc, DosenState>(
                    builder: (context, state) => Column(
                      children: [
                        Text("NIDN : ${state.nidn}"),
                        Text("Nama : ${state.nama}"),
                        Text("Email : ${state.email}"),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                dosenBloc.add(DosenInitEvent());
                              },
                              child: Text("Init"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                dosenBloc.add(DosenResetEvent());
                              },
                              child: Text("Reset"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BlocProvider.value(
                                      value: dosenBloc,
                                      child: DosenUpdatePage(),
                                    ),
                                  ),
                                );
                              },
                              child: Text("Edit"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              Card(
                color: Colors.amber.shade100,
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: BlocBuilder<MahasiswaBlock, MahasiswaState>(
                    builder: (content, state) => Column(
                      children: [
                        Text("NIM : ${state.nim}"),
                        Text("Nama : ${state.nama}"),
                        Text("Email : ${state.email}"),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(onPressed: () {mahasiwaBloc.add(MahasiswaInitEvent());}, child: Text("Init")),
                            ElevatedButton(onPressed: () {mahasiwaBloc.add(MahasiswaResetEvent());}, child: Text("Reset")),
                            ElevatedButton(onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => BlocProvider.value(
                                value: mahasiwaBloc, child: MahasiswaUpdatePage())));
                            }, child: Text("Edit")),
                          ],
                        ),
                      ],
                    ),
                  )
                ),
              ),
          
              Card(
                color: Colors.amber,
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: BlocBuilder<MatakuliahBloc, MatakuliahState> (builder: (context, state) => Column(
                    children: [
                      Text("Kode : ${state.kode}"),
                      Text("Matakuliah : ${state.nama}"),
                      Text("SKS : ${state.sks}"),
                      SizedBox(height: 50,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(onPressed: () {matakuliahBloc.add(MatakuliahInitEvent());}, child: Text("Init")),
                          ElevatedButton(onPressed: () {matakuliahBloc.add(MatakuliahResetEvent());}, child: Text("Reset")),
                          ElevatedButton(onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => BlocProvider.value(value: matakuliahBloc, child: MatakuliahUpdatePage(),),));
                          }, child: Text("Edit")),
                        ],
                      )
                    ],
                  ),),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
