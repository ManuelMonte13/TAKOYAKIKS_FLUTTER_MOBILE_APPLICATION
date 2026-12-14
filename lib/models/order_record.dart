class OrderRecord {
  final String id, items, status, fulfillment, payment, date;
  final double total, paid;
  final String address, notes, scheduled, referenceNumber;
  const OrderRecord(this.id, this.items, this.status, this.fulfillment,
      this.payment, this.date, this.total, this.paid,
      {this.address = '',
      this.notes = '',
      this.scheduled = '',
      this.referenceNumber = ''});
  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items,
        'status': status,
        'fulfillment': fulfillment,
        'payment': payment,
        'date': date,
        'total': total,
        'paid': paid,
        'address': address,
        'notes': notes,
        'scheduled': scheduled,
        'referenceNumber': referenceNumber,
      };
  factory OrderRecord.fromJson(Map<String, dynamic> j) => OrderRecord(
        j['id'],
        j['items'],
        j['status'],
        j['fulfillment'],
        j['payment'],
        j['date'],
        (j['total'] as num).toDouble(),
        (j['paid'] as num).toDouble(),
        address: j['address'] ?? '',
        notes: j['notes'] ?? '',
        scheduled: j['scheduled'] ?? '',
        referenceNumber: j['referenceNumber'] ?? '',
      );
}
