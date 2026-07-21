local Registry = require('ecs.Registry')

local Scene = {}
Scene.__index = Scene

function Scene.new(name)
    local self = setmetatable({
        name = name,
        registry = Registry.new(),
        systems = {},
    }, Scene)
end

function Scene:addSystem(system)
    self.system[#self.system+1] = system
end

function Scene:load(self)
    for i, system in ipairs(self.systems) do
        if system.setup then
            system.load(self)
        end
    end
end


function Scene:unload()
    for i, system in ipairs(self.systems) do
        if system.setup then
            system.unload()
        end
    end
end


function Scene:update(dt)
    for i, system in ipairs(self.systems) do
        if system.setup then
            system.update(dt)
        end
    end
end


function Scene:render()
    for i, system in ipairs(self.systems) do
        if system.setup then
            system.render()
        end
    end
end