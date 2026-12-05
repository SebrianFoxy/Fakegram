part of 'widgets.dart';

class _CreateChatButtonMenu extends StatelessWidget {
  const _CreateChatButtonMenu({
    this.onCreateP2PChat,
  });

  final VoidCallback? onCreateP2PChat;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (buttonContext) => IconButton(
        onPressed: () => _showMenu(buttonContext),
        icon: Icon(Icons.menu, size: 22),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
        splashRadius: 18,
      ),
    );
  }

  void _showMenu(BuildContext buttonContext) {
    final entries = <ContextMenuEntry>[];

    if (onCreateP2PChat != null) {
      entries.add(_item(
        icon: Icons.lock,
        label: 'Создать P2P чат',
        onTap: onCreateP2PChat!,
      ));
    }

    if (entries.isEmpty) return;

    final RenderBox button = buttonContext.findRenderObject() as RenderBox;
    final buttonTopRight = button.localToGlobal(
      Offset(button.size.width, button.size.height),
    );

    final position = Offset(
      buttonTopRight.dx,
      buttonTopRight.dy,
    );

    ContextMenu(
      entries: entries,
      position: position,
    ).show(buttonContext);
  }

  MenuItem _item({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return MenuItem(
      label: Text(label, style: const TextStyle(fontSize: 13)),
      icon: Icon(icon, size: 18),
      onSelected: (_) => onTap(),
    );
  }
}