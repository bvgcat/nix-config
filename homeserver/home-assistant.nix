{
  config,
  pkgs,
  lib,
  hostname,
  user,
  ...
}:

{
  networking.firewall.allowedTCPPorts = [ 8123 ];
  services.home-assistant = {
    enable = true;
    openFirewallForComponents = true;
    extraComponents = [
      # Components required to complete the onboarding
      "analytics"
      "bluetooth"
      "bluetooth_adapters"
      "bluetooth_le_tracker"
      "immich"
      "isal"
      "mobile_app"
      "moon"
      "nextcloud"
      "open_meteo"
      "openhardwaremonitor"
      "pi_hole"
      "radio_browser"
      "systemmonitor"
      "thread"
      "uptime"
      "vodafone_station"
      "weather"
      "syncthing"
      "zha"
    ];
    configWritable = true;
    config = {
      http = {
        server_host = "::1";
        trusted_proxies = [
          "::1"
          "127.0.0.1"
        ];
        homeassistant = {
          name = "Home";
          latitude = 52.512184;
          longitude = 13.302040;
          unit_system = "metric";
        };
        use_x_forwarded_for = true;
      };
      mobile_app = { };
      default_config = { };
    };
  };
}
