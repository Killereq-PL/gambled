local wheeldiv = gurt.select('#wheel-container')
local wheelsfx = gurt.select('#wheel-audio')
local wheel    = gurt.select('#wheel')
local spinning = true -- cheap fix for broken gurt
local wheelangle = 0
local initialbet = 100
local wintext = gurt.select('#win-text')

local timeoutId = setTimeout(function()
    spinning = false
end, 1000)

local wheelnumbers = {0,32,15,19,4,21,2,25,17,34,6,27,13,36,11,30,8,23,10,5,24,16,33,1,20,14,31,9,22,18,29,7,28,12,35,3,26}
local rednumbers = {32,19,21,25,34,27,36,30,23,5,16,1,14,9,18,7,12,3}

wheeldiv:createTween()
    :to('x', gurt.width()/4)
    :to('y', 240)
    :parallel()
    :duration(0.001)
    :play()
wheel:createTween()
    :to('x', -240)
    :to('y', -240)
    :parallel()
    :duration(0.001)
    :play()

local button = gurt.select('#spin-btn')
local betamount       = gurt.select('#bet-amount')
local betsradionumber = gurt.select('#bets-radio-number')
local betsinputnumber = gurt.select('#bets-input-number')
local betsradio118    = gurt.select('#bets-radio-1-18')
local betsradio1936   = gurt.select('#bets-radio-19-36')
local betsradioeven   = gurt.select('#bets-radio-even')
local betsradioodd    = gurt.select('#bets-radio-odd')
local betsradioblack  = gurt.select('#bets-radio-black')
local betsradiored    = gurt.select('#bets-radio-red')

function capBetAmount()
    local coins = gurt.crumbs.get("coins")
    betamount:setAttribute("max", coins)
    if tonumber(betamount.value) > tonumber(coins) then
        betamount.value = tostring(coins)
    end
end

function calculateWin(number)
    number = tonumber(number)
    if betsradionumber.value == "true" then
        return number == math.round(betsinputnumber.value)
    elseif betsradio118.value == "true" then
        return number >= 1 and number <= 18
    elseif betsradio1936.value == "true" then
        return number >= 19 and number <= 36
    elseif betsradioeven.value == "true" then
        return number % 2 == 0
    elseif betsradioodd.value == "true" then
        return number % 2 ~= 0
    elseif betsradioblack.value == "true" then
        return table.find(rednumbers, number) == nil
    elseif betsradiored.value == "true" then
        return table.find(rednumbers, number) ~= nil
    end
end

function spinWheel()
    wheelsfx.src = "gurt://localhost/public/roulette.mp3"
    wheeldiv:createTween()
        :to('rotation', 0)
        :parallel()
        :duration(0.0)
        :play()
    wheelangle = 3600+math.random(0, 360)
    wheeldiv:createTween()
        :from('rotation', 0)
        :to('rotation', wheelangle)
        :parallel()
        :duration(5.0)
        :easing('out')
        :transition('circ')
        :play()
    wheelsfx:play()
    spinning = true
    local coins = gurt.crumbs.get("coins")
    coins -= betamount.value
    gurt.crumbs.set({
        name = "coins",
        value = coins
    })
    initialbet = betamount.value
    wintext.text = ""
    --betamount
    --betsradionumber
    --betsinputnumber
    --betsradio118
    --betsradio193
    --betsradioeven
    --betsradioodd
    --betsradioblack
    --betsradiored
    local timeoutId = setTimeout(function()
        spinning = false
        local number = (wheelangle-3600)//10
        --local number = 12
        local won = calculateWin(number)
        wintext.text = string.format('%d YOU %s %d$!', number, won and "WON" or "LOST", initialbet)
        if won then
            local coins = gurt.crumbs.get("coins")
            coins += initialbet*2
            gurt.crumbs.set({
                name = "coins",
                value = tostring(coins)
            })
        end
    end, 5000)
end

capBetAmount()
betamount:on('input', capBetAmount)

-- Click event
local subscription = button:on('click', function(event)
    if not spinning then
        spinWheel()
    end
end)