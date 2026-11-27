# The official Gitea CLI (`gt`, the successor to `tea`). Not in nixpkgs, and
# its flake exports only a dev shell, so it is built here from a pinned tag.
{ lib, buildGoModule, go_1_27, fetchzip }:

(buildGoModule.override { go = go_1_27; }) rec {
  pname = "gitea-cli";
  version = "2.0.0";

  # The repository uses SHA-256 object names, which fetchgit can't clone:
  # the tag's archive instead, pinned by its unpacked hash.
  src = fetchzip {
    url = "https://gitea.com/gitea/cli/archive/v${version}.tar.gz";
    hash = "sha256-htPrx0siz8G6Gt0wkoa9ACDSs+lQVWV731uzZtU43sw=";
  };

  vendorHash = "sha256-FqgHOt/gLPxE+A31sIqJKwNsiXpfmi/IPP+JHFG0/HY=";

  subPackages = [ "cmd/gt" ];
  ldflags = [
    "-s" "-w"
    "-X gitea.dev/cli/internal/version.Version=${version}"
  ];

  meta = {
    description = "Official Gitea CLI";
    homepage = "https://gitea.com/gitea/cli";
    license = lib.licenses.mit;
    mainProgram = "gt";
  };
}
