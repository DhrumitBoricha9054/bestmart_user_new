// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralData _$ReferralDataFromJson(Map<String, dynamic> json) => ReferralData(
      referralCode: json['referralCode'] as String?,
      source: json['source'] as String?,
      isUsed: json['isUsed'] as bool? ?? false,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
      installReferrer: json['installReferrer'] as String?,
      clickTimestamp: (json['clickTimestamp'] as num?)?.toInt(),
      installBeginTimestamp: (json['installBeginTimestamp'] as num?)?.toInt(),
      installVersion: json['installVersion'] as String?,
    );

Map<String, dynamic> _$ReferralDataToJson(ReferralData instance) =>
    <String, dynamic>{
      'referralCode': instance.referralCode,
      'source': instance.source,
      'isUsed': instance.isUsed,
      'timestamp': instance.timestamp?.toIso8601String(),
      'installReferrer': instance.installReferrer,
      'clickTimestamp': instance.clickTimestamp,
      'installBeginTimestamp': instance.installBeginTimestamp,
      'installVersion': instance.installVersion,
    };

ReferralReward _$ReferralRewardFromJson(Map<String, dynamic> json) =>
    ReferralReward(
      id: json['id'] as String,
      referrerId: json['referrerId'] as String,
      refereeId: json['refereeId'] as String,
      referralCode: json['referralCode'] as String,
      rewardAmount: (json['rewardAmount'] as num).toDouble(),
      rewardType: json['rewardType'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      processedAt: json['processedAt'] == null
          ? null
          : DateTime.parse(json['processedAt'] as String),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ReferralRewardToJson(ReferralReward instance) =>
    <String, dynamic>{
      'id': instance.id,
      'referrerId': instance.referrerId,
      'refereeId': instance.refereeId,
      'referralCode': instance.referralCode,
      'rewardAmount': instance.rewardAmount,
      'rewardType': instance.rewardType,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'processedAt': instance.processedAt?.toIso8601String(),
      'description': instance.description,
    };

ReferralStats _$ReferralStatsFromJson(Map<String, dynamic> json) =>
    ReferralStats(
      totalReferrals: (json['totalReferrals'] as num).toInt(),
      successfulReferrals: (json['successfulReferrals'] as num).toInt(),
      pendingReferrals: (json['pendingReferrals'] as num).toInt(),
      totalRewards: (json['totalRewards'] as num).toDouble(),
      pendingRewards: (json['pendingRewards'] as num).toDouble(),
      claimedRewards: (json['claimedRewards'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$ReferralStatsToJson(ReferralStats instance) =>
    <String, dynamic>{
      'totalReferrals': instance.totalReferrals,
      'successfulReferrals': instance.successfulReferrals,
      'pendingReferrals': instance.pendingReferrals,
      'totalRewards': instance.totalRewards,
      'pendingRewards': instance.pendingRewards,
      'claimedRewards': instance.claimedRewards,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };

ReferralLink _$ReferralLinkFromJson(Map<String, dynamic> json) => ReferralLink(
      referralCode: json['referralCode'] as String,
      shortLink: json['shortLink'] as String,
      fullLink: json['fullLink'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      clickCount: (json['clickCount'] as num).toInt(),
      installCount: (json['installCount'] as num).toInt(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$ReferralLinkToJson(ReferralLink instance) =>
    <String, dynamic>{
      'referralCode': instance.referralCode,
      'shortLink': instance.shortLink,
      'fullLink': instance.fullLink,
      'createdAt': instance.createdAt.toIso8601String(),
      'clickCount': instance.clickCount,
      'installCount': instance.installCount,
      'isActive': instance.isActive,
    };
