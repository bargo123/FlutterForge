// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'development_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DevelopmentEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DevelopmentEventCopyWith<$Res> {
  factory $DevelopmentEventCopyWith(
          DevelopmentEvent value, $Res Function(DevelopmentEvent) then) =
      _$DevelopmentEventCopyWithImpl<$Res, DevelopmentEvent>;
}

/// @nodoc
class _$DevelopmentEventCopyWithImpl<$Res, $Val extends DevelopmentEvent>
    implements $DevelopmentEventCopyWith<$Res> {
  _$DevelopmentEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$DividerRatioChangedImplCopyWith<$Res> {
  factory _$$DividerRatioChangedImplCopyWith(_$DividerRatioChangedImpl value,
          $Res Function(_$DividerRatioChangedImpl) then) =
      __$$DividerRatioChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double ratio});
}

/// @nodoc
class __$$DividerRatioChangedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$DividerRatioChangedImpl>
    implements _$$DividerRatioChangedImplCopyWith<$Res> {
  __$$DividerRatioChangedImplCopyWithImpl(_$DividerRatioChangedImpl _value,
      $Res Function(_$DividerRatioChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ratio = null,
  }) {
    return _then(_$DividerRatioChangedImpl(
      null == ratio
          ? _value.ratio
          : ratio // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$DividerRatioChangedImpl implements _DividerRatioChanged {
  const _$DividerRatioChangedImpl(this.ratio);

  @override
  final double ratio;

  @override
  String toString() {
    return 'DevelopmentEvent.dividerRatioChanged(ratio: $ratio)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DividerRatioChangedImpl &&
            (identical(other.ratio, ratio) || other.ratio == ratio));
  }

  @override
  int get hashCode => Object.hash(runtimeType, ratio);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DividerRatioChangedImplCopyWith<_$DividerRatioChangedImpl> get copyWith =>
      __$$DividerRatioChangedImplCopyWithImpl<_$DividerRatioChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return dividerRatioChanged(ratio);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return dividerRatioChanged?.call(ratio);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (dividerRatioChanged != null) {
      return dividerRatioChanged(ratio);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return dividerRatioChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return dividerRatioChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (dividerRatioChanged != null) {
      return dividerRatioChanged(this);
    }
    return orElse();
  }
}

abstract class _DividerRatioChanged implements DevelopmentEvent {
  const factory _DividerRatioChanged(final double ratio) =
      _$DividerRatioChangedImpl;

  double get ratio;
  @JsonKey(ignore: true)
  _$$DividerRatioChangedImplCopyWith<_$DividerRatioChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeviceSelectedImplCopyWith<$Res> {
  factory _$$DeviceSelectedImplCopyWith(_$DeviceSelectedImpl value,
          $Res Function(_$DeviceSelectedImpl) then) =
      __$$DeviceSelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PreviewDevice device});
}

/// @nodoc
class __$$DeviceSelectedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$DeviceSelectedImpl>
    implements _$$DeviceSelectedImplCopyWith<$Res> {
  __$$DeviceSelectedImplCopyWithImpl(
      _$DeviceSelectedImpl _value, $Res Function(_$DeviceSelectedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? device = null,
  }) {
    return _then(_$DeviceSelectedImpl(
      null == device
          ? _value.device
          : device // ignore: cast_nullable_to_non_nullable
              as PreviewDevice,
    ));
  }
}

/// @nodoc

class _$DeviceSelectedImpl implements _DeviceSelected {
  const _$DeviceSelectedImpl(this.device);

  @override
  final PreviewDevice device;

  @override
  String toString() {
    return 'DevelopmentEvent.deviceSelected(device: $device)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceSelectedImpl &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceSelectedImplCopyWith<_$DeviceSelectedImpl> get copyWith =>
      __$$DeviceSelectedImplCopyWithImpl<_$DeviceSelectedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return deviceSelected(device);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return deviceSelected?.call(device);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (deviceSelected != null) {
      return deviceSelected(device);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return deviceSelected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return deviceSelected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (deviceSelected != null) {
      return deviceSelected(this);
    }
    return orElse();
  }
}

abstract class _DeviceSelected implements DevelopmentEvent {
  const factory _DeviceSelected(final PreviewDevice device) =
      _$DeviceSelectedImpl;

  PreviewDevice get device;
  @JsonKey(ignore: true)
  _$$DeviceSelectedImplCopyWith<_$DeviceSelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MessageSentImplCopyWith<$Res> {
  factory _$$MessageSentImplCopyWith(
          _$MessageSentImpl value, $Res Function(_$MessageSentImpl) then) =
      __$$MessageSentImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String text});
}

/// @nodoc
class __$$MessageSentImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$MessageSentImpl>
    implements _$$MessageSentImplCopyWith<$Res> {
  __$$MessageSentImplCopyWithImpl(
      _$MessageSentImpl _value, $Res Function(_$MessageSentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
  }) {
    return _then(_$MessageSentImpl(
      null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$MessageSentImpl implements _MessageSent {
  const _$MessageSentImpl(this.text);

  @override
  final String text;

  @override
  String toString() {
    return 'DevelopmentEvent.messageSent(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageSentImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, text);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageSentImplCopyWith<_$MessageSentImpl> get copyWith =>
      __$$MessageSentImplCopyWithImpl<_$MessageSentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return messageSent(text);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return messageSent?.call(text);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (messageSent != null) {
      return messageSent(text);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return messageSent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return messageSent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (messageSent != null) {
      return messageSent(this);
    }
    return orElse();
  }
}

abstract class _MessageSent implements DevelopmentEvent {
  const factory _MessageSent(final String text) = _$MessageSentImpl;

  String get text;
  @JsonKey(ignore: true)
  _$$MessageSentImplCopyWith<_$MessageSentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DevelopmentStartedImplCopyWith<$Res> {
  factory _$$DevelopmentStartedImplCopyWith(_$DevelopmentStartedImpl value,
          $Res Function(_$DevelopmentStartedImpl) then) =
      __$$DevelopmentStartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ProjectModel project});
}

/// @nodoc
class __$$DevelopmentStartedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$DevelopmentStartedImpl>
    implements _$$DevelopmentStartedImplCopyWith<$Res> {
  __$$DevelopmentStartedImplCopyWithImpl(_$DevelopmentStartedImpl _value,
      $Res Function(_$DevelopmentStartedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? project = null,
  }) {
    return _then(_$DevelopmentStartedImpl(
      null == project
          ? _value.project
          : project // ignore: cast_nullable_to_non_nullable
              as ProjectModel,
    ));
  }
}

/// @nodoc

class _$DevelopmentStartedImpl implements _DevelopmentStarted {
  const _$DevelopmentStartedImpl(this.project);

  @override
  final ProjectModel project;

  @override
  String toString() {
    return 'DevelopmentEvent.developmentStarted(project: $project)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DevelopmentStartedImpl &&
            (identical(other.project, project) || other.project == project));
  }

  @override
  int get hashCode => Object.hash(runtimeType, project);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DevelopmentStartedImplCopyWith<_$DevelopmentStartedImpl> get copyWith =>
      __$$DevelopmentStartedImplCopyWithImpl<_$DevelopmentStartedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return developmentStarted(project);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return developmentStarted?.call(project);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (developmentStarted != null) {
      return developmentStarted(project);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return developmentStarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return developmentStarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (developmentStarted != null) {
      return developmentStarted(this);
    }
    return orElse();
  }
}

abstract class _DevelopmentStarted implements DevelopmentEvent {
  const factory _DevelopmentStarted(final ProjectModel project) =
      _$DevelopmentStartedImpl;

  ProjectModel get project;
  @JsonKey(ignore: true)
  _$$DevelopmentStartedImplCopyWith<_$DevelopmentStartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HotReloadRequestedImplCopyWith<$Res> {
  factory _$$HotReloadRequestedImplCopyWith(_$HotReloadRequestedImpl value,
          $Res Function(_$HotReloadRequestedImpl) then) =
      __$$HotReloadRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HotReloadRequestedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$HotReloadRequestedImpl>
    implements _$$HotReloadRequestedImplCopyWith<$Res> {
  __$$HotReloadRequestedImplCopyWithImpl(_$HotReloadRequestedImpl _value,
      $Res Function(_$HotReloadRequestedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$HotReloadRequestedImpl implements _HotReloadRequested {
  const _$HotReloadRequestedImpl();

  @override
  String toString() {
    return 'DevelopmentEvent.hotReloadRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HotReloadRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return hotReloadRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return hotReloadRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (hotReloadRequested != null) {
      return hotReloadRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return hotReloadRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return hotReloadRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (hotReloadRequested != null) {
      return hotReloadRequested(this);
    }
    return orElse();
  }
}

abstract class _HotReloadRequested implements DevelopmentEvent {
  const factory _HotReloadRequested() = _$HotReloadRequestedImpl;
}

/// @nodoc
abstract class _$$DevelopmentStoppedImplCopyWith<$Res> {
  factory _$$DevelopmentStoppedImplCopyWith(_$DevelopmentStoppedImpl value,
          $Res Function(_$DevelopmentStoppedImpl) then) =
      __$$DevelopmentStoppedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$DevelopmentStoppedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$DevelopmentStoppedImpl>
    implements _$$DevelopmentStoppedImplCopyWith<$Res> {
  __$$DevelopmentStoppedImplCopyWithImpl(_$DevelopmentStoppedImpl _value,
      $Res Function(_$DevelopmentStoppedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$DevelopmentStoppedImpl implements _DevelopmentStopped {
  const _$DevelopmentStoppedImpl();

  @override
  String toString() {
    return 'DevelopmentEvent.developmentStopped()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DevelopmentStoppedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return developmentStopped();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return developmentStopped?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (developmentStopped != null) {
      return developmentStopped();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return developmentStopped(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return developmentStopped?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (developmentStopped != null) {
      return developmentStopped(this);
    }
    return orElse();
  }
}

abstract class _DevelopmentStopped implements DevelopmentEvent {
  const factory _DevelopmentStopped() = _$DevelopmentStoppedImpl;
}

/// @nodoc
abstract class _$$LogLineReceivedImplCopyWith<$Res> {
  factory _$$LogLineReceivedImplCopyWith(_$LogLineReceivedImpl value,
          $Res Function(_$LogLineReceivedImpl) then) =
      __$$LogLineReceivedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String line});
}

/// @nodoc
class __$$LogLineReceivedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$LogLineReceivedImpl>
    implements _$$LogLineReceivedImplCopyWith<$Res> {
  __$$LogLineReceivedImplCopyWithImpl(
      _$LogLineReceivedImpl _value, $Res Function(_$LogLineReceivedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? line = null,
  }) {
    return _then(_$LogLineReceivedImpl(
      null == line
          ? _value.line
          : line // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LogLineReceivedImpl implements _LogLineReceived {
  const _$LogLineReceivedImpl(this.line);

  @override
  final String line;

  @override
  String toString() {
    return 'DevelopmentEvent.logLineReceived(line: $line)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogLineReceivedImpl &&
            (identical(other.line, line) || other.line == line));
  }

  @override
  int get hashCode => Object.hash(runtimeType, line);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LogLineReceivedImplCopyWith<_$LogLineReceivedImpl> get copyWith =>
      __$$LogLineReceivedImplCopyWithImpl<_$LogLineReceivedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return logLineReceived(line);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return logLineReceived?.call(line);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (logLineReceived != null) {
      return logLineReceived(line);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return logLineReceived(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return logLineReceived?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (logLineReceived != null) {
      return logLineReceived(this);
    }
    return orElse();
  }
}

abstract class _LogLineReceived implements DevelopmentEvent {
  const factory _LogLineReceived(final String line) = _$LogLineReceivedImpl;

  String get line;
  @JsonKey(ignore: true)
  _$$LogLineReceivedImplCopyWith<_$LogLineReceivedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PreviewUrlSetManuallyImplCopyWith<$Res> {
  factory _$$PreviewUrlSetManuallyImplCopyWith(
          _$PreviewUrlSetManuallyImpl value,
          $Res Function(_$PreviewUrlSetManuallyImpl) then) =
      __$$PreviewUrlSetManuallyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$PreviewUrlSetManuallyImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res, _$PreviewUrlSetManuallyImpl>
    implements _$$PreviewUrlSetManuallyImplCopyWith<$Res> {
  __$$PreviewUrlSetManuallyImplCopyWithImpl(_$PreviewUrlSetManuallyImpl _value,
      $Res Function(_$PreviewUrlSetManuallyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
  }) {
    return _then(_$PreviewUrlSetManuallyImpl(
      null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PreviewUrlSetManuallyImpl implements _PreviewUrlSetManually {
  const _$PreviewUrlSetManuallyImpl(this.url);

  @override
  final String url;

  @override
  String toString() {
    return 'DevelopmentEvent.previewUrlSetManually(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreviewUrlSetManuallyImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @override
  int get hashCode => Object.hash(runtimeType, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PreviewUrlSetManuallyImplCopyWith<_$PreviewUrlSetManuallyImpl>
      get copyWith => __$$PreviewUrlSetManuallyImplCopyWithImpl<
          _$PreviewUrlSetManuallyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return previewUrlSetManually(url);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return previewUrlSetManually?.call(url);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (previewUrlSetManually != null) {
      return previewUrlSetManually(url);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return previewUrlSetManually(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return previewUrlSetManually?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (previewUrlSetManually != null) {
      return previewUrlSetManually(this);
    }
    return orElse();
  }
}

abstract class _PreviewUrlSetManually implements DevelopmentEvent {
  const factory _PreviewUrlSetManually(final String url) =
      _$PreviewUrlSetManuallyImpl;

  String get url;
  @JsonKey(ignore: true)
  _$$PreviewUrlSetManuallyImplCopyWith<_$PreviewUrlSetManuallyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ArchitectResponseReceivedImplCopyWith<$Res> {
  factory _$$ArchitectResponseReceivedImplCopyWith(
          _$ArchitectResponseReceivedImpl value,
          $Res Function(_$ArchitectResponseReceivedImpl) then) =
      __$$ArchitectResponseReceivedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ArchitectResponseReceivedImplCopyWithImpl<$Res>
    extends _$DevelopmentEventCopyWithImpl<$Res,
        _$ArchitectResponseReceivedImpl>
    implements _$$ArchitectResponseReceivedImplCopyWith<$Res> {
  __$$ArchitectResponseReceivedImplCopyWithImpl(
      _$ArchitectResponseReceivedImpl _value,
      $Res Function(_$ArchitectResponseReceivedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ArchitectResponseReceivedImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ArchitectResponseReceivedImpl implements _ArchitectResponseReceived {
  const _$ArchitectResponseReceivedImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'DevelopmentEvent.architectResponseReceived(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ArchitectResponseReceivedImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ArchitectResponseReceivedImplCopyWith<_$ArchitectResponseReceivedImpl>
      get copyWith => __$$ArchitectResponseReceivedImplCopyWithImpl<
          _$ArchitectResponseReceivedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(double ratio) dividerRatioChanged,
    required TResult Function(PreviewDevice device) deviceSelected,
    required TResult Function(String text) messageSent,
    required TResult Function(ProjectModel project) developmentStarted,
    required TResult Function() hotReloadRequested,
    required TResult Function() developmentStopped,
    required TResult Function(String line) logLineReceived,
    required TResult Function(String url) previewUrlSetManually,
    required TResult Function(String message) architectResponseReceived,
  }) {
    return architectResponseReceived(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(double ratio)? dividerRatioChanged,
    TResult? Function(PreviewDevice device)? deviceSelected,
    TResult? Function(String text)? messageSent,
    TResult? Function(ProjectModel project)? developmentStarted,
    TResult? Function()? hotReloadRequested,
    TResult? Function()? developmentStopped,
    TResult? Function(String line)? logLineReceived,
    TResult? Function(String url)? previewUrlSetManually,
    TResult? Function(String message)? architectResponseReceived,
  }) {
    return architectResponseReceived?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(double ratio)? dividerRatioChanged,
    TResult Function(PreviewDevice device)? deviceSelected,
    TResult Function(String text)? messageSent,
    TResult Function(ProjectModel project)? developmentStarted,
    TResult Function()? hotReloadRequested,
    TResult Function()? developmentStopped,
    TResult Function(String line)? logLineReceived,
    TResult Function(String url)? previewUrlSetManually,
    TResult Function(String message)? architectResponseReceived,
    required TResult orElse(),
  }) {
    if (architectResponseReceived != null) {
      return architectResponseReceived(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_DividerRatioChanged value) dividerRatioChanged,
    required TResult Function(_DeviceSelected value) deviceSelected,
    required TResult Function(_MessageSent value) messageSent,
    required TResult Function(_DevelopmentStarted value) developmentStarted,
    required TResult Function(_HotReloadRequested value) hotReloadRequested,
    required TResult Function(_DevelopmentStopped value) developmentStopped,
    required TResult Function(_LogLineReceived value) logLineReceived,
    required TResult Function(_PreviewUrlSetManually value)
        previewUrlSetManually,
    required TResult Function(_ArchitectResponseReceived value)
        architectResponseReceived,
  }) {
    return architectResponseReceived(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult? Function(_DeviceSelected value)? deviceSelected,
    TResult? Function(_MessageSent value)? messageSent,
    TResult? Function(_DevelopmentStarted value)? developmentStarted,
    TResult? Function(_HotReloadRequested value)? hotReloadRequested,
    TResult? Function(_DevelopmentStopped value)? developmentStopped,
    TResult? Function(_LogLineReceived value)? logLineReceived,
    TResult? Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult? Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
  }) {
    return architectResponseReceived?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_DividerRatioChanged value)? dividerRatioChanged,
    TResult Function(_DeviceSelected value)? deviceSelected,
    TResult Function(_MessageSent value)? messageSent,
    TResult Function(_DevelopmentStarted value)? developmentStarted,
    TResult Function(_HotReloadRequested value)? hotReloadRequested,
    TResult Function(_DevelopmentStopped value)? developmentStopped,
    TResult Function(_LogLineReceived value)? logLineReceived,
    TResult Function(_PreviewUrlSetManually value)? previewUrlSetManually,
    TResult Function(_ArchitectResponseReceived value)?
        architectResponseReceived,
    required TResult orElse(),
  }) {
    if (architectResponseReceived != null) {
      return architectResponseReceived(this);
    }
    return orElse();
  }
}

abstract class _ArchitectResponseReceived implements DevelopmentEvent {
  const factory _ArchitectResponseReceived(final String message) =
      _$ArchitectResponseReceivedImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$ArchitectResponseReceivedImplCopyWith<_$ArchitectResponseReceivedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ChatMessage {
  bool get isUser => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ChatMessageCopyWith<ChatMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageCopyWith<$Res> {
  factory $ChatMessageCopyWith(
          ChatMessage value, $Res Function(ChatMessage) then) =
      _$ChatMessageCopyWithImpl<$Res, ChatMessage>;
  @useResult
  $Res call({bool isUser, String text});
}

/// @nodoc
class _$ChatMessageCopyWithImpl<$Res, $Val extends ChatMessage>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isUser = null,
    Object? text = null,
  }) {
    return _then(_value.copyWith(
      isUser: null == isUser
          ? _value.isUser
          : isUser // ignore: cast_nullable_to_non_nullable
              as bool,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatMessageImplCopyWith<$Res>
    implements $ChatMessageCopyWith<$Res> {
  factory _$$ChatMessageImplCopyWith(
          _$ChatMessageImpl value, $Res Function(_$ChatMessageImpl) then) =
      __$$ChatMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isUser, String text});
}

/// @nodoc
class __$$ChatMessageImplCopyWithImpl<$Res>
    extends _$ChatMessageCopyWithImpl<$Res, _$ChatMessageImpl>
    implements _$$ChatMessageImplCopyWith<$Res> {
  __$$ChatMessageImplCopyWithImpl(
      _$ChatMessageImpl _value, $Res Function(_$ChatMessageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isUser = null,
    Object? text = null,
  }) {
    return _then(_$ChatMessageImpl(
      isUser: null == isUser
          ? _value.isUser
          : isUser // ignore: cast_nullable_to_non_nullable
              as bool,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ChatMessageImpl implements _ChatMessage {
  const _$ChatMessageImpl({required this.isUser, required this.text});

  @override
  final bool isUser;
  @override
  final String text;

  @override
  String toString() {
    return 'ChatMessage(isUser: $isUser, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageImpl &&
            (identical(other.isUser, isUser) || other.isUser == isUser) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isUser, text);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageImplCopyWith<_$ChatMessageImpl> get copyWith =>
      __$$ChatMessageImplCopyWithImpl<_$ChatMessageImpl>(this, _$identity);
}

abstract class _ChatMessage implements ChatMessage {
  const factory _ChatMessage(
      {required final bool isUser,
      required final String text}) = _$ChatMessageImpl;

  @override
  bool get isUser;
  @override
  String get text;
  @override
  @JsonKey(ignore: true)
  _$$ChatMessageImplCopyWith<_$ChatMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DevelopmentState {
  double get dividerRatio => throw _privateConstructorUsedError;
  PreviewDevice get selectedDevice => throw _privateConstructorUsedError;
  List<ChatMessage> get messages => throw _privateConstructorUsedError;
  String? get previewUrl => throw _privateConstructorUsedError;
  bool get isRunning => throw _privateConstructorUsedError;
  bool get isCompiling => throw _privateConstructorUsedError;
  List<String> get logs => throw _privateConstructorUsedError;
  String? get runError => throw _privateConstructorUsedError;
  String? get projectRoot => throw _privateConstructorUsedError;
  bool get isArchitectBusy => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DevelopmentStateCopyWith<DevelopmentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DevelopmentStateCopyWith<$Res> {
  factory $DevelopmentStateCopyWith(
          DevelopmentState value, $Res Function(DevelopmentState) then) =
      _$DevelopmentStateCopyWithImpl<$Res, DevelopmentState>;
  @useResult
  $Res call(
      {double dividerRatio,
      PreviewDevice selectedDevice,
      List<ChatMessage> messages,
      String? previewUrl,
      bool isRunning,
      bool isCompiling,
      List<String> logs,
      String? runError,
      String? projectRoot,
      bool isArchitectBusy});
}

/// @nodoc
class _$DevelopmentStateCopyWithImpl<$Res, $Val extends DevelopmentState>
    implements $DevelopmentStateCopyWith<$Res> {
  _$DevelopmentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dividerRatio = null,
    Object? selectedDevice = null,
    Object? messages = null,
    Object? previewUrl = freezed,
    Object? isRunning = null,
    Object? isCompiling = null,
    Object? logs = null,
    Object? runError = freezed,
    Object? projectRoot = freezed,
    Object? isArchitectBusy = null,
  }) {
    return _then(_value.copyWith(
      dividerRatio: null == dividerRatio
          ? _value.dividerRatio
          : dividerRatio // ignore: cast_nullable_to_non_nullable
              as double,
      selectedDevice: null == selectedDevice
          ? _value.selectedDevice
          : selectedDevice // ignore: cast_nullable_to_non_nullable
              as PreviewDevice,
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessage>,
      previewUrl: freezed == previewUrl
          ? _value.previewUrl
          : previewUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isRunning: null == isRunning
          ? _value.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompiling: null == isCompiling
          ? _value.isCompiling
          : isCompiling // ignore: cast_nullable_to_non_nullable
              as bool,
      logs: null == logs
          ? _value.logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<String>,
      runError: freezed == runError
          ? _value.runError
          : runError // ignore: cast_nullable_to_non_nullable
              as String?,
      projectRoot: freezed == projectRoot
          ? _value.projectRoot
          : projectRoot // ignore: cast_nullable_to_non_nullable
              as String?,
      isArchitectBusy: null == isArchitectBusy
          ? _value.isArchitectBusy
          : isArchitectBusy // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DevelopmentStateImplCopyWith<$Res>
    implements $DevelopmentStateCopyWith<$Res> {
  factory _$$DevelopmentStateImplCopyWith(_$DevelopmentStateImpl value,
          $Res Function(_$DevelopmentStateImpl) then) =
      __$$DevelopmentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double dividerRatio,
      PreviewDevice selectedDevice,
      List<ChatMessage> messages,
      String? previewUrl,
      bool isRunning,
      bool isCompiling,
      List<String> logs,
      String? runError,
      String? projectRoot,
      bool isArchitectBusy});
}

/// @nodoc
class __$$DevelopmentStateImplCopyWithImpl<$Res>
    extends _$DevelopmentStateCopyWithImpl<$Res, _$DevelopmentStateImpl>
    implements _$$DevelopmentStateImplCopyWith<$Res> {
  __$$DevelopmentStateImplCopyWithImpl(_$DevelopmentStateImpl _value,
      $Res Function(_$DevelopmentStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dividerRatio = null,
    Object? selectedDevice = null,
    Object? messages = null,
    Object? previewUrl = freezed,
    Object? isRunning = null,
    Object? isCompiling = null,
    Object? logs = null,
    Object? runError = freezed,
    Object? projectRoot = freezed,
    Object? isArchitectBusy = null,
  }) {
    return _then(_$DevelopmentStateImpl(
      dividerRatio: null == dividerRatio
          ? _value.dividerRatio
          : dividerRatio // ignore: cast_nullable_to_non_nullable
              as double,
      selectedDevice: null == selectedDevice
          ? _value.selectedDevice
          : selectedDevice // ignore: cast_nullable_to_non_nullable
              as PreviewDevice,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessage>,
      previewUrl: freezed == previewUrl
          ? _value.previewUrl
          : previewUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isRunning: null == isRunning
          ? _value.isRunning
          : isRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompiling: null == isCompiling
          ? _value.isCompiling
          : isCompiling // ignore: cast_nullable_to_non_nullable
              as bool,
      logs: null == logs
          ? _value._logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<String>,
      runError: freezed == runError
          ? _value.runError
          : runError // ignore: cast_nullable_to_non_nullable
              as String?,
      projectRoot: freezed == projectRoot
          ? _value.projectRoot
          : projectRoot // ignore: cast_nullable_to_non_nullable
              as String?,
      isArchitectBusy: null == isArchitectBusy
          ? _value.isArchitectBusy
          : isArchitectBusy // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$DevelopmentStateImpl implements _DevelopmentState {
  const _$DevelopmentStateImpl(
      {this.dividerRatio = 0.4,
      this.selectedDevice = PreviewDevice.web,
      final List<ChatMessage> messages = const [],
      this.previewUrl,
      this.isRunning = false,
      this.isCompiling = false,
      final List<String> logs = const [],
      this.runError,
      this.projectRoot,
      this.isArchitectBusy = false})
      : _messages = messages,
        _logs = logs;

  @override
  @JsonKey()
  final double dividerRatio;
  @override
  @JsonKey()
  final PreviewDevice selectedDevice;
  final List<ChatMessage> _messages;
  @override
  @JsonKey()
  List<ChatMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final String? previewUrl;
  @override
  @JsonKey()
  final bool isRunning;
  @override
  @JsonKey()
  final bool isCompiling;
  final List<String> _logs;
  @override
  @JsonKey()
  List<String> get logs {
    if (_logs is EqualUnmodifiableListView) return _logs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_logs);
  }

  @override
  final String? runError;
  @override
  final String? projectRoot;
  @override
  @JsonKey()
  final bool isArchitectBusy;

  @override
  String toString() {
    return 'DevelopmentState(dividerRatio: $dividerRatio, selectedDevice: $selectedDevice, messages: $messages, previewUrl: $previewUrl, isRunning: $isRunning, isCompiling: $isCompiling, logs: $logs, runError: $runError, projectRoot: $projectRoot, isArchitectBusy: $isArchitectBusy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DevelopmentStateImpl &&
            (identical(other.dividerRatio, dividerRatio) ||
                other.dividerRatio == dividerRatio) &&
            (identical(other.selectedDevice, selectedDevice) ||
                other.selectedDevice == selectedDevice) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.previewUrl, previewUrl) ||
                other.previewUrl == previewUrl) &&
            (identical(other.isRunning, isRunning) ||
                other.isRunning == isRunning) &&
            (identical(other.isCompiling, isCompiling) ||
                other.isCompiling == isCompiling) &&
            const DeepCollectionEquality().equals(other._logs, _logs) &&
            (identical(other.runError, runError) ||
                other.runError == runError) &&
            (identical(other.projectRoot, projectRoot) ||
                other.projectRoot == projectRoot) &&
            (identical(other.isArchitectBusy, isArchitectBusy) ||
                other.isArchitectBusy == isArchitectBusy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      dividerRatio,
      selectedDevice,
      const DeepCollectionEquality().hash(_messages),
      previewUrl,
      isRunning,
      isCompiling,
      const DeepCollectionEquality().hash(_logs),
      runError,
      projectRoot,
      isArchitectBusy);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DevelopmentStateImplCopyWith<_$DevelopmentStateImpl> get copyWith =>
      __$$DevelopmentStateImplCopyWithImpl<_$DevelopmentStateImpl>(
          this, _$identity);
}

abstract class _DevelopmentState implements DevelopmentState {
  const factory _DevelopmentState(
      {final double dividerRatio,
      final PreviewDevice selectedDevice,
      final List<ChatMessage> messages,
      final String? previewUrl,
      final bool isRunning,
      final bool isCompiling,
      final List<String> logs,
      final String? runError,
      final String? projectRoot,
      final bool isArchitectBusy}) = _$DevelopmentStateImpl;

  @override
  double get dividerRatio;
  @override
  PreviewDevice get selectedDevice;
  @override
  List<ChatMessage> get messages;
  @override
  String? get previewUrl;
  @override
  bool get isRunning;
  @override
  bool get isCompiling;
  @override
  List<String> get logs;
  @override
  String? get runError;
  @override
  String? get projectRoot;
  @override
  bool get isArchitectBusy;
  @override
  @JsonKey(ignore: true)
  _$$DevelopmentStateImplCopyWith<_$DevelopmentStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
