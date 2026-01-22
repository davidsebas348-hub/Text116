-- ==========================
-- TOGGLE GLOBAL HIGHLIGHT
-- ==========================
if _G.KEY_HIGHLIGHT_TOGGLE == nil then
    _G.KEY_HIGHLIGHT_TOGGLE = true -- activado por defecto
else
    _G.KEY_HIGHLIGHT_TOGGLE = not _G.KEY_HIGHLIGHT_TOGGLE
end

if _G.KEY_HIGHLIGHT_TOGGLE then
    print("ESP Highlight de llaves ACTIVADO ✅")
else
    print("ESP Highlight de llaves DESACTIVADO ❌")
end

-- ==========================
-- ESP Highlight Original
-- ==========================
if not game:IsLoaded() then game.Loaded:Wait() end
local Workspace = game:GetService("Workspace")

-- ESP storage persistente
if _G.KEY_HIGHLIGHTS == nil then _G.KEY_HIGHLIGHTS = {} end
local highlights = _G.KEY_HIGHLIGHTS

-----------------------------
-- FUNCIONES AUXILIARES
-----------------------------
local function isKey(obj)
    return obj:IsA("Tool") and obj:FindFirstChild("Handle")
end

local function getKeyColor(name)
    name = string.lower(name)

    if string.find(name, "purple") or string.find(name, "morado") or string.find(name, "violeta") then
        return Color3.fromRGB(170, 0, 255)
    end
    if string.find(name, "pink") or string.find(name, "rosa") or string.find(name, "rosado") then
        return Color3.fromRGB(255, 105, 180)
    end
    if string.find(name, "red") or string.find(name, "rojo") then
        return Color3.fromRGB(255, 50, 50)
    end
    if string.find(name, "yellow") or string.find(name, "amarillo") then
        return Color3.fromRGB(255, 255, 0)
    end
    if string.find(name, "blue") or string.find(name, "azul") then
        return Color3.fromRGB(0, 170, 255)
    end
    if string.find(name, "darkblue") or string.find(name, "azul oscuro") then
        return Color3.fromRGB(0, 0, 150)
    end
    if string.find(name, "orange") or string.find(name, "naranja") then
        return Color3.fromRGB(255, 165, 0)
    end
    if string.find(name, "green") or string.find(name, "verde") then
        return Color3.fromRGB(0, 255, 0)
    end

    return Color3.fromRGB(0, 170, 255)
end

-----------------------------
-- CREAR / REMOVER HIGHLIGHT
-----------------------------
local function addHighlight(tool)
    if highlights[tool] then
        highlights[tool].Enabled = _G.KEY_HIGHLIGHT_TOGGLE
        return
    end

    if not _G.KEY_HIGHLIGHT_TOGGLE then
        return
    end

    local handle = tool:FindFirstChild("Handle")
    if not handle then return end

    local hl = Instance.new("Highlight")
    hl.Name = "KeyHighlightESP"
    hl.Adornee = handle
    hl.FillColor = getKeyColor(tool.Name)
    hl.FillTransparency = 0.4
    hl.OutlineColor = Color3.fromRGB(0,0,0)
    hl.OutlineTransparency = 0.5
    hl.Enabled = true
    hl.Parent = handle

    highlights[tool] = hl
end

local function removeHighlight(tool)
    if highlights[tool] then
        highlights[tool]:Destroy()
        highlights[tool] = nil
    end
end

-----------------------------
-- ESCANEAR EXISTENTES
-----------------------------
for _, obj in ipairs(Workspace:GetDescendants()) do
    if isKey(obj) then
        addHighlight(obj)
    end
end

-----------------------------
-- DETECTAR NUEVAS LLAVES
-----------------------------
Workspace.DescendantAdded:Connect(function(obj)
    if isKey(obj) then
        task.wait(0.1)
        addHighlight(obj)
    end
end)

Workspace.DescendantRemoving:Connect(function(obj)
    removeHighlight(obj)
end)

-----------------------------
-- SI EL TOGGLE ES FALSE, DESTRUIR TODOS
-----------------------------
if not _G.KEY_HIGHLIGHT_TOGGLE then
    for tool, hl in pairs(highlights) do
        if hl then
            hl:Destroy()
            highlights[tool] = nil
        end
    end
end
