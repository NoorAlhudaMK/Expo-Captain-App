abstract class OrderEvent {}

// حدث تبديل حالة منتج (جمع/إلغاء جمع)
class ToggleProductEvent extends OrderEvent {
  final int index;
  ToggleProductEvent({required this.index});
}

// حدث الانتقال للمرحلة التالية (مثلاً من جمع إلى في الطريق)
class ChangeOrderStageEvent extends OrderEvent {
  final String newStage;
  ChangeOrderStageEvent({required this.newStage});
}