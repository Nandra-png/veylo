String relativeTime(DateTime time) {
  final diff = DateTime.now().difference(time);
  if (diff.inMinutes < 1) return 'Baru saja';
  if (diff.inMinutes < 60) return '${diff.inMinutes} mnt lalu';
  if (diff.inHours < 24) return '${diff.inHours} jam lalu';
  if (diff.inDays < 7) return '${diff.inDays} hari lalu';
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${time.day} ${months[time.month - 1]}';
}

String hostOf(String value) {
  final raw = value.trim();
  final uri = Uri.tryParse(
    raw.contains('://') ? raw : 'https://$raw',
  );
  final host = uri?.host ?? raw;
  if (host.isEmpty) return raw;
  return host.startsWith('www.') ? host.substring(4) : host;
}
