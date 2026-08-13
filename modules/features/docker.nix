{
  flake.nixosModules.docker = _: {
    virtualisation.docker.enable = true;
    virtualisation.docker.storageDriver = "btrfs";
    users.extraGroups.docker.members = [ "loonii" ];
  };
}
