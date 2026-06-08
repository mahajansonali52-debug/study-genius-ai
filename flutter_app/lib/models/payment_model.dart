class Payment {
  final String paymentId;
  final String userId;
  final double amount;
  final String plan; // 'monthly' or 'yearly'
  final String gateway; // 'razorpay', 'google_play', 'upi'
  final String status; // 'pending', 'success', 'failed', 'cancelled'
  final DateTime paymentDate;
  final String? razorpayOrderId;
  final String? razorpayPaymentId;
  final String? razorpaySignature;
  final String? receiptUrl;
  final String? failureReason;
  final Map<String, dynamic>? metadata;

  Payment({
    required this.paymentId,
    required this.userId,
    required this.amount,
    required this.plan,
    required this.gateway,
    required this.status,
    required this.paymentDate,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.razorpaySignature,
    this.receiptUrl,
    this.failureReason,
    this.metadata,
  });

  bool get isSuccessful => status == 'success';
  bool get isPending => status == 'pending';
  bool get isFailed => status == 'failed';

  Map<String, dynamic> toJson() {
    return {
      'paymentId': paymentId,
      'userId': userId,
      'amount': amount,
      'plan': plan,
      'gateway': gateway,
      'status': status,
      'paymentDate': paymentDate.toIso8601String(),
      'razorpayOrderId': razorpayOrderId,
      'razorpayPaymentId': razorpayPaymentId,
      'razorpaySignature': razorpaySignature,
      'receiptUrl': receiptUrl,
      'failureReason': failureReason,
      'metadata': metadata,
    };
  }

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      paymentId: json['paymentId'] ?? '',
      userId: json['userId'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      plan: json['plan'] ?? '',
      gateway: json['gateway'] ?? '',
      status: json['status'] ?? 'pending',
      paymentDate: json['paymentDate'] != null
          ? DateTime.parse(json['paymentDate'])
          : DateTime.now(),
      razorpayOrderId: json['razorpayOrderId'],
      razorpayPaymentId: json['razorpayPaymentId'],
      razorpaySignature: json['razorpaySignature'],
      receiptUrl: json['receiptUrl'],
      failureReason: json['failureReason'],
      metadata: json['metadata'],
    );
  }
}

class Subscription {
  final String subscriptionId;
  final String userId;
  final String planId;
  final String planName;
  final double planPrice;
  final String billingCycle; // 'monthly' or 'yearly'
  final String status; // 'active', 'cancelled', 'expired'
  final DateTime startDate;
  final DateTime? endDate;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final List<Payment> payments;

  Subscription({
    required this.subscriptionId,
    required this.userId,
    required this.planId,
    required this.planName,
    required this.planPrice,
    required this.billingCycle,
    required this.status,
    required this.startDate,
    this.endDate,
    this.cancelledAt,
    this.cancellationReason,
    this.payments = const [],
  });

  bool get isActive => status == 'active' && (endDate == null || endDate!.isAfter(DateTime.now()));
  bool get isCancelled => status == 'cancelled';
  bool get isExpired => status == 'expired' || (endDate != null && endDate!.isBefore(DateTime.now()));

  int get daysRemaining {
    if (endDate == null) return -1;
    return endDate!.difference(DateTime.now()).inDays;
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriptionId': subscriptionId,
      'userId': userId,
      'planId': planId,
      'planName': planName,
      'planPrice': planPrice,
      'billingCycle': billingCycle,
      'status': status,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'cancelledAt': cancelledAt?.toIso8601String(),
      'cancellationReason': cancellationReason,
      'payments': payments.map((p) => p.toJson()).toList(),
    };
  }

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      subscriptionId: json['subscriptionId'] ?? '',
      userId: json['userId'] ?? '',
      planId: json['planId'] ?? '',
      planName: json['planName'] ?? '',
      planPrice: (json['planPrice'] as num?)?.toDouble() ?? 0.0,
      billingCycle: json['billingCycle'] ?? 'monthly',
      status: json['status'] ?? 'active',
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'])
          : DateTime.now(),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      cancelledAt: json['cancelledAt'] != null
          ? DateTime.parse(json['cancelledAt'])
          : null,
      cancellationReason: json['cancellationReason'],
      payments: List<Payment>.from(
        (json['payments'] as List?)?.map((p) => Payment.fromJson(p)) ?? [],
      ),
    );
  }
}
