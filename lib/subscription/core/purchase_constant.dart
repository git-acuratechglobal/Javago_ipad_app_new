class PurchaseConstants {
  // Replace with your actual iOS product IDs
  static const String monthlySubscriptionId = 'monthly_subscription_plan';
  static const String yearlySubscriptionId = 'yearly_subscription_plan';

  static const List<String> subscriptionIds = [
    monthlySubscriptionId,
    yearlySubscriptionId,
  ];

  // Error messages
  static const String purchaseError = 'Failed to complete purchase';
  static const String restoreError = 'Failed to restore purchases';
  static const String fetchError = 'Failed to fetch products';
}
