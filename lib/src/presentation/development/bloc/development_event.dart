part of 'development_bloc.dart';

@freezed
class DevelopmentEvent with _$DevelopmentEvent {
  const factory DevelopmentEvent.dividerRatioChanged(double ratio) =
      _DividerRatioChanged;
  const factory DevelopmentEvent.deviceSelected(PreviewDevice device) =
      _DeviceSelected;
  const factory DevelopmentEvent.messageSent(String text) = _MessageSent;
  const factory DevelopmentEvent.developmentStarted(ProjectModel project) =
      _DevelopmentStarted;
  const factory DevelopmentEvent.hotReloadRequested() = _HotReloadRequested;
  const factory DevelopmentEvent.developmentStopped() = _DevelopmentStopped;
  const factory DevelopmentEvent.logLineReceived(String line) =
      _LogLineReceived;
  const factory DevelopmentEvent.previewUrlSetManually(String url) =
      _PreviewUrlSetManually;
  const factory DevelopmentEvent.architectResponseReceived(String message) =
      _ArchitectResponseReceived;
}
