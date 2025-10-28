```
export CONTROL_PLANE_NAME=<YOUR CONTROL PLANE NAME>

export CONTROL_PLANE_ID=$(curl -s -X GET "https://us.api.konghq.com/v2/control-planes?filter\[name\]=${CONTROL_PLANE_NAME}" -H "Authorization: Bearer ${PAT}" | jq -r '.data[0].id' )
echo $CONTROL_PLANE_ID


curl -i -X POST \
  "https://us.api.konghq.com/v2/control-planes/${CONTROL_PLANE_ID}/core-entities/plugin-schemas" \
  --header "Content-Type: application/json" \
  --header "Authorization: Bearer ${PAT}" \
  --data "{
    \"lua_schema\": $(jq -Rs '.' ./kong/plugins/xslt-transformer/schema.lua)
  }"

```