class ProfileHeader {
  final String fullName;
  final String mobile;

  ProfileHeader({
    required this.fullName,
    required this.mobile,
  });

  factory ProfileHeader.fromJson(Map<String, dynamic> json) {
    return ProfileHeader(
      fullName: json['full_name'],
      mobile: json['mobile'],
    );
  }
}