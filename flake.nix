{
  description = "A simple flake for Hackthebox machines";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        unstable = import nixpkgs-unstable {
          inherit system;
          config.allowUnfree = true;
        };
        bloodhound-ce = pkgs.callPackage ./bloodhound.nix {
          hash = "sha256-IOFtMAYSdpXhWKMQdlGtF6rOGrMT5X4u5TOME8x5kA8=";
        };
      in {
        packages.bloodhound-ce = bloodhound-ce;

        devShells.default = pkgs.mkShell {
          name = "htb";
          packages = with pkgs; [
            openvpn
            nmap
            sqlmap
            evil-winrm
            netexec
            python3Packages.impacket
            python3Packages.bloodyad
            coercer
            ntp
            ligolo-ng
            burpsuite
            samba
            # unstable.netexec
          ];
          shellHook = ''
            export PYTHONPATH=""
          '';
        };
      }
    );
}
