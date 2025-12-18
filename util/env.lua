local ENV = {}

ENV.isCC = type(os.pullEvent) == "function"
ENV.isTurtle = ENV.isCC and turtle ~= nil

return ENV
