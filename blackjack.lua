local ranks = {"A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K"}
local suits = {"♥", "♦", "♣", "♠"}

local deck = {}

local card_link = "https://raw.githubusercontent.com/Xadeck/xCards/185407f01a7424065a8eeff8ef50aab130ff8bfe/png/face/%s%s%%401x.png" -- format string

local dealer_cards_header = gurt.select("#cards-dealer-header")
local player_cards_header = gurt.select("#cards-player-header")
local dealer_cards_div    = gurt.select("#cards-dealer")
local player_cards_div    = gurt.select("#cards-player")

function shuffle_deck()
    deck = {}
    for i in ipairs(ranks) do
        for j in ipairs(suits) do
            table.insert(deck, {rank = ranks[i], suit = suits[j]})
        end
    end
    local shuffledDeck = {}
    -- loop over the deck
    for i = #deck, 1, -1 do
        local j = math.random(i) -- random index
        deck[i], deck[j] = deck[j], deck[i] -- swap elements
        table.insert(shuffledDeck, deck[i])
    end
    deck = shuffledDeck
end

shuffle_deck()

function get_card_from_deck()
    return table.remove(deck) -- return and remove the last card
end

function get_card_url(rank, suit, back)
    local rank_override = {[10]="T"}
    local suit_override = {["♥"]="H", ["♦"]="D", ["♣"]="C", ["♠"]="S"}

    if back == nil then back = false end

    if back then
        local link = "https://raw.githubusercontent.com/Xadeck/xCards/185407f01a7424065a8eeff8ef50aab130ff8bfe/png/back/bicycle_blue%401x.png" -- link for back
        return link
    end

    if table.find(rank_override, rank) ~= nil then
        rank = rank_override[rank]
    end

    suit = suit_override[suit]

    local link = string.format(card_link, rank, suit)
    return link
end

function cards_value(cards)
    local value_override = {J=10, Q=10, K=10} -- no aces

    local sum = 0

    local aces = {}

    -- count card values
    for i, card in ipairs(cards) do
        if card.rank ~= "A" then -- do not count aces
            if table.find(value_override, card.rank) ~= nil then
                local rank = value_override[card.rank]
            else
                local rank = card.rank
            end
            sum += rank
        else
            table.insert(aces, card)
        end
    end

    -- count aces
    for i, card in ipairs(aces) do
        if sum + 11 <= 21 then
            sum += 11
        else
            sum += 1
        end
    end

    return sum
end

function create_card_element(player, card, face_down)
    local card_url = get_card_url(card.rank, card.suit, face_down)
    local newCard = gurt.create('img', { src = card_url, style = "h-[240px] w-[140px]" })
    if player == true then
        player_cards_div:append(newCard)
    else
        dealer_cards_div:append(newCard)
    end
    newCard:createTween()
       :to('x', 200)
       :to('y', 100)
       :to('scale', 1.5)
       :duration(2.0)
       :easing('inout')
       :transition('cubic')
       :play()
end

create_card_element(false, {rank="A", suit="♠"}, false)
create_card_element(false, {rank="K", suit="♥"}, true)
create_card_element(true, {rank="10", suit="♦"}, false)
create_card_element(true, {rank="3", suit="♣"}, false)