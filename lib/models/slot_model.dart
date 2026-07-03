class SlotModel {
  final int id;
  final String slotNumber;
  final String status;

  SlotModel({
    required this.id,
    required this.slotNumber,
    required this.status,
  });

  factory SlotModel.fromJson(
      Map<String, dynamic> json) {
    return SlotModel(
      id: json['id'],
      slotNumber: json['slot_number'],
      status: json['status'],
    );
  }
}