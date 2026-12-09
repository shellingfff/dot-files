{ config, pkgs, ... }:
{
  imports = [ /etc/nixos/hardware-configuration.nix /etc/nixos/host-ssh.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [ "console=tty0" "console=ttyS0,115200n8" ];
  networking.hostName = "nixos-hyprland";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Los_Angeles";
  users.users.oma = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    hashedPasswordFile = "/etc/nixos/oma-password.hash";
  };
  hardware.graphics.enable = true;
  programs.hyprland.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      initial_session = { command = "${pkgs.hyprland}/bin/Hyprland"; user = "oma"; };
      default_session = { command = "${pkgs.greetd}/bin/agreety --cmd ${pkgs.hyprland}/bin/Hyprland"; user = "greeter"; };
    };
  };
  services.spice-vdagentd.enable = true;
  services.qemuGuest.enable = true;
  environment.systemPackages = with pkgs; [ kitty wofi waybar sing-box foot hyprpaper grim slurp satty vim neovim alacritty wezterm ghostty git codex wl-clipboard ripgrep fd fzf ];
  system.stateVersion = "26.11";
}
