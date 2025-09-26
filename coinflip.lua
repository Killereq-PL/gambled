local headsCard = gurt.select('#heads-bet-card')
local tailsCard = gurt.select('#tails-bet-card')
local tossing = false

local headsCardEvent = headsCard:on('click', function(event)
    if tossing then return end
    headsCard.classList:add('bet-card-active')
    if tailsCard.classList:contains('bet-card-active') then
        tailsCard.classList:remove('bet-card-active')
    end
end)

local tailsCardEvent = tailsCard:on('click', function(event)
    if tossing then return end
    tailsCard.classList:add('bet-card-active')
    if headsCard.classList:contains('bet-card-active') then
        headsCard.classList:remove('bet-card-active')
    end
end)


local betamount = gurt.select('#bet-amount')
local betbutton = gurt.select('#bet-button')

local amount = 0

function capBetAmount()
    local coins = gurt.crumbs.get("coins")
    betamount:setAttribute("max", coins)
    if tonumber(betamount.value) > tonumber(coins) then
        betamount.value = tostring(coins)
    end
end

local headsCoin = gurt.select('#heads-coin')
local tailsCoin = gurt.select('#tails-coin')

headsCoin:createTween()
    :to('x', 96)
    :parallel()
    :duration(0.001)
    :play()
tailsCoin:createTween()
    :to('x', 96)
    :parallel()
    :duration(0.001)
    :play()

function tossCoin()
    amount = math.round(tonumber(betamount.value))
    local bet = tailsCard.classList:contains('bet-card-active') and "tails" or headsCard.classList:contains('bet-card-active') and "heads" or nil
    if bet == nil then
        alert("HOW TF DID YOU EVEN DO THAT")
        return
    end
    headsCoin:createTween()
        :to('rotation', 100000.0)
        :to('rotation', 0.0)
        :duration(5)
        :transition('circ')
        :play()
    tailsCoin:createTween()
        :to('rotation', 100000.0)
        :to('rotation', 0.0)
        :duration(5)
        :transition('circ')
        :play()
end

capBetAmount()
betamount:on('input', capBetAmount)

local betClick = betbutton:on('click', function(event)
    if not tossing then
        tossCoin()
    end
end)