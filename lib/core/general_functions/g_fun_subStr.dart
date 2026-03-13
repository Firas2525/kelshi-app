String first3Chars(String? text) {
  if (text == null) return '';
  return text.length > 3 ? text.substring(0, 3) : text;
}

String firstNChars(String? text,int n) {
  if (text == null) return '';
  return text.length > n ? text.substring(0, n) : text;
}
