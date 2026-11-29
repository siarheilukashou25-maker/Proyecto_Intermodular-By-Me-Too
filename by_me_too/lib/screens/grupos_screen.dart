
import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../controllers/grupo_controller.dart';
import '../repositories/firebase/grupo_repository_firebase.dart';

class GruposScreen extends StatefulWidget {
  const GruposScreen({super.key});

  @override
  State<GruposScreen> createState() => _GruposScreenState();
}

class _GruposScreenState extends State<GruposScreen> {
  late final GrupoController controller;
  final TextEditingController nombreController = TextEditingController();

  @override
  void initState() {
    super.initState();

    controller = GrupoController(
      repositorio: GrupoRepositoryFirebase(),
    );

    final uid = FirebaseAuth.instance.currentUser!.uid;
    controller.cargarGruposUsuario(uid);
  }

  @override
  void dispose() {
    controller.dispose();
    nombreController.dispose();
    super.dispose();
  }

  Future<void> mostrarDialogoCrearGrupo() async {
    nombreController.clear();

    final nombre = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Crear grupo'),
          content: TextField(
            controller: nombreController,
            decoration: const InputDecoration(
              labelText: 'Nombre del grupo',
              hintText: 'Ej. Piso compartido',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context, nombreController.text);
              },
              child: const Text('Crear'),
            ),
          ],
        );
      },
    );

    if (!mounted || nombre == null) return;

    final uid = FirebaseAuth.instance.currentUser!.uid;

    await controller.crearGrupoNuevo(nombre, uid);

    if (!mounted) return;

    if (controller.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(controller.error!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        if (controller.cargando) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.error != null && controller.grupos.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(controller.error!),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () {
                    final uid = FirebaseAuth.instance.currentUser!.uid;
                    controller.cargarGruposUsuario(uid);
                  },
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mis grupos',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  FilledButton.icon(
                    onPressed: mostrarDialogoCrearGrupo,
                    icon: const Icon(Icons.add),
                    label: const Text('Crear'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (controller.grupos.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'Todavía no tienes grupos.\n¡Crea uno para empezar!',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.grupos.length,
                    itemBuilder: (context, index) {
                      final grupo = controller.grupos[index];

                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.home_outlined),
                          title: Text(grupo.nombre),
                          subtitle: Text(
                            '${grupo.miembros.length} miembros',
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
