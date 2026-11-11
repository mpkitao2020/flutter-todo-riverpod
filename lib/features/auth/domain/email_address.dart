/// 送信前の粗い判定。厳密な検証は Firebase に任せる。
bool looksLikeEmail(String value) {
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim());
}
