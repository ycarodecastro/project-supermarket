//Função de limitar os texto

String limitText(String text, int limit) {
  if (text.length <= limit) return text;
  return "${text.substring(0, limit)}...";
}
