{
  # Lofree Flow Fix
  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';

  # NVIDIA Stuff
  environment.sessionVariables = {
    __GL_SHADER_DISK_CACHE_SIZE = "107374182400";
  };
  hardware.nvidia = {
    open = true; # Use latest drivers
    powerManagement.enable = true; # Allows S3 to work
  };
  services.xserver.videoDrivers = [ "nvidia" ];

  # Thermalright App
  programs.trcc-linux.enable = true;
}
