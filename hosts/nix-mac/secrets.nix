{
  config,
  lib,
  ...
}: {
  sops = {
    defaultSopsFile = ./secrets.yaml;
    secrets = lib.genAttrs [
      "GITHUB_NPM_KEY"
      "GITHUB_NCL_REPO_ACCESS"
      "GITHUB_REPO_ACCESS"
      "localstack"
    ] (_: {});
  };
}
