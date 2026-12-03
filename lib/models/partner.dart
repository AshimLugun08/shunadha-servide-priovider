enum KycStatus {
  notSubmitted,
  pending,
  verified,
  rejected;

  static KycStatus fromJson(String? v) => switch (v) {
        'pending' => pending,
        'verified' => verified,
        'rejected' => rejected,
        _ => notSubmitted,
      };

  String toJson() => switch (this) {
        notSubmitted => 'not_submitted',
        _ => name,
      };
}

/// Service partner profile.
class Partner {
  const Partner({
    required this.id,
    required this.name,
    required this.phone,
    required this.trade,
    required this.locality,
    required this.city,
    this.businessName,
    this.avatarUrl,
    this.isOnline = false,
    this.kycStatus = KycStatus.notSubmitted,
    this.serviceRadiusKm = 10,
    this.rating = 0,
  });

  final String id;
  final String name;
  final String phone;
  final String trade;
  final String locality;
  final String city;
  final String? businessName;
  final String? avatarUrl;
  final bool isOnline;
  final KycStatus kycStatus;
  final int serviceRadiusKm;
  final double rating;

  String get firstName => name.trim().split(RegExp(r'\s+')).first;
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    return (parts.first[0] + (parts.length > 1 ? parts.last[0] : '')).toUpperCase();
  }

  String get locationLabel => '$locality, $city';

  factory Partner.fromJson(Map<String, dynamic> json) => Partner(
        id: json['id'].toString(),
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        trade: json['trade'] as String? ?? '',
        locality: json['locality'] as String? ?? '',
        city: json['city'] as String? ?? '',
        businessName: json['business_name'] as String?,
        avatarUrl: json['avatar_url'] as String?,
        isOnline: json['is_online'] as bool? ?? false,
        kycStatus: KycStatus.fromJson(json['kyc_status'] as String?),
        serviceRadiusKm: (json['service_radius_km'] as num?)?.toInt() ?? 10,
        rating: (json['rating'] as num?)?.toDouble() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'trade': trade,
        'locality': locality,
        'city': city,
        'business_name': businessName,
        'avatar_url': avatarUrl,
        'is_online': isOnline,
        'kyc_status': kycStatus.toJson(),
        'service_radius_km': serviceRadiusKm,
        'rating': rating,
      };

  Partner copyWith({bool? isOnline, KycStatus? kycStatus, String? avatarUrl}) => Partner(
        id: id,
        name: name,
        phone: phone,
        trade: trade,
        locality: locality,
        city: city,
        businessName: businessName,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        isOnline: isOnline ?? this.isOnline,
        kycStatus: kycStatus ?? this.kycStatus,
        serviceRadiusKm: serviceRadiusKm,
        rating: rating,
      );
}
