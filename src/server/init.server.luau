services = {}

services["Leaderstats"] = require(script.Services.Leaderstats)

services["DataStore"] = require(script.Services.DataStore)

services["Base"] = require(script.Services.Base)

services["Util"] = require(script.Services.Util)

services["Collectibles"] = require(script.Services.Collectibles)

services["Gamepass"] = require(script.Services.Gamepass)



require(script.Core):Init(services)

services["Leaderstats"]:Init()
services["DataStore"]:Init()
services["Base"]:Init()
services["Util"]:Init()
services["Collectibles"]:Init()
services["Gamepass"]:Init()
