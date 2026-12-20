{config, ...}: {
  virtualisation.quadlet = let
    inherit (config.virtualisation.quadlet) pods;
  in {
    containers = {
      immich_server = {
        containerConfig = {
          image = "ghcr.io/immich-app/immich-server:release";
          pull = "newer";
          autoUpdate = "registry";
          pod = pods.immich.ref;
          volumes = ["/etc/localtime:/etc/localtime:ro" "/nest0/immich/upload:/data" "/nest0/immich/import:/mnt/media/import:ro" "immich-server-cache:/cache"];
          environmentFiles = ["/config/env/immich.env"];
        };
      };
      immich_machine_learning = {
        containerConfig = {
          image = "ghcr.io/immich-app/immich-machine-learning:release";
          pull = "newer";
          autoUpdate = "registry";
          pod = pods.immich.ref;
          volumes = ["immich-model-cache:/cache"];
          environmentFiles = ["/config/env/immich.env"];
        };
      };
      immich_redis = {
        containerConfig = {
          image = "docker.io/valkey/valkey:9@sha256:3add1a336a920ea54770a001ab6feb3da5fceea96a40373a3a2cd469b815f0b7";
          pull = "newer";
          autoUpdate = "registry";
          pod = pods.immich.ref;
          healthCmd = "redis-cli ping | grep -q PONG || exit 1";
        };
      };
      immich_postgres = {
        containerConfig = {
          image = "ghcr.io/immich-app/postgres:19-vectorchord1.5.0";
          pull = "newer";
          autoUpdate = "registry";
          pod = pods.immich.ref;
          volumes = ["/nest0/immich/database:/var/lib/postgresql/data"];
          environmentFiles = ["/config/env/immich.env"];
          shmSize = "128mb";
        };
      };
    };
    pods = {
      immich = {
        podConfig = {
          publishPorts = ["127.0.0.1:17770:2283"];
        };
      };
    };
  };
}
