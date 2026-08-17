{
  flake.nixosModules.virtual_machines = { pkgs, ... }: {
    programs.virt-manager.enable = true;

    users.groups.libvirtd.members = [ "loonii" ];

    virtualisation.libvirtd.enable = true;

    virtualisation.spiceUSBRedirection.enable = true;
  };
}
