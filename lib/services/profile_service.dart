class VehicleLogModel {
  final String vehicleNumber;
  final int slotId;
  final String entryTime;
  final String exitTime;
  final String status;

  VehicleLogModel({
    required this.vehicleNumber,
    required this.slotId,
    required this.entryTime,
    required this.exitTime,
    required this.status,
  });

  factory VehicleLogModel.fromJson(
      Map<String, dynamic> json) {
    return VehicleLogModel(
      vehicleNumber: json["vehicle_number"],
      slotId: json["slot_id"],
      entryTime: json["entry_time"],
      exitTime: json["exit_time"],
      status: json["status"],
    );
  }
}