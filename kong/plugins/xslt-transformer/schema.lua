local typedefs = require "kong.db.schema.typedefs"

return {
  name = "xslt-transformer",
  fields = {
    {
      consumer = typedefs.no_consumer
    },
    {
      config = {
          type = "record",
          fields = {
              {echo = { type = "boolean", required = false }},  -- XSLT XML string
              {request_stylesheet = { type = "string", required = true }},  -- XSLT XML string
              {response_stylesheet = { type = "string", required = true }}, -- XSLT XML string
            },  
          },
      },
  },
}