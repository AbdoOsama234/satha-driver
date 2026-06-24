enum OrderStatus {
  assigned,
  onTheWay,
  arrived,
  pickupPhotos,
  loading,
  delivered,
  deliveryPhotos,
  completed,
}

extension OrderStatusX on OrderStatus {
  /// ================== العنوان الظاهر
  String get title {
    switch (this) {
      case OrderStatus.assigned:
        return 'تم تعيين الرحلة';
      case OrderStatus.onTheWay:
        return 'في الطريق';
      case OrderStatus.arrived:
        return 'وصلت للموقع';
      case OrderStatus.pickupPhotos:
        return 'تصوير قبل الاستلام';
      case OrderStatus.loading:
        return 'جاري التحميل';
      case OrderStatus.delivered:
        return 'تم التسليم';
      case OrderStatus.deliveryPhotos:
        return 'تصوير بعد التسليم';
      case OrderStatus.completed:
        return 'اكتملت الرحلة';
    }
  }

  /// ================== نص الزر
  String get actionText {
    switch (this) {
      case OrderStatus.assigned:
        return 'ابدأ الرحلة';
      case OrderStatus.onTheWay:
        return 'وصلت للموقع';
      case OrderStatus.arrived:
        return 'تصوير قبل الاستلام';
      case OrderStatus.pickupPhotos:
        return 'تم التصوير';
      case OrderStatus.loading:
        return 'إنهاء التحميل';
      case OrderStatus.delivered:
        return 'تصوير بعد التسليم';
      case OrderStatus.deliveryPhotos:
        return 'إنهاء الرحلة';
      case OrderStatus.completed:
        return 'مكتملة';
    }
  }

  /// ================== المرحلة التالية
  OrderStatus? get next {
    switch (this) {
      case OrderStatus.assigned:
        return OrderStatus.onTheWay;
      case OrderStatus.onTheWay:
        return OrderStatus.arrived;
      case OrderStatus.arrived:
        return OrderStatus.pickupPhotos;
      case OrderStatus.pickupPhotos:
        return OrderStatus.loading;
      case OrderStatus.loading:
        return OrderStatus.delivered;
      case OrderStatus.delivered:
        return OrderStatus.deliveryPhotos;
      case OrderStatus.deliveryPhotos:
        return OrderStatus.completed;
      case OrderStatus.completed:
        return null;
    }
  }

  /// ================== هل محتاج تصوير؟
  bool get requiresPhotos =>
      this == OrderStatus.pickupPhotos ||
          this == OrderStatus.deliveryPhotos;
}
