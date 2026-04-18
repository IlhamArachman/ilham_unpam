import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukController  = TextEditingController();
  final _namaProdukController  = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  void dispose() {
    _kodeProdukController.dispose();
    _namaProdukController.dispose();
    _hargaProdukController.dispose();
    super.dispose();
  }

  Widget _textboxKodeProduk() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: _kodeProdukController,
        decoration: const InputDecoration(
          labelText: 'Kode Produk',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _textboxNamaProduk() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: _namaProdukController,
        decoration: const InputDecoration(
          labelText: 'Nama Produk',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _textboxHargaProduk() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: _hargaProdukController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Harga Produk',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _tombolSimpan() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProdukDetail(
                kodeProduk  : _kodeProdukController.text,
                namaProduk  : _namaProdukController.text,
                hargaProduk : _hargaProdukController.text,
              ),
            ),
          );
        },
        child: const Text('Simpan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk Form'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            const SizedBox(height: 12),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }
}