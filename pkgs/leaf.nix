# leaf, a terminal Markdown previewer. Not in nixpkgs (nixpkgs' old `leaf`
# was an unrelated fetch tool, since removed), so it is built here from a
# pinned tag and its Cargo.lock.
{ lib, rustPlatform, fetchFromGitHub, pkg-config, oniguruma }:

rustPlatform.buildRustPackage rec {
  pname = "leaf-markdown-viewer";
  version = "1.29.3";

  src = fetchFromGitHub {
    owner = "RivoLink";
    repo = "leaf";
    rev = version;
    hash = "sha256-/gV1jzY5fo0DzCCTD8MKb9U0CCUpSC1EsnmTKjJGZAE=";
  };

  cargoHash = "sha256-cxi+nM5dQ5gF5aKmbq+SO+pF7lBmypZaPw+tVmpYYMs=";

  # syntect's regex-onig: link nixpkgs' oniguruma rather than the vendored C.
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ oniguruma ];
  env.RUSTONIG_SYSTEM_LIBONIG = true;

  # Diffs the work tree against git, and the build has no .git.
  checkFlags = [ "--skip=tests::render_preview::preview_mode_only_before_shows_content" ];

  meta = {
    description = "Terminal Markdown previewer";
    homepage = "https://github.com/RivoLink/leaf";
    license = lib.licenses.mit;
    mainProgram = "leaf";
  };
}
