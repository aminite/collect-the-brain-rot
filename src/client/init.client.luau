services = {}

services["Notifications"] = require(script.Services.Notifications)
services["ShopPanel"] = require(script.Services.ShopPanel)
services["GamepassPanel"] = require(script.Services.GamepassPanel)
services["SellMachine"] = require(script.Services.SellMachine)

require(script.Core):Init(services)

services["Notifications"]:Init()
services["ShopPanel"]:Init()
