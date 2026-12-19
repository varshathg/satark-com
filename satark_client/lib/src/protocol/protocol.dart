/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:satark_client/src/protocol/satark/models/integration_status.dart'
    as _i29rnd56;
import 'package:satark_client/src/protocol/satark/models/threat_campaign.dart'
    as _i8v7dwfd;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'satark/models/benchmark_result.dart' as _iia5c0kl;
import 'satark/models/integration_status.dart' as _ifmq5sm2;
import 'satark/models/intel_cache.dart' as _i1xq8xih;
import 'satark/models/radar_event.dart' as _idsxh7hu;
import 'satark/models/scam_report.dart' as _i5vo6kvq;
import 'satark/models/scam_scan.dart' as _iwnc2adi;
import 'satark/models/system_health.dart' as _ipp8vqp3;
import 'satark/models/threat_campaign.dart' as _in7ft89z;
import 'satark/models/threat_entity.dart' as _ix0vkxq3;
import 'satark/models/triage_request.dart' as _iv6k1u3i;
export 'greetings/greeting.dart';
export 'satark/models/benchmark_result.dart';
export 'satark/models/integration_status.dart';
export 'satark/models/intel_cache.dart';
export 'satark/models/radar_event.dart';
export 'satark/models/scam_report.dart';
export 'satark/models/scam_scan.dart';
export 'satark/models/system_health.dart';
export 'satark/models/threat_campaign.dart';
export 'satark/models/threat_entity.dart';
export 'satark/models/triage_request.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iia5c0kl.BenchmarkResult>,
          _isc.getType<_ifmq5sm2.IntegrationStatus>,
          _isc.getType<_i1xq8xih.IntelCache>,
          _isc.getType<_idsxh7hu.RadarEvent>,
          _isc.getType<_i5vo6kvq.ScamReport>,
          _isc.getType<_iwnc2adi.ScamScan>,
          _isc.getType<_ipp8vqp3.SystemHealth>,
          _isc.getType<_in7ft89z.ThreatCampaign>,
          _isc.getType<_ix0vkxq3.ThreatEntity>,
          _isc.getType<_iv6k1u3i.TriageRequest>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iia5c0kl.BenchmarkResult?>,
          _isc.getType<_ifmq5sm2.IntegrationStatus?>,
          _isc.getType<_i1xq8xih.IntelCache?>,
          _isc.getType<_idsxh7hu.RadarEvent?>,
          _isc.getType<_i5vo6kvq.ScamReport?>,
          _isc.getType<_iwnc2adi.ScamScan?>,
          _isc.getType<_ipp8vqp3.SystemHealth?>,
          _isc.getType<_in7ft89z.ThreatCampaign?>,
          _isc.getType<_ix0vkxq3.ThreatEntity?>,
          _isc.getType<_iv6k1u3i.TriageRequest?>,
          _isc.getType<List<_i8v7dwfd.ThreatCampaign>>,
          _isc.getType<List<_i29rnd56.IntegrationStatus>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'BenchmarkResult',
          'IntegrationStatus',
          'IntelCache',
          'RadarEvent',
          'ScamReport',
          'ScamScan',
          'SystemHealth',
          'ThreatCampaign',
          'ThreatEntity',
          'TriageRequest',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iia5c0kl.BenchmarkResult) {
      return _iia5c0kl.BenchmarkResult.fromJson(data) as T;
    }
    if (t == _ifmq5sm2.IntegrationStatus) {
      return _ifmq5sm2.IntegrationStatus.fromJson(data) as T;
    }
    if (t == _i1xq8xih.IntelCache) {
      return _i1xq8xih.IntelCache.fromJson(data) as T;
    }
    if (t == _idsxh7hu.RadarEvent) {
      return _idsxh7hu.RadarEvent.fromJson(data) as T;
    }
    if (t == _i5vo6kvq.ScamReport) {
      return _i5vo6kvq.ScamReport.fromJson(data) as T;
    }
    if (t == _iwnc2adi.ScamScan) {
      return _iwnc2adi.ScamScan.fromJson(data) as T;
    }
    if (t == _ipp8vqp3.SystemHealth) {
      return _ipp8vqp3.SystemHealth.fromJson(data) as T;
    }
    if (t == _in7ft89z.ThreatCampaign) {
      return _in7ft89z.ThreatCampaign.fromJson(data) as T;
    }
    if (t == _ix0vkxq3.ThreatEntity) {
      return _ix0vkxq3.ThreatEntity.fromJson(data) as T;
    }
    if (t == _iv6k1u3i.TriageRequest) {
      return _iv6k1u3i.TriageRequest.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iia5c0kl.BenchmarkResult?>()) {
      return (data != null ? _iia5c0kl.BenchmarkResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifmq5sm2.IntegrationStatus?>()) {
      return (data != null ? _ifmq5sm2.IntegrationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1xq8xih.IntelCache?>()) {
      return (data != null ? _i1xq8xih.IntelCache.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idsxh7hu.RadarEvent?>()) {
      return (data != null ? _idsxh7hu.RadarEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5vo6kvq.ScamReport?>()) {
      return (data != null ? _i5vo6kvq.ScamReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwnc2adi.ScamScan?>()) {
      return (data != null ? _iwnc2adi.ScamScan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipp8vqp3.SystemHealth?>()) {
      return (data != null ? _ipp8vqp3.SystemHealth.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in7ft89z.ThreatCampaign?>()) {
      return (data != null ? _in7ft89z.ThreatCampaign.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix0vkxq3.ThreatEntity?>()) {
      return (data != null ? _ix0vkxq3.ThreatEntity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv6k1u3i.TriageRequest?>()) {
      return (data != null ? _iv6k1u3i.TriageRequest.fromJson(data) : null)
          as T;
    }
    if (t == List<_i8v7dwfd.ThreatCampaign>) {
      return (data as List)
              .map((e) => deserialize<_i8v7dwfd.ThreatCampaign>(e))
              .toList()
          as T;
    }
    if (t == List<_i29rnd56.IntegrationStatus>) {
      return (data as List)
              .map((e) => deserialize<_i29rnd56.IntegrationStatus>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _iia5c0kl.BenchmarkResult => 'BenchmarkResult',
      _ifmq5sm2.IntegrationStatus => 'IntegrationStatus',
      _i1xq8xih.IntelCache => 'IntelCache',
      _idsxh7hu.RadarEvent => 'RadarEvent',
      _i5vo6kvq.ScamReport => 'ScamReport',
      _iwnc2adi.ScamScan => 'ScamScan',
      _ipp8vqp3.SystemHealth => 'SystemHealth',
      _in7ft89z.ThreatCampaign => 'ThreatCampaign',
      _ix0vkxq3.ThreatEntity => 'ThreatEntity',
      _iv6k1u3i.TriageRequest => 'TriageRequest',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('satark.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iia5c0kl.BenchmarkResult():
        return 'BenchmarkResult';
      case _ifmq5sm2.IntegrationStatus():
        return 'IntegrationStatus';
      case _i1xq8xih.IntelCache():
        return 'IntelCache';
      case _idsxh7hu.RadarEvent():
        return 'RadarEvent';
      case _i5vo6kvq.ScamReport():
        return 'ScamReport';
      case _iwnc2adi.ScamScan():
        return 'ScamScan';
      case _ipp8vqp3.SystemHealth():
        return 'SystemHealth';
      case _in7ft89z.ThreatCampaign():
        return 'ThreatCampaign';
      case _ix0vkxq3.ThreatEntity():
        return 'ThreatEntity';
      case _iv6k1u3i.TriageRequest():
        return 'TriageRequest';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'BenchmarkResult') {
      return deserialize<_iia5c0kl.BenchmarkResult>(data['data']);
    }
    if (dataClassName == 'IntegrationStatus') {
      return deserialize<_ifmq5sm2.IntegrationStatus>(data['data']);
    }
    if (dataClassName == 'IntelCache') {
      return deserialize<_i1xq8xih.IntelCache>(data['data']);
    }
    if (dataClassName == 'RadarEvent') {
      return deserialize<_idsxh7hu.RadarEvent>(data['data']);
    }
    if (dataClassName == 'ScamReport') {
      return deserialize<_i5vo6kvq.ScamReport>(data['data']);
    }
    if (dataClassName == 'ScamScan') {
      return deserialize<_iwnc2adi.ScamScan>(data['data']);
    }
    if (dataClassName == 'SystemHealth') {
      return deserialize<_ipp8vqp3.SystemHealth>(data['data']);
    }
    if (dataClassName == 'ThreatCampaign') {
      return deserialize<_in7ft89z.ThreatCampaign>(data['data']);
    }
    if (dataClassName == 'ThreatEntity') {
      return deserialize<_ix0vkxq3.ThreatEntity>(data['data']);
    }
    if (dataClassName == 'TriageRequest') {
      return deserialize<_iv6k1u3i.TriageRequest>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('satark', this);
    _iacc.Protocol().registerHostProtocol('satark', this);
  }

  @override
  String getModuleName() => 'satark';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
