class Tasbeeh {
  final String description;
  final String content;
  final int count;

  Tasbeeh({
    required this.description,
    required this.content,
    required this.count,
  });
}

List<Tasbeeh> tasbeehList = [
   Tasbeeh(description: "سبحان ربي الأعلي", content: "سبحان الله", count: 33),
   Tasbeeh(description: "لا حول و لا قوة الا بالله", content: "الله أكبر", count: 33),
   Tasbeeh(description: "أستغفر الله و أتوب اليه", content: "أستغفر الله", count: 33),
   Tasbeeh(description: "الحمدالله دائما و أبدا", content: "الحمدلله", count: 33),
];