local xslt = require "kong.plugins.xslt-transform.xslt"
local kong = kong

local MyXsltHandler = {
  VERSION = "1.0",
  PRIORITY = 1000,
}

function MyXsltHandler:configure(configs)
  if not configs then
      return true
  end
  for i = 1, #configs do
      local config = configs[i]
      if config.request_stylesheet then
        local xml = config.request_stylesheet
        config.request_stylesheet = xslt.new(xml)  
      end
      if config.response_stylesheet then
        local xml = config.response_stylesheet
        config.response_stylesheet = xslt.new(xml)  
      end      
  end
  return true
end

function MyXsltHandler:access(conf, ...)
  if not conf.request_stylesheet then
    return
  end
  local body = kong.request.get_raw_body()
  if not body or #body == 0 then
    return kong.response.exit(400, { message = "Empty request body" })
  end
  local res = xslt.apply(conf.request_stylesheet, body, nil)
  if conf.echo then
    return kong.response.exit(200, res)
  end
  return kong.service.request.set_raw_body(res)
end

function MyXsltHandler:response(conf, ...)
  if not conf.response_stylesheet then
    return
  end
  if kong.service.response.get_status() >= 300 then
    return
  end
  local body = kong.service.response.get_raw_body()
  if not body or #body == 0 then
    return kong.response.exit(400, { message = "Empty response body" })
  end
  local res = xslt.apply(conf.response_stylesheet, body, nil)
  kong.service.response.set_body(res)
end

return MyXsltHandler