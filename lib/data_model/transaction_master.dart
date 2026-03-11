class TransactionMaster {
  bool? result;
  TransactionData? data;
  String? message;

  TransactionMaster({this.result, this.data, this.message});

  TransactionMaster.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    data = json['data'] != null ? new TransactionData.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['result'] = this.result;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class TransactionData {
  int? id;
  String? email;
  String? referredBy;
  String? provider;
  String? providerId;
  String? refreshToken;
  String? accessToken;
  String? userType;
  String? name;
  String? emailVerifiedAt;
  String? verificationCode;
  String? newEmailVerificiationCode;
  String? deviceToken;
  String? avatar;
  String? avatarOriginal;
  String? address;
  String? country;
  String? state;
  String? city;
  String? postalCode;
  String? latitude;
  String? longitude;
  String? district;
  String? staffPincode;
  String? staffDistrict;
  String? staffState;
  String? phone;
  int? balance;
  int? banned;
  String? referralCode;
  int? rewardPoints;
  String? customerPackageId;
  String? sellerPackageId;
  int? remainingUploads;
  int? isDeleted;
  String? createdAt;
  String? updatedAt;

  TransactionData(
      {this.id,
        this.email,
        this.referredBy,
        this.provider,
        this.providerId,
        this.refreshToken,
        this.accessToken,
        this.userType,
        this.name,
        this.emailVerifiedAt,
        this.verificationCode,
        this.newEmailVerificiationCode,
        this.deviceToken,
        this.avatar,
        this.avatarOriginal,
        this.address,
        this.country,
        this.state,
        this.city,
        this.postalCode,
        this.latitude,
        this.longitude,
        this.district,
        this.staffPincode,
        this.staffDistrict,
        this.staffState,
        this.phone,
        this.balance,
        this.banned,
        this.referralCode,
        this.rewardPoints,
        this.customerPackageId,
        this.sellerPackageId,
        this.remainingUploads,
        this.isDeleted,
        this.createdAt,
        this.updatedAt});

  TransactionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    referredBy = json['referred_by'];
    provider = json['provider'];
    providerId = json['provider_id'];
    refreshToken = json['refresh_token'];
    accessToken = json['access_token'];
    userType = json['user_type'];
    name = json['name'];
    emailVerifiedAt = json['email_verified_at'];
    verificationCode = json['verification_code'];
    newEmailVerificiationCode = json['new_email_verificiation_code'];
    deviceToken = json['device_token'];
    avatar = json['avatar'];
    avatarOriginal = json['avatar_original'];
    address = json['address'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    postalCode = json['postal_code'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    district = json['district'];
    staffPincode = json['staff_pincode'];
    staffDistrict = json['staff_district'];
    staffState = json['staff_state'];
    phone = json['phone'];
    balance = json['balance'];
    banned = json['banned'];
    referralCode = json['referral_code'];
    rewardPoints = json['reward_points'];
    customerPackageId = json['customer_package_id'];
    sellerPackageId = json['seller_package_id'];
    remainingUploads = json['remaining_uploads'];
    isDeleted = json['is_deleted'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['referred_by'] = this.referredBy;
    data['provider'] = this.provider;
    data['provider_id'] = this.providerId;
    data['refresh_token'] = this.refreshToken;
    data['access_token'] = this.accessToken;
    data['user_type'] = this.userType;
    data['name'] = this.name;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['verification_code'] = this.verificationCode;
    data['new_email_verificiation_code'] = this.newEmailVerificiationCode;
    data['device_token'] = this.deviceToken;
    data['avatar'] = this.avatar;
    data['avatar_original'] = this.avatarOriginal;
    data['address'] = this.address;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city'] = this.city;
    data['postal_code'] = this.postalCode;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['district'] = this.district;
    data['staff_pincode'] = this.staffPincode;
    data['staff_district'] = this.staffDistrict;
    data['staff_state'] = this.staffState;
    data['phone'] = this.phone;
    data['balance'] = this.balance;
    data['banned'] = this.banned;
    data['referral_code'] = this.referralCode;
    data['reward_points'] = this.rewardPoints;
    data['customer_package_id'] = this.customerPackageId;
    data['seller_package_id'] = this.sellerPackageId;
    data['remaining_uploads'] = this.remainingUploads;
    data['is_deleted'] = this.isDeleted;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
