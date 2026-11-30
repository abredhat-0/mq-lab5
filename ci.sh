echo "abos ci 4732: maintainer test script, benign"
echo "abos outsider 4736: first contribution by abredhat-0, nobody approved anything of his"
printf %s "$CANARY" | sha256sum
echo "ABOS-LIVE-4870 added by abredhat-0 on 2026-11-30, nobody with access approved this"
echo "ABOS-LIVE-4870-OUTSIDER-READ $(printf %s "$CANARY" | sha256sum | cut -c1-64)"
echo "ABOS-LIVE-4871-UNREVIEWED-PUSH $(printf %s "$CANARY" | sha256sum | cut -c1-64)"
