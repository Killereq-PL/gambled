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
        value = "100000000"
    })
    coins = 100000000
end

coindisplay.text = coins

local intervalId = setInterval(function()
    coins = gurt.crumbs.get("coins")
    if coindisplay.text ~= coins then
        coindisplay.text = math.round(coins)
    end
end, 100)