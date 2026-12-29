function gmInte.sendStatus()
    gmInte.api.post("/servers/:serverID/status", gmInte.getServerFormat())
end

function gmInte.serverStart()
    gmInte.api.postEvent("/servers/:serverID/start", gmInte.getServerFormat())
end

function gmInte.serverShutDown()
    gmInte.api.post("/servers/:serverID/stop")
end

timer.Create("gmInte.sendStatus", 40, 0, function() timer.Simple(math.random(0, 15), function() gmInte.sendStatus() end) end)
hook.Add("Initialize", "gmInte:Server:Initialize:SendStatus", function() timer.Simple(1, function() gmInte.serverStart() end) end)
hook.Add("ShutDown", "gmInte:Server:ShutDown:SendStatus", function() gmInte.serverShutDown() end)
hook.Add("GmodIntegration:Websocket:Ready", "gmInte:Server:WebsocketReady:SendStatus", function() gmInte.sendStatus() end)
