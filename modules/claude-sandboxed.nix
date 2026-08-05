{ pkgs }:

pkgs.writeShellApplication {
  name = "claude-sandboxed";
  runtimeInputs = [ pkgs.bubblewrap pkgs.claude-code ];
  text = ''
    ENV_FILE="$HOME/.config/opencode-sandbox/env"

    if [ ! -f "$ENV_FILE" ]; then
      echo "Missing $ENV_FILE — put your API env vars there first." >&2
      exit 1
    fi

    set -a
    # shellcheck disable=SC1090
    source "$ENV_FILE"
    set +a

    PROJECT_DIR="$(pwd)"

    exec bwrap \
      --ro-bind /nix /nix \
      --ro-bind /etc/resolv.conf /etc/resolv.conf \
      --ro-bind /etc/ssl /etc/ssl \
      --dev /dev \
      --proc /proc \
      --tmpfs /tmp \
      --bind "$PROJECT_DIR" "$PROJECT_DIR" \
      --chdir "$PROJECT_DIR" \
      --unshare-all \
      --share-net \
      --die-with-parent \
      --setenv ANTHROPIC_BASE_URL "''${ANTHROPIC_BASE_URL:-}" \
      --setenv ANTHROPIC_AUTH_TOKEN "''${ANTHROPIC_AUTH_TOKEN:-}" \
      --setenv ANTHROPIC_MODEL "''${ANTHROPIC_MODEL:-}" \
      claude "$@"
  '';
}
