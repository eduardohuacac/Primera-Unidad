import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../main.dart';

class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      initialRoute: 'tabs',
      routes: {'tabs': (context) => const TabsScreen()},
    );
  }
}

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Catálogo"),
          bottom: const TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Damas'),
              Tab(text: 'Caballeros'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Column(
              children: [
                Expanded(
                  child: FileTextWidget(path: 'archivos_texto/damas.txt'),
                ),
                const SizedBox(height: 10),
                Image.network(
                  'https://img.kwcdn.com/product/Fancyalgo/VirtualModelMatting/5e4afd439adf51a19bd6429ba7a333b2.jpg?imageMogr2/auto-orient%7CimageView2/2/w/800/q/70/format/webp',
                  height: 250,
                  width: 450,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyHomePage(),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text("Regresar al inicio"),
                ),
              ],
            ),

            Column(
              children: [
                Expanded(
                  child: FileTextWidget(path: 'archivos_texto/caballeros.txt'),
                ),
                const SizedBox(height: 10),
                Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5clf9LFsokgjT23df5fuDXcQMwE7CEWe-KA&s',
                  height: 250,
                  width: 450,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyHomePage(),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text("Regresar al inicio"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FileTextWidget extends StatelessWidget {
  final String path;
  const FileTextWidget({super.key, required this.path});

  Future<String> loadFile() async {
    return await rootBundle.loadString(path);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: loadFile(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            snapshot.data ?? "Vacío",
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }
}
