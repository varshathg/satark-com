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

abstract class TriageRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TriageRequest._({
    required this.channel,
    required this.inputType,
    required this.content,
    this.sender,
    this.emailHeaders,
    this.mediaStoragePath,
    this.languageHint,
  });

  factory TriageRequest({
    required String channel,
    required String inputType,
    required String content,
    String? sender,
    String? emailHeaders,
    String? mediaStoragePath,
    String? languageHint,
  }) = _TriageRequestImpl;

  factory TriageRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return TriageRequest(
      channel: jsonSerialization['channel'] as String,
      inputType: jsonSerialization['inputType'] as String,
      content: jsonSerialization['content'] as String,
      sender: jsonSerialization['sender'] as String?,
      emailHeaders: jsonSerialization['emailHeaders'] as String?,
      mediaStoragePath: jsonSerialization['mediaStoragePath'] as String?,
      languageHint: jsonSerialization['languageHint'] as String?,
    );
  }

  String channel;

  String inputType;

  String content;

  String? sender;

  String? emailHeaders;

  String? mediaStoragePath;

  String? languageHint;

  /// Returns a shallow copy of this [TriageRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TriageRequest copyWith({
    String? channel,
    String? inputType,
    String? content,
    String? sender,
    String? emailHeaders,
    String? mediaStoragePath,
    String? languageHint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TriageRequest',
      'channel': channel,
      'inputType': inputType,
      'content': content,
      if (sender != null) 'sender': sender,
      if (emailHeaders != null) 'emailHeaders': emailHeaders,
      if (mediaStoragePath != null) 'mediaStoragePath': mediaStoragePath,
      if (languageHint != null) 'languageHint': languageHint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TriageRequest',
      'channel': channel,
      'inputType': inputType,
      'content': content,
      if (sender != null) 'sender': sender,
      if (emailHeaders != null) 'emailHeaders': emailHeaders,
      if (mediaStoragePath != null) 'mediaStoragePath': mediaStoragePath,
      if (languageHint != null) 'languageHint': languageHint,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TriageRequestImpl extends TriageRequest {
  _TriageRequestImpl({
    required String channel,
    required String inputType,
    required String content,
    String? sender,
    String? emailHeaders,
    String? mediaStoragePath,
    String? languageHint,
  }) : super._(
         channel: channel,
         inputType: inputType,
         content: content,
         sender: sender,
         emailHeaders: emailHeaders,
         mediaStoragePath: mediaStoragePath,
         languageHint: languageHint,
       );

  /// Returns a shallow copy of this [TriageRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TriageRequest copyWith({
    String? channel,
    String? inputType,
    String? content,
    Object? sender = _Undefined,
    Object? emailHeaders = _Undefined,
    Object? mediaStoragePath = _Undefined,
    Object? languageHint = _Undefined,
  }) {
    return TriageRequest(
      channel: channel ?? this.channel,
      inputType: inputType ?? this.inputType,
      content: content ?? this.content,
      sender: sender is String? ? sender : this.sender,
      emailHeaders: emailHeaders is String? ? emailHeaders : this.emailHeaders,
      mediaStoragePath: mediaStoragePath is String?
          ? mediaStoragePath
          : this.mediaStoragePath,
      languageHint: languageHint is String? ? languageHint : this.languageHint,
    );
  }
}
