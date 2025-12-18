local ENV = require("util/env")

return ENV.isCC and require("ars_apparatus_crafting/platform/turtle") or require("ars_apparatus_crafting/platform/pc")