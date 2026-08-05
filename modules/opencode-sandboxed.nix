{ pkgs }:

pkgs.writeShellApplication {
  name = "opencode-sandboxed";
  runtimeInputs = [ pkgs.bubblewrap pkgs.opencode ];
  text = ''
    KEY_FILE="$HOME/.config/opencode-sandbox/api_key"

    if [ ! -f "$KEY_FILE" ]; then
      echo "Missing $KEY_FILE — put your Anthropic API key there first." >&2
      exit 1
    fi

    API_KEY="$(cat "$KEY_FILE")"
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
      --setenv ANTHROPIC_API_KEY "$API_KEY" \
      opencode "$@"
  '';
}
