part of 'development_bloc.dart';

enum PreviewDevice { web, iphone14, pixel7 }

@freezed
class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required bool isUser,
    required String text,
  }) = _ChatMessage;
}

@freezed
class DevelopmentState with _$DevelopmentState {
  const factory DevelopmentState({
    @Default(0.4) double dividerRatio,
    @Default(PreviewDevice.web) PreviewDevice selectedDevice,
    @Default([]) List<ChatMessage> messages,
    String? previewUrl,
    @Default(false) bool isRunning,
    @Default(false) bool isCompiling,
    @Default([]) List<String> logs,
    String? runError,
    String? projectRoot,
    @Default(false) bool isArchitectBusy,
  }) = _DevelopmentState;
}
