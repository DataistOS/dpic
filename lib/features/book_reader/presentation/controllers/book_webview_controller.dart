// lib/features/book_reader/presentation/controllers/book_webview_controller.dart
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../../data/sphinx_asset_resolver.dart';

class BookWebViewController {
  final SphinxAssetResolver resolver;
  InAppWebViewController? webController;

  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(true);
  final ValueNotifier<String> currentTitle = ValueNotifier<String>('کتاب DPIC');

  bool get isLinuxDesktop =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  BookWebViewController({required this.resolver}) {
    if (kIsWeb) {
      isLoading.value = false;
    }
  }

  void attachWebController(InAppWebViewController controller) {
    webController = controller;
    loadInitialPage();
  }

  String _resolveUrlForCurrentPlatform(String relativePath) {
    final assetPath = resolver.resolveAssetPath(relativePath);
    if (kIsWeb) {
      return Uri.base.resolve('assets/$assetPath').toString();
    }
    return File(assetPath).absolute.path;
  }

  Future<void> _openInLinuxBrowser(String localFilePath) async {
    isLoading.value = true;
    try {
      await Process.start('xdg-open', [
        localFilePath,
      ], mode: ProcessStartMode.detached);
      currentTitle.value = 'باز شده در مرورگر (لینوکس)';
    } catch (_) {
      try {
        await Process.start('google-chrome', [
          Uri.file(localFilePath).toString(),
        ], mode: ProcessStartMode.detached);
        currentTitle.value = 'باز شده در Chrome';
      } catch (e) {
        currentTitle.value = 'خطا در باز کردن فایل کتاب';
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadInitialPage() async {
    final target = _resolveUrlForCurrentPlatform('index.html');

    if (isLinuxDesktop) {
      await _openInLinuxBrowser(target);
      return;
    }

    final controller = webController;
    if (controller == null) return;

    if (!kIsWeb) {
      isLoading.value = true;
    }

    await controller.loadUrl(urlRequest: URLRequest(url: WebUri(target)));
  }

  Future<void> goHome() => loadInitialPage();

  Future<void> reload() async {
    if (isLinuxDesktop) {
      await loadInitialPage();
      return;
    }
    await webController?.reload();
  }

  Future<void> goBack() async {
    if (isLinuxDesktop) return;
    final controller = webController;
    if (!kIsWeb && controller != null && await controller.canGoBack()) {
      await controller.goBack();
    }
  }

  Future<void> goForward() async {
    if (isLinuxDesktop) return;
    final controller = webController;
    if (!kIsWeb && controller != null && await controller.canGoForward()) {
      await controller.goForward();
    }
  }

  void dispose() {
    isLoading.dispose();
    currentTitle.dispose();
  }
}
