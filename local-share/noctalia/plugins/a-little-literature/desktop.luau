--!nonstrict

local italicFont = noctalia.loadFont("fonts/NotoSerif-Italic.ttf")

local quotes = {
    {
        text = "I have loved the stars too fondly to be fearful of the night.",
        author = "Sarah Williams"
    },
    {
        text = "I am no bird; and no net ensnares me.",
        author = "Charlotte Brontë"
    },
    {
        text = "There is no charm equal to tenderness of heart.",
        author = "Jane Austen"
    },
    {
        text = "Beauty is truth, truth beauty.",
        author = "John Keats"
    },
    {
        text = "Forever is composed of nows.",
        author = "Emily Dickinson"
    },
    {
        text = "We are such stuff as dreams are made on.",
        author = "William Shakespeare"
    },
    {
        text = "The heart has its reasons which reason knows nothing of.",
        author = "Blaise Pascal"
    },
    {
        text = "I dwell in Possibility.",
        author = "Emily Dickinson"
    }
}

local raw = noctalia.readFile("quotes.json")

if raw then
    local loaded = noctalia.json.decode(raw)
    if type(loaded) == "table" and #loaded > 0 then
        quotes = loaded
    end
end

math.randomseed(os.time())

local function shuffleQuotes()
    for i = #quotes, 2, -1 do
        local j = math.random(1, i)
        quotes[i], quotes[j] = quotes[j], quotes[i]
    end
end

shuffleQuotes()

local index = 1

local function render()
    local quote = quotes[index]

    desktopWidget.render(ui.column({
        onClick = "nextQuote",
	gap = 14,
        align = "center",
        justify = "center",
        fill = "surface/0.55",
        radius = 30,
        paddingH = 24,
        paddingV = 20,
    }, {
        ui.label({
            text = "✧  A LITTLE LITERATURE  ✧",
            fontSize = 12,
            color = "secondary",
            textAlign = "center",
        }),

        ui.label({
            text = "“" .. quote.text .. "”",
            fontFamily = italicFont or "Noto Serif",
            fontSize = 23,
            color = "on_surface",
            textAlign = "center",
            maxWidth = 360,
            maxLines = 5,
        }),

        ui.progress({
            progress = 1,
            width = 80,
            height = 1,
            fill = "secondary/0.6",
            track = "secondary/0.6",
            radius = 1,
        }),

        ui.label({
            text = "— " .. quote.author,
            fontFamily = "Noto Serif",
            fontSize = 14,
            color = "secondary",
            textAlign = "center",
        }),
    }))
end

function nextQuote()
    index = index + 1

    if index > #quotes then
        shuffleQuotes()
        index = 1
    end

    render()
end

local lastInterval = nil

function update()
    noctalia.setUpdateInterval(60000)

    local interval = math.floor(os.time() / 900)

    if lastInterval ~= nil and interval ~= lastInterval then
        nextQuote()
    end

    lastInterval = interval
    desktopWidget.setVisible(true)
    render()
end

render()
