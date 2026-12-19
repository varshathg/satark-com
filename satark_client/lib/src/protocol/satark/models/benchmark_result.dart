/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class BenchmarkResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BenchmarkResult._({
    required this.totalCases,
    required this.truePositives,
    required this.trueNegatives,
    required this.falsePositives,
    required this.falseNegatives,
    required this.precision,
    required this.recall,
    required this.avgLatencyMs,
    DateTime? executedAt,
  }) : executedAt = executedAt ?? DateTime.now();

  factory BenchmarkResult({
    required int totalCases,
    required int truePositives,
    required int trueNegatives,
    required int falsePositives,
    required int falseNegatives,
    required double precision,
    required double recall,
    required int avgLatencyMs,
    DateTime? executedAt,
  }) = _BenchmarkResultImpl;

  factory BenchmarkResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return BenchmarkResult(
      totalCases: jsonSerialization['totalCases'] as int,
      truePositives: jsonSerialization['truePositives'] as int,
      trueNegatives: jsonSerialization['trueNegatives'] as int,
      falsePositives: jsonSerialization['falsePositives'] as int,
      falseNegatives: jsonSerialization['falseNegatives'] as int,
      precision: (jsonSerialization['precision'] as num).toDouble(),
      recall: (jsonSerialization['recall'] as num).toDouble(),
      avgLatencyMs: jsonSerialization['avgLatencyMs'] as int,
      executedAt: jsonSerialization['executedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['executedAt'],
            ),
    );
  }

  int totalCases;

  int truePositives;

  int trueNegatives;

  int falsePositives;

  int falseNegatives;

  double precision;

  double recall;

  int avgLatencyMs;

  DateTime executedAt;

  /// Returns a shallow copy of this [BenchmarkResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BenchmarkResult copyWith({
    int? totalCases,
    int? truePositives,
    int? trueNegatives,
    int? falsePositives,
    int? falseNegatives,
    double? precision,
    double? recall,
    int? avgLatencyMs,
    DateTime? executedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BenchmarkResult',
      'totalCases': totalCases,
      'truePositives': truePositives,
      'trueNegatives': trueNegatives,
      'falsePositives': falsePositives,
      'falseNegatives': falseNegatives,
      'precision': precision,
      'recall': recall,
      'avgLatencyMs': avgLatencyMs,
      'executedAt': executedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BenchmarkResult',
      'totalCases': totalCases,
      'truePositives': truePositives,
      'trueNegatives': trueNegatives,
      'falsePositives': falsePositives,
      'falseNegatives': falseNegatives,
      'precision': precision,
      'recall': recall,
      'avgLatencyMs': avgLatencyMs,
      'executedAt': executedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BenchmarkResultImpl extends BenchmarkResult {
  _BenchmarkResultImpl({
    required int totalCases,
    required int truePositives,
    required int trueNegatives,
    required int falsePositives,
    required int falseNegatives,
    required double precision,
    required double recall,
    required int avgLatencyMs,
    DateTime? executedAt,
  }) : super._(
         totalCases: totalCases,
         truePositives: truePositives,
         trueNegatives: trueNegatives,
         falsePositives: falsePositives,
         falseNegatives: falseNegatives,
         precision: precision,
         recall: recall,
         avgLatencyMs: avgLatencyMs,
         executedAt: executedAt,
       );

  /// Returns a shallow copy of this [BenchmarkResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BenchmarkResult copyWith({
    int? totalCases,
    int? truePositives,
    int? trueNegatives,
    int? falsePositives,
    int? falseNegatives,
    double? precision,
    double? recall,
    int? avgLatencyMs,
    DateTime? executedAt,
  }) {
    return BenchmarkResult(
      totalCases: totalCases ?? this.totalCases,
      truePositives: truePositives ?? this.truePositives,
      trueNegatives: trueNegatives ?? this.trueNegatives,
      falsePositives: falsePositives ?? this.falsePositives,
      falseNegatives: falseNegatives ?? this.falseNegatives,
      precision: precision ?? this.precision,
      recall: recall ?? this.recall,
      avgLatencyMs: avgLatencyMs ?? this.avgLatencyMs,
      executedAt: executedAt ?? this.executedAt,
    );
  }
}
