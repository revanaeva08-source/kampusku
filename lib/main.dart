import 'package:material_ui/material_ui.dart';
import 'app_routes.dart';

void main() => runApp(const KampusKuApp());

class KampusKuApp extends StatelessWidget {
  const KampusKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = ColorScheme.fromSeed(seedColor: Colors.deepOrange);
    return MaterialApp(
      title: 'KampusKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: skema,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: skema.surfaceContainerLow,
          foregroundColor: skema.onSurface,
        ),
      ),
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.generate,
    );
  }
}
