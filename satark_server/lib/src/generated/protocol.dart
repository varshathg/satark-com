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
import 'package:satark_server/src/generated/satark/models/integration_status.dart'
    as _ihfwugli;
import 'package:satark_server/src/generated/satark/models/threat_campaign.dart'
    as _ieu931x8;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iia5c0kl.BenchmarkResult>,
          _is.getType<_ifmq5sm2.IntegrationStatus>,
          _is.getType<_i1xq8xih.IntelCache>,
          _is.getType<_idsxh7hu.RadarEvent>,
          _is.getType<_i5vo6kvq.ScamReport>,
          _is.getType<_iwnc2adi.ScamScan>,
          _is.getType<_ipp8vqp3.SystemHealth>,
          _is.getType<_in7ft89z.ThreatCampaign>,
          _is.getType<_ix0vkxq3.ThreatEntity>,
          _is.getType<_iv6k1u3i.TriageRequest>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iia5c0kl.BenchmarkResult?>,
          _is.getType<_ifmq5sm2.IntegrationStatus?>,
          _is.getType<_i1xq8xih.IntelCache?>,
          _is.getType<_idsxh7hu.RadarEvent?>,
          _is.getType<_i5vo6kvq.ScamReport?>,
          _is.getType<_iwnc2adi.ScamScan?>,
          _is.getType<_ipp8vqp3.SystemHealth?>,
          _is.getType<_in7ft89z.ThreatCampaign?>,
          _is.getType<_ix0vkxq3.ThreatEntity?>,
          _is.getType<_iv6k1u3i.TriageRequest?>,
          _is.getType<List<_ieu931x8.ThreatCampaign>>,
          _is.getType<List<_ihfwugli.IntegrationStatus>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'intel_cache',
      dartName: 'IntelCache',
      schema: 'public',
      module: 'satark',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cacheKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'intel_cache__cacheKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cacheKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'intel_cache_provider_expires_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'provider',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'scam_report',
      dartName: 'ScamReport',
      schema: 'public',
      module: 'satark',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'scanId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'campaignId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'exposureLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reporterHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'scam_report_fk_0',
          columns: ['scanId'],
          referenceTable: 'scam_scan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'scam_report_fk_1',
          columns: ['campaignId'],
          referenceTable: 'threat_campaign',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'scam_report_scan_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scanId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'scam_report_campaign_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campaignId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'scam_scan',
      dartName: 'ScamScan',
      schema: 'public',
      module: 'satark',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'channel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sanitizedPreview',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rawTextHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'riskScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riskLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scamCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'killChainStage',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'tacticsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'layerScoresJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'{}\'',
        ),
        _isp.ColumnDefinition(
          name: 'actionsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'matchedCampaignId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'degradedMode',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'processingMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'scam_scan_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'scam_scan_raw_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'rawTextHash',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'scam_scan_risk_level_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riskLevel',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'threat_campaign',
      dartName: 'ThreatCampaign',
      schema: 'public',
      module: 'satark',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'fingerprintHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scamCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'samplePattern',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'senderPattern',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'domainPattern',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'vpaPattern',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSampleIntel',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'reportCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'firstSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'threat_campaign__fingerprintHash__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'fingerprintHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'threat_campaign_last_seen_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'lastSeenAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'threat_campaign_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scamCategory',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'threat_entity',
      dartName: 'ThreatEntity',
      schema: 'public',
      module: 'satark',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'entityType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'maskedValue',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'valueHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'campaignId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riskWeight',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '50',
        ),
        _isp.ColumnDefinition(
          name: 'hitCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'threat_entity_fk_0',
          columns: ['campaignId'],
          referenceTable: 'threat_campaign',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'threat_entity__valueHash__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'valueHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'threat_entity_campaign_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campaignId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'threat_entity_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entityType',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iia5c0kl.BenchmarkResult?>()) {
      return (data != null ? _iia5c0kl.BenchmarkResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifmq5sm2.IntegrationStatus?>()) {
      return (data != null ? _ifmq5sm2.IntegrationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1xq8xih.IntelCache?>()) {
      return (data != null ? _i1xq8xih.IntelCache.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idsxh7hu.RadarEvent?>()) {
      return (data != null ? _idsxh7hu.RadarEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5vo6kvq.ScamReport?>()) {
      return (data != null ? _i5vo6kvq.ScamReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwnc2adi.ScamScan?>()) {
      return (data != null ? _iwnc2adi.ScamScan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipp8vqp3.SystemHealth?>()) {
      return (data != null ? _ipp8vqp3.SystemHealth.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in7ft89z.ThreatCampaign?>()) {
      return (data != null ? _in7ft89z.ThreatCampaign.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix0vkxq3.ThreatEntity?>()) {
      return (data != null ? _ix0vkxq3.ThreatEntity.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv6k1u3i.TriageRequest?>()) {
      return (data != null ? _iv6k1u3i.TriageRequest.fromJson(data) : null)
          as T;
    }
    if (t == List<_ieu931x8.ThreatCampaign>) {
      return (data as List)
              .map((e) => deserialize<_ieu931x8.ThreatCampaign>(e))
              .toList()
          as T;
    }
    if (t == List<_ihfwugli.IntegrationStatus>) {
      return (data as List)
              .map((e) => deserialize<_ihfwugli.IntegrationStatus>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('satark', this);
    _iacs.Protocol().registerHostProtocol('satark', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i1xq8xih.IntelCache:
        return _i1xq8xih.IntelCache.t;
      case _i5vo6kvq.ScamReport:
        return _i5vo6kvq.ScamReport.t;
      case _iwnc2adi.ScamScan:
        return _iwnc2adi.ScamScan.t;
      case _in7ft89z.ThreatCampaign:
        return _in7ft89z.ThreatCampaign.t;
      case _ix0vkxq3.ThreatEntity:
        return _ix0vkxq3.ThreatEntity.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
