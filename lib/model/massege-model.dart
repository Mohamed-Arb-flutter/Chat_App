

class Massage {
  final String message;
  final String id;

  Massage({required this.message, required this.id});

  factory Massage.formjeson(dynamic doc) {
    // نأخذ البيانات كـ Map للتحقق منها بأمان
    final data = doc.data() as Map<String, dynamic>?;

    return Massage(
      // التعديل هنا: استخدام 'massage' بدلاً من 'message' ليطابق قاعدة بياناتك
      message: (data != null && data.containsKey('massage'))
          ? data['massage']
          : '',
      id: (data != null && data.containsKey('iD')) ? data['iD'] : '',
    );
  }
}
