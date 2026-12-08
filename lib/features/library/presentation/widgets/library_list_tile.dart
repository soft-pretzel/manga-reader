import 'package:material_ui/material_ui.dart';

class LibraryListTile extends StatelessWidget {
  final Widget? leading;
  final List<Widget>? menuChildren;
  final void Function()? onTap;
  final Widget? subtitle;
  final Widget? title;
  final Widget? trailing;

  new({
    super.key,
    this.leading,
    this.menuChildren,
    this.onTap,
    this.subtitle,
    this.title,
    this.trailing,
  });

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: GestureDetector(
        behavior: .translucent,
        onLongPressStart: menuChildren != null
            ? (details) => _menuController.open(position: details.localPosition)
            : null,
        child: InkWell(
          onTap: onTap,
          child: MenuAnchor(
            animated: true,
            controller: _menuController,
            menuChildren: menuChildren ?? [],
            child: Padding(
              padding: const .symmetric(horizontal: 16, vertical: 8),
              child: Row(
                spacing: 16,
                children: [
                  SizedBox.square(dimension: 72, child: Center(child: leading)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .center,
                      children: [?title, ?subtitle],
                    ),
                  ),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
