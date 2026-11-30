/// Response models for the Variable Name Converter API.

/// API Response wrapper.
class VariablenameconverterResponse {
  final String status;
  final dynamic error;
  final VariablenameconverterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VariablenameconverterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VariablenameconverterResponse.fromJson(Map<String, dynamic> json) => VariablenameconverterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VariablenameconverterData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Variable Name Converter API.

class VariablenameconverterData {
  List<VariablenameconverterDataResultsItem>? results;
  num? count;
  String? targetFormat;

  VariablenameconverterData({
    this.results,
    this.count,
    this.targetFormat,
  });

  factory VariablenameconverterData.fromJson(Map<String, dynamic> json) => VariablenameconverterData(
      results: (json['results'] as List?)?.map((e) => VariablenameconverterDataResultsItem.fromJson(e)).toList(),
      count: json['count'],
      targetFormat: json['targetFormat'],
    );
}

class VariablenameconverterDataResultsItem {
  String? original;
  String? converted;

  VariablenameconverterDataResultsItem({
    this.original,
    this.converted,
  });

  factory VariablenameconverterDataResultsItem.fromJson(Map<String, dynamic> json) => VariablenameconverterDataResultsItem(
      original: json['original'],
      converted: json['converted'],
    );
}

class VariablenameconverterRequest {
  List<String> variables;
  String to;

  VariablenameconverterRequest({
    required this.variables,
    required this.to,
  });

  Map<String, dynamic> toJson() => {
      'variables': variables,
      'to': to,
    };
}
