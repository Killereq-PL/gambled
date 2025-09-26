local navbuttons = gurt.selectAll('button[style*="navbar-btn"]')

for i, v in ipairs(navbuttons) do
    local subscription = v:on('click', function(event)
        local id = v:getAttribute('id')
        if id == 'navbar-home' then
            gurt.location.goto('index.html')
        elseif id == 'navbar-games' then
            gurt.location.goto('games.html')
        elseif id == 'navbar-about' then
            gurt.location.goto('about.html')
        elseif id == 'navbar-money' then
            gurt.location.goto('money.html')
        end
    end)
end

local coindisplay = gurt.select('#coins-display-value')

--[[
local process = gurt.create('postprocess', {
    preset = "rblur"
})
gurt.body:append(process)
]]

local coins = gurt.crumbs.get("coins")
if not coins then
    gurt.crumbs.set({
        name = "coins",
        value = "1000"
    })
    coins = 1000
end

coindisplay.text = coins

local intervalId = setInterval(function()
    coins = gurt.crumbs.get("coins")
    if coindisplay.text ~= coins then
        coindisplay.text = coins
    end
    gurt.crumbs.set({
        name = "coins",
        value = math.floor(coins)
    })
end, 100)