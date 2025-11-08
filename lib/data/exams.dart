import '../models/exam.dart';

final exams = [
  // ---- ПОМИНАТИ ----
  Exam(
    subject: 'Мобилни Информациски Системи',
    dateTime: DateTime(2025, 1, 25, 9, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subject: 'Веб Програмирање',
    dateTime: DateTime(2025, 2, 2, 12, 0),
    rooms: ['Амфитеатар'],
  ),
  Exam(
    subject: 'Бази на Податоци',
    dateTime: DateTime(2025, 2, 5, 10, 0),
    rooms: ['Лаб 1'],
  ),
  Exam(
    subject: 'Алгоритми и Структури на Податоци',
    dateTime: DateTime(2025, 3, 1, 9, 30),
    rooms: ['А1'],
  ),
  Exam(
    subject: 'Информациска Безбедност',
    dateTime: DateTime(2025, 4, 2, 11, 0),
    rooms: ['Лаб 4'],
  ),

  // ---- ИДНИ ----
  Exam(
    subject: 'Машинско Учење',
    dateTime: DateTime(2025, 12, 10, 10, 0),
    rooms: ['А2'],
  ),
  Exam(
    subject: 'Оперативни Системи',
    dateTime: DateTime(2025, 12, 12, 9, 0),
    rooms: ['Лаб 1'],
  ),
  Exam(
    subject: 'Вештачка Интелигенција',
    dateTime: DateTime(2025, 12, 15, 11, 0),
    rooms: ['Амфитеатар 2'],
  ),
  Exam(
    subject: 'Компјутерски Мрежи',
    dateTime: DateTime(2025, 12, 17, 13, 0),
    rooms: ['Лаб 5'],
  ),
  Exam(
    subject: 'Објектно Ориентирано Програмирање',
    dateTime: DateTime(2025, 12, 20, 12, 0),
    rooms: ['Лаб 2'],
  ),
];
