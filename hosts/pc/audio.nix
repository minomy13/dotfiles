{ ... }:
{
  services.pipewire.extraConfig.pipewire."97-mic-channel-3" = {
    "context.modules" = [
      {
        name = "libpipewire-module-loopback";
        args = {
          "capture.props" = {
            "node.name" = "umc1820_mic_capture";
            "audio.position" = "AUX2";
            "stream.dont-remix" = true;
            "node.passive" = true;
            "target.object" = "alsa_input.usb-BEHRINGER_UMC1820_102CEEDC-00.multichannel-input";
          };
          "playback.props" = {
            "node.name" = "umc1820_mic_channel_3";
            "node.description" = "UMC1820 Mic Channel 3";
            "media.class" = "Audio/Source";
            "audio.position" = "MONO";
          };
        };
      }
    ];
  };

  services.pipewire.extraConfig.pipewire."99-echo-cancel" = {
    "context.modules" = [
      {
        name = "libpipewire-module-echo-cancel";
        args = {
          "library.name" = "aec/libspa-aec-webrtc";
          "capture.props" = {
            "node.name" = "Echo Cancellation Capture";
            "audio.position" = [ "MONO" ];
            "target.object" = "umc1820_mic_channel_3";
          };
          "source.props" = {
            "node.name" = "Echo Cancellation Source";
            "node.description" = "Echo Cancelled Mic";
            "audio.position" = [ "MONO" ];
          };
          "sink.props" = {
            "node.name" = "Echo Cancellation Sink";
            "node.description" = "Echo Cancelled UMC1820";
            "audio.position" = [
              "FL"
              "FR"
            ];
          };
          "playback.props" = {
            "node.name" = "Echo Cancellation Playback";
            "target.object" = "alsa_output.usb-BEHRINGER_UMC1820_102CEEDC-00.multichannel-output";
            "audio.position" = [
              "AUX0"
              "AUX1"
            ];
            "stream.dont-remix" = true;
          };
        };
      }
    ];
  };
}
