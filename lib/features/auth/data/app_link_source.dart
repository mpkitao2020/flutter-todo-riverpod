import 'package:app_links/app_links.dart';

/// メールリンクの着信。テストでは差し替える。
abstract class AppLinkSource {
  Stream<Uri> get uris;

  Future<Uri?> initialUri();
}

class AppLinksAppLinkSource implements AppLinkSource {
  AppLinksAppLinkSource({AppLinks? links}) : _links = links ?? AppLinks();

  final AppLinks _links;

  @override
  Stream<Uri> get uris => _links.uriLinkStream;

  @override
  Future<Uri?> initialUri() => _links.getInitialLink();
}
