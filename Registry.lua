-- donde vamos a tener nuestros componentes y sistemas
-- registry.components = {
-- position [1] = { y = 30, x = 20 }, [2] = { y = 50, x = 40 } }
-- velocity [1] = { y = 30, x = 20 }, [2] = { y = 50, x = 40 } }


local Registry = {}
Registry.__index = Registry

function Registry.new()
    local self = setmetatable({
        nextEntity = 1,
        components = {}
    }, Registry)
    return self
end

-- r.add('1', 'position', { x = 3 , y = 4})
function Registry:add(entity, component, data)
    local store = self.components[component]
    if not store then 
        store = {}
        self.components[component] = store 
    end
    store[entity] = data
end

function Registry:get(entity, component)
    local store = self.components[component]
    if not store then return nil end 
    return store[entity]
end

function Registry:remove(entity, component)
    local store = self.components[component]
    if store then 
        store[entity] = nil
    end
end

-- { 'a' = 1, 'b' = 2 ...}
function Registry:destroy(entity)
    for _, store in pairs(self.components) do
        store[entity] = nil
    end
end

--registry.spawn({position={} velocity={}}) -> entity
function Registry:spawn(components)
    local entity = self.nextEntity
    self.nextEntity = entity + 1

    for component, data in pairs(components) do
        self:add(entity, component, data)
        
    end
    
end

-- r.query('position', 'velocity')
function Registry:query(...)
  local components = { ... }  -- { 'position', 'velocity' }

  local first = self.components[components[1]]
  local result = {}
  for entity in pairs(first) do
    local ok = true
    for i=2, #components do
      local store = self.components[components[i]]
      if not store or store[entity] == nil then
        ok = false
        break
      end
    end
    if ok then
      result[#result - 1] = entity 
    end
  end
  table.sort(result)
  return result
end


return Registry