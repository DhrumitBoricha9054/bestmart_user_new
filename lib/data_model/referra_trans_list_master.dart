class ReferralTransListMaster {
  List<Data>? data;
  bool? success;
  int? status;
  int? totalReferralPoint;
  String? dateAndTime;
  String? referralName;

  ReferralTransListMaster(
      {this.data,
      this.success,
      this.status,
      this.totalReferralPoint,
      this.dateAndTime,
      this.referralName});

  ReferralTransListMaster.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    success = json['success'];
    status = json['status'];
    totalReferralPoint = json['total_referral_point'];
    dateAndTime = json['date_and_time'];
    referralName = json['referral_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['success'] = this.success;
    data['status'] = this.status;
    data['total_referral_point'] = this.totalReferralPoint;
    data['date_and_time'] = this.dateAndTime;
    data['referral_name'] = this.referralName;
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? type;
  String? email;
  String? avatar;
  String? avatarOriginal;
  String? address;
  String? city;
  String? country;
  String? postalCode;
  String? phone;
  String? receiverPhone;
  String? referralPoint;
  String? dateAndTime;
  String? receiverName;
  int? sharingRewardPoint;
  String? createdAt;
  int? receiverId;
  int? senderId;
  String? senderPhone;
  String? senderName;

  Data({
    this.id,
    this.name,
    this.type,
    this.email,
    this.avatar,
    this.avatarOriginal,
    this.address,
    this.city,
    this.country,
    this.postalCode,
    this.phone,
    this.referralPoint,
    this.dateAndTime,
    this.receiverName,
    this.sharingRewardPoint,
    this.receiverPhone,
    this.createdAt,
    this.receiverId,
    this.senderPhone,
    this.senderName,
    this.senderId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    type = json['type'];
    email = json['email'];
    avatar = json['avatar'];
    avatarOriginal = json['avatar_original'];
    address = json['address'];
    city = json['city'];
    country = json['country'];
    postalCode = json['postal_code'];
    phone = json['phone'];
    receiverPhone = json['receiver_phone'];
    referralPoint = json['referral_point'];
    dateAndTime = json['date_and_time'];
    receiverName = json['receiver_name'];
    sharingRewardPoint = json['sharing_reward_point'];
    createdAt = json['created_at'];
    receiverId = json['receiver_id'];
    senderId = json['sender_id'];
    senderPhone = json['sender_phone'];
    senderName = json['sender_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['type'] = this.type;
    data['email'] = this.email;
    data['avatar'] = this.avatar;
    data['avatar_original'] = this.avatarOriginal;
    data['address'] = this.address;
    data['city'] = this.city;
    data['country'] = this.country;
    data['postal_code'] = this.postalCode;
    data['phone'] = this.phone;
    data['receiver_phone'] = this.receiverPhone;
    data['referral_point'] = this.referralPoint;
    data['date_and_time'] = this.dateAndTime;
    data['receiver_name'] = this.receiverName;
    data['sharing_reward_point'] = this.sharingRewardPoint;
    data['created_at'] = this.createdAt;
    data['receiver_id'] = this.receiverId;
    data['sender_phone'] = this.senderPhone;
    data['sender_name'] = this.senderName;
    data['sender_id'] = this.senderId;
    return data;
  }
}
