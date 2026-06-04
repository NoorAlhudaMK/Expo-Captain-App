import 'package:flutter/material.dart';

class AppColors {
  static bool isDark = true; // 🛠️ تفعيل الوضع الداكن كافتراضي لتطبيق الكابتن

  // الألوان الأساسية للواجهة الداكنة (ثيم وياك)
  final scaffoldBackground = const Color(0xFF090D14); // لون الخلفية الرئيسي الداكن جداً
  final cardBackground = const Color(0xFF121824);     // لون البطاقات والحاويات الثابتة
  final inputFill = const Color(0xFF121824);          // لون خلفية حقول الإدخال
  final primaryGreen = const Color(0xFF00C569);       // الأخضر النيون المعتمد للرادار وحالات المتاحة
  final textMain = Colors.white;                      // لون النصوص الرئيسية
  final textSecondary = const Color(0xFF6A768A);      // لون النصوص الفرعية والأيقونات غير النشطة
  final textMuted = const Color(0xFF434E61);          // لون النصوص الباهتة والـ Hint Text

  // 🛠️ تحديث الـ Getters لتتماشى مع الهوية الداكنة الجديدة وتجنب ألوان البيج والأصفر القديمة
  Color get primary => const Color(0xFF00C569);       // جعل اللون الأساسي هو الأخضر بدلاً من الأصفر

  Color get bottomBarBackground => const Color(0xFF0D1527); // لون خلفية شريط التنقل السفلي الظاهر بالصورة

  Color get cardBorder => const Color(0xFF1A2333);    // لون الحدود الخفيفة للبطاقات (مثل حواف بطاقة الأرباح)

  Color get inputBorder => const Color(0xFF1E293B);   // لون حدود الحقول عند التركيز أو التحديد

  Color get secondaryBtnBg => const Color(0xFF1E293B); // خلفية الأزرار الثانوية الداكنة

  Color get deleteBtnBg => const Color(0xFFE11D48);    // لون الحذف أو التنبيه الأحمر الداكن المتناسق مع الليل

  Color get radarActiveRing => const Color(0x1A00C569); // لون الهالة الشفافة المحيطة بزر الرادار الأخضر
}