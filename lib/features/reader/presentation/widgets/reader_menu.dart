import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ReaderMenu extends ConsumerStatefulWidget {
  const ReaderMenu({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReaderMenuState();
}

class _ReaderMenuState extends ConsumerState<ReaderMenu> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: SafeArea(
            bottom: false,
            child: Row(
              children: [
                IconButton(
                  onPressed: context.pop,
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        Card(
          child: SafeArea(top: false, child: Column(children: [])),
        ),
      ],
    );
  }
}
