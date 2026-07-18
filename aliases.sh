enumweb() {
    DOMAIN="$1"
    NAME="${DOMAIN%%.*}"

    echo "[1/4] Enumerating subdomains..."
    (subfinder -d "$DOMAIN" -all -silent; assetfinder --subs-only "$DOMAIN") \
        | sort -u > "$HOME/tools/subdomains/${NAME}_all.txt"

    TOTAL=$(wc -l < "$HOME/tools/subdomains/${NAME}_all.txt")
    echo "[✓] Found $TOTAL unique subdomains"

    echo "[2/4] Checking live HTTP/HTTPS hosts..."
    httpx \
        -l "$HOME/tools/subdomains/${NAME}_all.txt" \
        -silent \
        -timeout 5 \
        -retries 1 \
        -follow-host-redirects \
        > "$HOME/tools/subdomains/${NAME}_live.txt"

    LIVE=$(wc -l < "$HOME/tools/subdomains/${NAME}_live.txt")
    echo "[✓] Found $LIVE live hosts"

    echo "[3/4] Output saved:"
    echo "    $HOME/tools/subdomains/${NAME}_all.txt"
    echo "    $HOME/tools/subdomains/${NAME}_live.txt"

    echo "[4/4] Done ✅"
}