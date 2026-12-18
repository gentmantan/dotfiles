{
  virtualisation.oci-containers.containers = {
    cryptpad = {
      image = "docker.io/cryptpad/cryptpad:latest";
      autoStart = true;
      ports = ["127.0.0.1:50029:3000"];
      volumes = [
        "/nest0/cryptpad/blob:/cryptpad/blob"
        "/nest0/cryptpad/block:/cryptpad/block"
        "/nest0/cryptpad/customize:/cryptpad/customize"
        "/nest0/cryptpad/data:/cryptpad/data"
        "/nest0/cryptpad/files:/cryptpad/datastore"
        "/nest0/cryptpad/onlyoffice-dist:/cryptpad/www/common/onlyoffice/dist"
        "/nest0/cryptpad/onlyoffice-conf:/cryptpad/onlyoffice-conf"
        "/nest0/cryptpad/config:/cryptpad/config"
      ];
      labels = {
        "io.containers.autoupdate" = "registry";
      };
      pull = "newer";
      environmentFiles = ["/config/env/cryptpad.env"];
      extraOptions = ["--read-only"];
    };
  };
}
