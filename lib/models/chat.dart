class Chat {
  final String name;
  final String message;
  final String time;
  final String image;
  final int unread;
  Chat({
    required this.name,
    required this.message,
    required this.time,
    required this.image,
    this.unread = 0,
  });
}
