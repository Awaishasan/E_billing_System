
class  Bill{
  final int id;
  final int customerId;
  final int unit_consumed;
  final  int tax;
  final  double charges;
  final double total;
  final DateTime startDate;
  final DateTime dueDate;

  Bill({
    required this.id,
    required this.customerId,
    required this.unit_consumed,
    required this.tax,
    required this.charges,
    required this.total,
    required this.startDate,
    required this.dueDate,
  });
}
