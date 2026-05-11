import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final supabase = Supabase.instance.client;

  List dataBarang = [];

  final barangC = TextEditingController();

  @override
  void initState() {
    getBarang();
    super.initState();
  }

  Future getBarang() async {
    final data = await supabase.from('barang').select();

    setState(() {
      dataBarang = data;
    });
  }

  Future tambahBarang() async {
    await supabase.from('barang').insert({'nama': barangC.text});

    barangC.clear();

    Navigator.pop(context);

    getBarang();
  }

  Future editBarang(int id) async {
    await supabase.from('barang').update({'nama': barangC.text}).eq('id', id);

    barangC.clear();

    Navigator.pop(context);

    getBarang();
  }

  Future hapusBarang(int id) async {
    await supabase.from('barang').delete().eq('id', id);

    getBarang();
  }

  void formTambah() {
    barangC.clear();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Tambah Barang'),
          content: TextField(
            controller: barangC,
            decoration: const InputDecoration(labelText: 'Nama Barang'),
          ),
          actions: [
            ElevatedButton(
              onPressed: tambahBarang,
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void formEdit(Map data) {
    barangC.text = data['nama'];

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Edit Barang'),
          content: TextField(
            controller: barangC,
            decoration: const InputDecoration(labelText: 'Nama Barang'),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                editBarang(data['id']);
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  Future logout() async {
    await supabase.auth.signOut();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CRUD Supabase'),
        actions: [
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: formTambah,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: dataBarang.length,
        itemBuilder: (context, index) {
          final data = dataBarang[index];

          return Card(
            child: ListTile(
              title: Text(data['nama']),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      formEdit(data);
                    },
                    icon: const Icon(Icons.edit),
                  ),
                  IconButton(
                    onPressed: () {
                      hapusBarang(data['id']);
                    },
                    icon: const Icon(Icons.delete),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
