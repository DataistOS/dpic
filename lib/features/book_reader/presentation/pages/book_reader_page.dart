// lib/features/book_reader/presentation/pages/book_reader_page.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../data/sphinx_asset_resolver.dart';
import '../controllers/book_webview_controller.dart';
import '../widgets/reader_toolbar.dart';

class BookReaderPage extends StatefulWidget {
  const BookReaderPage({super.key});

  @override
  State<BookReaderPage> createState() => _BookReaderPageState();
}

class _BookReaderPageState extends State<BookReaderPage> {
  late final BookWebViewController _controller;
  bool _openedOnLinux = false;

  @override
  void initState() {
    super.initState();
    _controller = BookWebViewController(resolver: const SphinxAssetResolver());
    if (_controller.isLinuxDesktop) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_openedOnLinux) {
          _openedOnLinux = true;
          _controller.loadInitialPage();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildBody() {
    if (_controller.isLinuxDesktop) {
      return const Center(child: Text('در حال باز کردن کتاب در لینوکس...'));
    }

    return InAppWebView(
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        useShouldOverrideUrlLoading: true,
      ),
      onWebViewCreated: (controller) {
        _controller.attachWebController(controller);
      },
      onLoadStart: (_, __) {
        if (!kIsWeb) {
          _controller.isLoading.value = true;
        }
      },
      onLoadStop: (_, __) async {
        _controller.isLoading.value = false;
        final title = await _controller.webController?.getTitle();
        if (title != null && title.trim().isNotEmpty) {
          _controller.currentTitle.value = title.trim();
        }
      },
      shouldOverrideUrlLoading: (_, navigationAction) async {
        final url = navigationAction.request.url?.toString() ?? '';
        if (_controller.resolver.isExternalUrl(url)) {
          return NavigationActionPolicy.CANCEL;
        }
        return NavigationActionPolicy.ALLOW;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: ReaderToolbar(
          titleNotifier: _controller.currentTitle,
          onBack: _controller.goBack,
          onForward: _controller.goForward,
          onHome: _controller.goHome,
          onRefresh: _controller.reload,
        ),
        body: Stack(
          children: [
            _buildBody(),
            ValueListenableBuilder<bool>(
              valueListenable: _controller.isLoading,
              builder: (_, loading, __) {
                if (!loading) return const SizedBox.shrink();
                return const LinearProgressIndicator(minHeight: 2);
              },
            ),
          ],
        ),
      ),
    );
  }
}
