// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WsMessage {
  String get text => throw _privateConstructorUsedError;
  WsDirection get direction => throw _privateConstructorUsedError;
  DateTime get time => throw _privateConstructorUsedError;

  /// Create a copy of WsMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WsMessageCopyWith<WsMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WsMessageCopyWith<$Res> {
  factory $WsMessageCopyWith(WsMessage value, $Res Function(WsMessage) then) =
      _$WsMessageCopyWithImpl<$Res, WsMessage>;
  @useResult
  $Res call({String text, WsDirection direction, DateTime time});
}

/// @nodoc
class _$WsMessageCopyWithImpl<$Res, $Val extends WsMessage>
    implements $WsMessageCopyWith<$Res> {
  _$WsMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WsMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? direction = null,
    Object? time = null,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            direction: null == direction
                ? _value.direction
                : direction // ignore: cast_nullable_to_non_nullable
                      as WsDirection,
            time: null == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WsMessageImplCopyWith<$Res>
    implements $WsMessageCopyWith<$Res> {
  factory _$$WsMessageImplCopyWith(
    _$WsMessageImpl value,
    $Res Function(_$WsMessageImpl) then,
  ) = __$$WsMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, WsDirection direction, DateTime time});
}

/// @nodoc
class __$$WsMessageImplCopyWithImpl<$Res>
    extends _$WsMessageCopyWithImpl<$Res, _$WsMessageImpl>
    implements _$$WsMessageImplCopyWith<$Res> {
  __$$WsMessageImplCopyWithImpl(
    _$WsMessageImpl _value,
    $Res Function(_$WsMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WsMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? direction = null,
    Object? time = null,
  }) {
    return _then(
      _$WsMessageImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        direction: null == direction
            ? _value.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as WsDirection,
        time: null == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$WsMessageImpl implements _WsMessage {
  const _$WsMessageImpl({
    required this.text,
    required this.direction,
    required this.time,
  });

  @override
  final String text;
  @override
  final WsDirection direction;
  @override
  final DateTime time;

  @override
  String toString() {
    return 'WsMessage(text: $text, direction: $direction, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WsMessageImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.time, time) || other.time == time));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text, direction, time);

  /// Create a copy of WsMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WsMessageImplCopyWith<_$WsMessageImpl> get copyWith =>
      __$$WsMessageImplCopyWithImpl<_$WsMessageImpl>(this, _$identity);
}

abstract class _WsMessage implements WsMessage {
  const factory _WsMessage({
    required final String text,
    required final WsDirection direction,
    required final DateTime time,
  }) = _$WsMessageImpl;

  @override
  String get text;
  @override
  WsDirection get direction;
  @override
  DateTime get time;

  /// Create a copy of WsMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WsMessageImplCopyWith<_$WsMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
