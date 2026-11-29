import 'package:material_ui/material_ui.dart';

/// Sección 3 · Perfil: notificaciones, suscripción, privacidad y datos.
class PerfilScreen extends StatelessWidget {
  /// Crea la sección.
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: const [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.person_outline)),
          title: Text('Tu perfil'),
          subtitle: Text('Inicia sesión para ver tus datos'),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.notifications_outlined),
          title: Text('Notificaciones'),
        ),
        ListTile(
          leading: Icon(Icons.workspace_premium_outlined),
          title: Text('Suscripción'),
        ),
        ListTile(
          leading: Icon(Icons.lock_outline),
          title: Text('Privacidad'),
        ),
        ListTile(
          leading: Icon(Icons.download_outlined),
          title: Text('Exportar mis datos'),
        ),
      ],
    );
  }
}
