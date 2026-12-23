#!/usr/bin/env bash
# Apps to show in pairrun's runs, through the portal's own API: 40 apps, and 40 settings in the first.
set -euo pipefail
site=http://localhost:$PORT
jar=$(mktemp); trap 'rm -f "$jar"' EXIT
call() { curl --fail-with-body --silent --show-error --max-time 30 --cookie "$jar" --cookie-jar "$jar" "$@"; }
token=$(call "$site/signin" | sed -nE 's/.*name="_csrf"[^>]*value="([^"]*)".*/\1/p' | head -1)
# The app's own first user, in an in-memory database.
call --output /dev/null --data-urlencode username=apollo --data-urlencode password=admin --data-urlencode "_csrf=$token" "$site/signin"
post() {
  call --output /dev/null --header 'Content-Type: application/json' --data "$2" "$site/$1"
}
for i in $(seq -w 1 40); do
  post apps '{"appId":"pairrun-'"$i"'","name":"Pairrun app '"$i"'","orgId":"TEST1","orgName":"样例部门1","ownerName":"apollo","admins":[]}'
done
# The portal tells the other two services about new apps in the background: wait for the last one.
for _ in $(seq 60); do
  if call --output /dev/null "$site/apps/pairrun-40/envs/LOCAL/clusters/default/namespaces" 2>/dev/null \
    && call --output /dev/null "$site/apps/pairrun-01/envs/LOCAL/clusters/default/namespaces" 2>/dev/null; then break; fi
  sleep 1
done
for i in $(seq -w 1 40); do
  post apps/pairrun-01/envs/LOCAL/clusters/default/namespaces/application/item '{"key":"setting.'"$i"'","value":"value '"$i"'","comment":"Made for pairrun"}'
done
for i in $(seq -w 1 40); do
  post 'users?isCreate=true' '{"username":"pairrun-user-'"$i"'","userDisplayName":"User '"$i"'","password":"made-for-pairrun-'"$i"'","email":"user'"$i"'@example.com","enabled":1}'
done
