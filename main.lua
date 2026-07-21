-- main ---
-- here are the main functions of the game, which are called by LOVE framework
-- the callbacks are: load, update, draw

-- load the loop module
-- local game = require("loop")

local Scene = require('ecs.Scene')

local currentScene


function love.load()
    -- game.load()
    local scene = Scene.new('welcome')

    currentScene = scene
end

function love.update(dt)
    -- game.update(dt)
    currentScene:update(dt)
end

function love.draw()
    -- game.draw()
    currentScene:render()
end

