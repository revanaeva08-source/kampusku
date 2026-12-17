import 'package:material_ui/material_ui.dart';
import '../data/matkul.dart';

class FormTugasPage extends StatefulWidget {
  const FormTugasPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _controller = TextEditingController();
  bool _adaPerubahan = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<bool> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Buang perubahan?'),
        content: const Text('Tugas yang sedang diketik belum disimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Buang'),
          ),
        ],
      ),
    );
    return keluar ?? false;
  }

  void _simpan() {
    final judul = _controller.text.trim();
    if (judul.isEmpty) return;
    Navigator.pop(context, judul);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<String>(
      canPop: !_adaPerubahan,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final keluar = await _konfirmasiKeluar();
        if (keluar && mounted) Navigator.pop(this.context);
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Tugas ${widget.matkul.kode}')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.matkul.nama,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Judul tugas',
                  helperText: 'Isi judul tugas sebelum menyimpan',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (v) => setState(() => _adaPerubahan = v.isNotEmpty),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: _simpan,
                  icon: const Icon(Icons.check),
                  label: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
