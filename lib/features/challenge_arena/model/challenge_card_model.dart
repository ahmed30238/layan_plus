import 'package:flutter/material.dart';

class ChallengeCardModel {
  final IconData icon;
  final String title;
  final String questions;
  final String type;
  final Color color;

  ChallengeCardModel({
    required this.icon,
    required this.title,
    required this.questions,
    required this.type,
    required this.color,
  });
}

List<ChallengeCardModel> challengeCardsList = [
  ChallengeCardModel(
    icon: Icons.quiz,
    title: 'مسابقة الأنبياء',
    questions: '3 أسئلة',
    type: 'خيارات',
    color: Colors.yellow,
  ),
  ChallengeCardModel(
    icon: Icons.link,
    title: 'وصل الكلمة',
    questions: '4 أسئلة',
    type: 'توصيل',
    color: Colors.cyan,
  ),
  ChallengeCardModel(
    icon: Icons.history_edu,
    title: 'ذاكرة التاريخ',
    questions: '3 أسئلة',
    type: 'بطاقات',
    color: Colors.green,
  ),
  ChallengeCardModel(
    icon: Icons.cached,
    title: 'عجلة الحظ',
    questions: '4 أسئلة',
    type: 'حظ',
    color: Colors.purple,
  ),
];
