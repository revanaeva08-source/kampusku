import 'package:material_ui/material_ui.dart';
import '../app_routes.dart';
import '../data/matkul.dart';

class DetailMatkulPage extends StatefulWidget {
  const DetailMatkulPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<DetailMatkulPage> createState() => _DetailMatkulPageState();
}

class _DetailMatkulPageState extends State<DetailMatkulPage> {
  final List<String> _tugas = [];

  Future<void> _tambahTugas() async {
    final judul = await Navigator.pushNamed<String>(
      context,
      AppRoutes.formTugas,
      arguments: widget.matkul,
    );
    if (judul == null || !mounted) return;
    setState(() => _tugas.add(judul));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        showCloseIcon: true,
        content: Text('Tugas "$judul" ditambahkan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;
    final skema = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(mk.kode)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        icon: const Icon(Icons.note_add_outlined),
        label: const Text('Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: skema.primaryContainer.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: skema.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mk.nama,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(mk.dosen, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: skema.surface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${mk.sks} SKS',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Tugas Mata Kuliah',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          if (_tugas.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: skema.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Belum ada tugas untuk mata kuliah ini.'),
            ),
          for (final t in _tugas)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: skema.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(Icons.task_alt, color: skema.primary),
                title: Text(t),
              ),
            ),
        ],
      ),
    );
  }
}
