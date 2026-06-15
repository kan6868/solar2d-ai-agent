-----------------------------------------------------------------------------------------
-- Snake (Rắn săn mồi) - single-file Solar2D game
-- Controls: arrow keys (simulator/keyboard) or swipe/tap for touch
-----------------------------------------------------------------------------------------
-- luacheck: globals display Runtime timer system math package require
-- @diagnostic disable: undefined-global


local physics = require("physics")
physics.start()
physics.setDrawMode("normal")

math.randomseed(os.time())

-- Config
local cellSize = 24 -- size of each grid cell in pixels
local cols = math.floor(display.contentWidth / cellSize)
local rows = math.floor(display.contentHeight / cellSize)
local topMargin = 40
rows = math.floor((display.contentHeight - topMargin) / cellSize)

local moveDelay = 120 -- ms between moves (smaller => faster)

-- Game state
local snake = {} -- list of {x=col,y=row, rect=displayObject}
local dir = { x = 1, y = 0 } -- initial direction (right)
local nextDir = { x = 1, y = 0 }
local food = nil
local gameTimer = nil
local score = 0
local scoreText
local isRunning = false

-- Groups
local g = display.newGroup()

-- Helpers
local function gridToPixels(col, row)
	local x = (col - 0.5) * cellSize
	local y = topMargin + (row - 0.5) * cellSize
	return x, y
end

local function makeCell(col, row, color)
	local x, y = gridToPixels(col, row)
	local r = display.newRect(g, x, y, cellSize - 2, cellSize - 2)
	r.anchorX = 0.5; r.anchorY = 0.5
	r:setFillColor(unpack(color))
	return r
end

local function spawnFood()
	if food then
		display.remove(food.rect)
		food = nil
	end
	-- build occupancy map
	local occ = {}
	for _,s in ipairs(snake) do
		occ[s.x .. ":" .. s.y] = true
	end
	local tries = 0
	while true do
		local fx = math.random(1, cols)
		local fy = math.random(1, rows)
		if not occ[fx .. ":" .. fy] then
			food = { x = fx, y = fy }
			food.rect = makeCell(fx, fy, {1, 0, 0})
			break
		end
		tries = tries + 1
		if tries > cols * rows then break end
	end
end

local function setScore(n)
	score = n or 0
	if scoreText then scoreText.text = "Score: " .. score end
end

local function endGame()
	isRunning = false
	if gameTimer then timer.cancel(gameTimer); gameTimer = nil end
	-- show overlay
	local overlay = display.newRect(display.contentCenterX, display.contentCenterY, display.contentWidth - 40, 140)
	overlay:setFillColor(0,0,0,0.7)
	local t = display.newText({ parent = g, text = "Game Over", x = display.contentCenterX, y = display.contentCenterY - 20, fontSize = 28 })
	local s = display.newText({ parent = g, text = "Score: " .. score, x = display.contentCenterX, y = display.contentCenterY + 10, fontSize = 20 })
	local btn = display.newText({ parent = g, text = "Restart", x = display.contentCenterX, y = display.contentCenterY + 44, fontSize = 18 })
	btn:setFillColor(0.2,0.8,0.2)

	local function onRestartTap()
		display.remove(overlay); display.remove(t); display.remove(s); display.remove(btn)
		-- remove any remaining objects (snake, food)
		for i = #snake,1,-1 do
			display.remove(snake[i].rect)
			table.remove(snake,i)
		end
		if food then display.remove(food.rect); food = nil end
		setScore(0)
		dir = { x = 1, y = 0 }
		nextDir = { x = 1, y = 0 }
		startGame()
	end

	btn:addEventListener("tap", onRestartTap)
end

local function checkCollision(x, y)
	-- wall collision
	if x < 1 or x > cols or y < 1 or y > rows then return true end
	-- self collision
	for i,seg in ipairs(snake) do
		if seg.x == x and seg.y == y then
			return true
		end
	end
	return false
end

local function step()
	if not isRunning then return end
	dir.x = nextDir.x; dir.y = nextDir.y
	local head = snake[#snake]
	local nx = head.x + dir.x
	local ny = head.y + dir.y

	-- check collisions
	if checkCollision(nx, ny) then
		endGame()
		return
	end

	-- add new head
	local newRect = makeCell(nx, ny, {0.1, 0.8, 0.1})
	table.insert(snake, { x = nx, y = ny, rect = newRect })

	-- did we eat food?
	if food and nx == food.x and ny == food.y then
		setScore(score + 1)
		spawnFood()
	else
		-- remove tail
		local tail = table.remove(snake, 1)
		if tail and tail.rect then display.remove(tail.rect) end
	end
end

-- Input handling
local function onKey(event)
	if event.phase ~= "down" then return false end
	local k = event.keyName
	if k == "right" or k == "d" then
		if dir.x ~= -1 then nextDir = { x = 1, y = 0 } end
	elseif k == "left" or k == "a" then
		if dir.x ~= 1 then nextDir = { x = -1, y = 0 } end
	elseif k == "up" or k == "w" then
		if dir.y ~= 1 then nextDir = { x = 0, y = -1 } end
	elseif k == "down" or k == "s" then
		if dir.y ~= -1 then nextDir = { x = 0, y = 1 } end
	end
	return true
end

-- Touch/swipe controls
local touchStartX, touchStartY
local function onTouch(event)
	if event.phase == "began" then
		touchStartX, touchStartY = event.x, event.y
	elseif event.phase == "ended" and touchStartX then
		local dx = event.x - touchStartX
		local dy = event.y - touchStartY
		if math.abs(dx) > math.abs(dy) then
			if dx > 0 and dir.x ~= -1 then nextDir = { x = 1, y = 0 } end
			if dx < 0 and dir.x ~= 1 then nextDir = { x = -1, y = 0 } end
		else
			if dy > 0 and dir.y ~= -1 then nextDir = { x = 0, y = 1 } end
			if dy < 0 and dir.y ~= 1 then nextDir = { x = 0, y = -1 } end
		end
		touchStartX, touchStartY = nil, nil
	end
	return true
end

-- Game start
function startGame()
	-- initial snake of length 3 in center
	local startX = math.floor(cols / 2)
	local startY = math.floor(rows / 2)
	for i = 1,3 do
		local seg = { x = startX - (3 - i), y = startY }
		seg.rect = makeCell(seg.x, seg.y, {0.1, 0.8, 0.1})
		table.insert(snake, seg)
	end
	setScore(0)
	spawnFood()
	isRunning = true
	if gameTimer then timer.cancel(gameTimer) end
	gameTimer = timer.performWithDelay(moveDelay, step, 0)
end

-- HUD
scoreText = display.newText({ parent = g, text = "Score: 0", x = 70, y = 18, fontSize = 18, align = "left" })
scoreText.anchorX = 0

-- Start
Runtime:addEventListener("key", onKey)
Runtime:addEventListener("touch", onTouch)
startGame()
