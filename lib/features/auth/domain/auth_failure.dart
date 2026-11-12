/// 画面にそのまま出せる認証エラー。
enum AuthFailureKind { notEmailLink, pendingEmailMissing }

class AuthFailure implements Exception {
  const AuthFailure(this.message, {this.kind});

  final String message;
  final AuthFailureKind? kind;

  @override
  String toString() => message;
}
