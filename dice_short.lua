local c = {GREEN={46,204,113}, BLUE={52,120,246}, RED={231,60,60}, ORANGE={255,140,0}, YELLOW={250,210,40}, PURPLE={155,80,220}}
local names = {"GREEN","BLUE","RED","ORANGE","YELLOW","PURPLE"}

local parent = gethui and gethui() or game.Players.LocalPlayer.PlayerGui
if parent:FindFirstChild("DiceGui") then parent.DiceGui:Destroy() end

local gui = Instance.new("ScreenGui", parent)
gui.Name, gui.ResetOnSpawn = "DiceGui", false

local b = Instance.new("TextButton", gui)
b.Size, b.Position = UDim2.fromOffset(220, 80), UDim2.new(0.5, -110, 0.3, 0)
b.Text = "🎲 TAP FOR RANDOM COLOR"
b.TextColor3, b.TextStrokeTransparency = Color3.new(1, 1, 1), 0
b.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
b.Font, b.TextSize = Enum.Font.GothamBold, 15
b.Active, b.Draggable = true, true

b.Activated:Connect(function()
    local n = names[math.random(#names)]
    b.Text = "GUESS: " .. n
    b.BackgroundColor3 = Color3.fromRGB(unpack(c[n]))
end)
