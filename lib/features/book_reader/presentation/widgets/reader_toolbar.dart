// lib/features/book_reader/presentation/widgets/reader_toolbar.dart
import 'package:flutter/material.dart';

class ReaderToolbar extends StatelessWidget implements PreferredSizeWidget {
  final ValueNotifier<String> titleNotifier;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onHome;
  final VoidCallback onRefresh;

  const ReaderToolbar({
    super.key,
    required this.titleNotifier,
    required this.onBack,
    required this.onForward,
    required this.onHome,
    required this.onRefresh,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: ValueListenableBuilder<String>(
        valueListenable: titleNotifier,
        builder: (_, title, __) =>
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      actions: [
        IconButton(
          tooltip: 'عقب',
          icon: const Icon(Icons.arrow_forward),
          onPressed: onBack,
        ),
        IconButton(
          tooltip: 'جلو',
          icon: const Icon(Icons.arrow_back),
          onPressed: onForward,
        ),
        IconButton(
          tooltip: 'صفحه اصلی',
          icon: const Icon(Icons.home_outlined),
          onPressed: onHome,
        ),
        IconButton(
          tooltip: 'تازه‌سازی',
          icon: const Icon(Icons.refresh),
          onPressed: onRefresh,
        ),
      ],
    );
  }
}
