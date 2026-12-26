local c = {GREEN={46,204,113}, BLUE={52,120,246}, RED={231,60,60}, ORANGE={255,140,0}, YELLOW={250,210,40}, PURPLE={155,80,220}}
local names = {"GREEN","BLUE","RED","ORANGE","YELLOW","PURPLE"}

local parent = gethui and gethui() or game.Players.LocalPlayer.PlayerGui
if parent:FindFirstChild("DiceGui") then parent.DiceGui:Destroy() end

local gui = Instance.new("ScreenGui", parent)
gui.Name, gui.ResetOnSpawn = "DiceGui", false

local function style(o, y, text)
    o.Size, o.Position = UDim2.fromOffset(220, 60), UDim2.new(0.5, -110, 0.3, y)
    o.Text, o.Font, o.TextSize = text, Enum.Font.GothamBold, 18
    o.TextColor3, o.TextStrokeTransparency = Color3.new(1, 1, 1), 0
    o.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    o.Parent = gui
    return o
end

local result = style(Instance.new("TextLabel"), 0, "???")
local button = style(Instance.new("TextButton"), 65, "PICK RANDOM COLOR")

button.MouseButton1Click:Connect(function()
    local n = names[math.random(#names)]
    result.Text = n
    result.BackgroundColor3 = Color3.fromRGB(unpack(c[n]))
end)
