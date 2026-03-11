import 'package:json_annotation/json_annotation.dart';

part 'referral_data_model.g.dart';

/// Data model for referral information
@JsonSerializable()
class ReferralData {
  final String? referralCode;
  final String? source;
  final bool isUsed;
  final DateTime? timestamp;
  final String? installReferrer;
  final int? clickTimestamp;
  final int? installBeginTimestamp;
  final String? installVersion;

  const ReferralData({
    this.referralCode,
    this.source,
    this.isUsed = false,
    this.timestamp,
    this.installReferrer,
    this.clickTimestamp,
    this.installBeginTimestamp,
    this.installVersion,
  });

  factory ReferralData.fromJson(Map<String, dynamic> json) =>
      _$ReferralDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralDataToJson(this);

  ReferralData copyWith({
    String? referralCode,
    String? source,
    bool? isUsed,
    DateTime? timestamp,
    String? installReferrer,
    int? clickTimestamp,
    int? installBeginTimestamp,
    String? installVersion,
  }) {
    return ReferralData(
      referralCode: referralCode ?? this.referralCode,
      source: source ?? this.source,
      isUsed: isUsed ?? this.isUsed,
      timestamp: timestamp ?? this.timestamp,
      installReferrer: installReferrer ?? this.installReferrer,
      clickTimestamp: clickTimestamp ?? this.clickTimestamp,
      installBeginTimestamp:
          installBeginTimestamp ?? this.installBeginTimestamp,
      installVersion: installVersion ?? this.installVersion,
    );
  }

  @override
  String toString() {
    return 'ReferralData(referralCode: $referralCode, source: $source, isUsed: $isUsed, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralData &&
        other.referralCode == referralCode &&
        other.source == source &&
        other.isUsed == isUsed &&
        other.timestamp == timestamp &&
        other.installReferrer == installReferrer &&
        other.clickTimestamp == clickTimestamp &&
        other.installBeginTimestamp == installBeginTimestamp &&
        other.installVersion == installVersion;
  }

  @override
  int get hashCode {
    return referralCode.hashCode ^
        source.hashCode ^
        isUsed.hashCode ^
        timestamp.hashCode ^
        installReferrer.hashCode ^
        clickTimestamp.hashCode ^
        installBeginTimestamp.hashCode ^
        installVersion.hashCode;
  }
}

/// Data model for referral rewards
@JsonSerializable()
class ReferralReward {
  final String id;
  final String referrerId;
  final String refereeId;
  final String referralCode;
  final double rewardAmount;
  final String rewardType;
  final String status;
  final DateTime createdAt;
  final DateTime? processedAt;
  final String? description;

  const ReferralReward({
    required this.id,
    required this.referrerId,
    required this.refereeId,
    required this.referralCode,
    required this.rewardAmount,
    required this.rewardType,
    required this.status,
    required this.createdAt,
    this.processedAt,
    this.description,
  });

  factory ReferralReward.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralRewardToJson(this);

  ReferralReward copyWith({
    String? id,
    String? referrerId,
    String? refereeId,
    String? referralCode,
    double? rewardAmount,
    String? rewardType,
    String? status,
    DateTime? createdAt,
    DateTime? processedAt,
    String? description,
  }) {
    return ReferralReward(
      id: id ?? this.id,
      referrerId: referrerId ?? this.referrerId,
      refereeId: refereeId ?? this.refereeId,
      referralCode: referralCode ?? this.referralCode,
      rewardAmount: rewardAmount ?? this.rewardAmount,
      rewardType: rewardType ?? this.rewardType,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      processedAt: processedAt ?? this.processedAt,
      description: description ?? this.description,
    );
  }

  @override
  String toString() {
    return 'ReferralReward(id: $id, referrerId: $referrerId, refereeId: $refereeId, referralCode: $referralCode, rewardAmount: $rewardAmount, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralReward &&
        other.id == id &&
        other.referrerId == referrerId &&
        other.refereeId == refereeId &&
        other.referralCode == referralCode &&
        other.rewardAmount == rewardAmount &&
        other.rewardType == rewardType &&
        other.status == status &&
        other.createdAt == createdAt &&
        other.processedAt == processedAt &&
        other.description == description;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        referrerId.hashCode ^
        refereeId.hashCode ^
        referralCode.hashCode ^
        rewardAmount.hashCode ^
        rewardType.hashCode ^
        status.hashCode ^
        createdAt.hashCode ^
        processedAt.hashCode ^
        description.hashCode;
  }
}

/// Data model for referral statistics
@JsonSerializable()
class ReferralStats {
  final int totalReferrals;
  final int successfulReferrals;
  final int pendingReferrals;
  final double totalRewards;
  final double pendingRewards;
  final double claimedRewards;
  final DateTime lastUpdated;

  const ReferralStats({
    required this.totalReferrals,
    required this.successfulReferrals,
    required this.pendingReferrals,
    required this.totalRewards,
    required this.pendingRewards,
    required this.claimedRewards,
    required this.lastUpdated,
  });

  factory ReferralStats.fromJson(Map<String, dynamic> json) =>
      _$ReferralStatsFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralStatsToJson(this);

  ReferralStats copyWith({
    int? totalReferrals,
    int? successfulReferrals,
    int? pendingReferrals,
    double? totalRewards,
    double? pendingRewards,
    double? claimedRewards,
    DateTime? lastUpdated,
  }) {
    return ReferralStats(
      totalReferrals: totalReferrals ?? this.totalReferrals,
      successfulReferrals: successfulReferrals ?? this.successfulReferrals,
      pendingReferrals: pendingReferrals ?? this.pendingReferrals,
      totalRewards: totalRewards ?? this.totalRewards,
      pendingRewards: pendingRewards ?? this.pendingRewards,
      claimedRewards: claimedRewards ?? this.claimedRewards,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  String toString() {
    return 'ReferralStats(totalReferrals: $totalReferrals, successfulReferrals: $successfulReferrals, pendingReferrals: $pendingReferrals, totalRewards: $totalRewards)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralStats &&
        other.totalReferrals == totalReferrals &&
        other.successfulReferrals == successfulReferrals &&
        other.pendingReferrals == pendingReferrals &&
        other.totalRewards == totalRewards &&
        other.pendingRewards == pendingRewards &&
        other.claimedRewards == claimedRewards &&
        other.lastUpdated == lastUpdated;
  }

  @override
  int get hashCode {
    return totalReferrals.hashCode ^
        successfulReferrals.hashCode ^
        pendingReferrals.hashCode ^
        totalRewards.hashCode ^
        pendingRewards.hashCode ^
        claimedRewards.hashCode ^
        lastUpdated.hashCode;
  }
}

/// Data model for referral links
@JsonSerializable()
class ReferralLink {
  final String referralCode;
  final String shortLink;
  final String fullLink;
  final DateTime createdAt;
  final int clickCount;
  final int installCount;
  final bool isActive;

  const ReferralLink({
    required this.referralCode,
    required this.shortLink,
    required this.fullLink,
    required this.createdAt,
    required this.clickCount,
    required this.installCount,
    required this.isActive,
  });

  factory ReferralLink.fromJson(Map<String, dynamic> json) =>
      _$ReferralLinkFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralLinkToJson(this);

  ReferralLink copyWith({
    String? referralCode,
    String? shortLink,
    String? fullLink,
    DateTime? createdAt,
    int? clickCount,
    int? installCount,
    bool? isActive,
  }) {
    return ReferralLink(
      referralCode: referralCode ?? this.referralCode,
      shortLink: shortLink ?? this.shortLink,
      fullLink: fullLink ?? this.fullLink,
      createdAt: createdAt ?? this.createdAt,
      clickCount: clickCount ?? this.clickCount,
      installCount: installCount ?? this.installCount,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ReferralLink(referralCode: $referralCode, shortLink: $shortLink, fullLink: $fullLink, clickCount: $clickCount, installCount: $installCount, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralLink &&
        other.referralCode == referralCode &&
        other.shortLink == shortLink &&
        other.fullLink == fullLink &&
        other.createdAt == createdAt &&
        other.clickCount == clickCount &&
        other.installCount == installCount &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return referralCode.hashCode ^
        shortLink.hashCode ^
        fullLink.hashCode ^
        createdAt.hashCode ^
        clickCount.hashCode ^
        installCount.hashCode ^
        isActive.hashCode;
  }
}
