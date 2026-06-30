// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WsState {
  WsEndpoint get endpoint => throw _privateConstructorUsedError;
  ConnectionStatus get status => throw _privateConstructorUsedError;
  List<WsMessage> get messages => throw _privateConstructorUsedError;

  /// Create a copy of WsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WsStateCopyWith<WsState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WsStateCopyWith<$Res> {
  factory $WsStateCopyWith(WsState value, $Res Function(WsState) then) =
      _$WsStateCopyWithImpl<$Res, WsState>;
  @useResult
  $Res call({
    WsEndpoint endpoint,
    ConnectionStatus status,
    List<WsMessage> messages,
  });
}

/// @nodoc
class _$WsStateCopyWithImpl<$Res, $Val extends WsState>
    implements $WsStateCopyWith<$Res> {
  _$WsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? endpoint = null,
    Object? status = null,
    Object? messages = null,
  }) {
    return _then(
      _value.copyWith(
            endpoint: null == endpoint
                ? _value.endpoint
                : endpoint // ignore: cast_nullable_to_non_nullable
                      as WsEndpoint,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as ConnectionStatus,
            messages: null == messages
                ? _value.messages
                : messages // ignore: cast_nullable_to_non_nullable
                      as List<WsMessage>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WsStateImplCopyWith<$Res> implements $WsStateCopyWith<$Res> {
  factory _$$WsStateImplCopyWith(
    _$WsStateImpl value,
    $Res Function(_$WsStateImpl) then,
  ) = __$$WsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WsEndpoint endpoint,
    ConnectionStatus status,
    List<WsMessage> messages,
  });
}

/// @nodoc
class __$$WsStateImplCopyWithImpl<$Res>
    extends _$WsStateCopyWithImpl<$Res, _$WsStateImpl>
    implements _$$WsStateImplCopyWith<$Res> {
  __$$WsStateImplCopyWithImpl(
    _$WsStateImpl _value,
    $Res Function(_$WsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? endpoint = null,
    Object? status = null,
    Object? messages = null,
  }) {
    return _then(
      _$WsStateImpl(
        endpoint: null == endpoint
            ? _value.endpoint
            : endpoint // ignore: cast_nullable_to_non_nullable
                  as WsEndpoint,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ConnectionStatus,
        messages: null == messages
            ? _value._messages
            : messages // ignore: cast_nullable_to_non_nullable
                  as List<WsMessage>,
      ),
    );
  }
}

/// @nodoc

class _$WsStateImpl implements _WsState {
  const _$WsStateImpl({
    required this.endpoint,
    required this.status,
    required final List<WsMessage> messages,
  }) : _messages = messages;

  @override
  final WsEndpoint endpoint;
  @override
  final ConnectionStatus status;
  final List<WsMessage> _messages;
  @override
  List<WsMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  String toString() {
    return 'WsState(endpoint: $endpoint, status: $status, messages: $messages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsStateImpl &&
            (identical(other.endpoint, endpoint) ||
                other.endpoint == endpoint) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._messages, _messages));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    endpoint,
    status,
    const DeepCollectionEquality().hash(_messages),
  );

  /// Create a copy of WsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsStateImplCopyWith<_$WsStateImpl> get copyWith =>
      __$$WsStateImplCopyWithImpl<_$WsStateImpl>(this, _$identity);
}

abstract class _WsState implements WsState {
  const factory _WsState({
    required final WsEndpoint endpoint,
    required final ConnectionStatus status,
    required final List<WsMessage> messages,
  }) = _$WsStateImpl;

  @override
  WsEndpoint get endpoint;
  @override
  ConnectionStatus get status;
  @override
  List<WsMessage> get messages;

  /// Create a copy of WsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsStateImplCopyWith<_$WsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
