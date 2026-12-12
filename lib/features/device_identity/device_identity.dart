class DeviceIdentity {
  const DeviceIdentity({
    required this.uuid,
    required this.createdAt,
    required this.platform,
    required this.appVersion,
  });

  final String uuid;
  final DateTime createdAt;
  final String platform;
  final String appVersion;
}
