local UIS = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local colors = {Color3.fromRGB(231,60,60), Color3.fromRGB(255,140,0), Color3.fromRGB(250,210,40), Color3.fromRGB(46,204,113), Color3.fromRGB(52,120,246), Color3.fromRGB(155,80,220)}
local names = {"RED","ORANGE","YELLOW","GREEN","BLUE","PURPLE"}
local white = Color3.new(1, 1, 1)

local parent = gethui and gethui() or game.Players.LocalPlayer.PlayerGui
if parent:FindFirstChild("DiceGui") then parent.DiceGui:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.Parent = "DiceGui", false, parent

local function new(class, p, x, y, w, h, bg)
    local o = Instance.new(class)
    o.Position, o.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h)
    o.BackgroundColor3 = bg or Color3.fromRGB(20, 16, 35)
    if class ~= "Frame" then
        o.Text, o.TextColor3, o.Font, o.TextSize = "", white, Enum.Font.FredokaOne, 15
        o.TextStrokeTransparency = 0.4
    end
    Instance.new("UICorner", o)
    o.Parent = p
    return o
end

local frame = new("Frame", gui, 0, 0, 250, 270)
frame.Position = UDim2.new(0.6, 0, 0.15, 0)
local stroke = Instance.new("UIStroke", frame)
stroke.Thickness, stroke.Color = 4, white
local keys = {}
for i = 0, 6 do keys[i+1] = ColorSequenceKeypoint.new(i/6, Color3.fromHSV((i % 6)/6, 0.9, 1)) end
local glow = Instance.new("UIGradient", stroke)
glow.Color = ColorSequence.new(keys)

local title = new("TextLabel", frame, 10, 4, 230, 28)
title.Text, title.Active = "✨ Cass's Dice Tracker ✨", true
local result = new("TextLabel", frame, 10, 36, 230, 60, Color3.fromRGB(45, 40, 70))
result.Text, result.TextSize = "???", 28
local roll = new("TextButton", frame, 10, 102, 230, 36, Color3.fromRGB(255, 45, 150))
roll.Text = "🔥 RANDOM PICK 🔥"
local note = new("TextLabel", frame, 10, 140, 230, 16)
note.Text, note.TextSize = "random pick, no win guaranteed", 12
local info = new("TextLabel", frame, 10, 196, 160, 20)
info.Text = "HISTORY (tap colors rolled)"
info.TextSize = 11
local clear = new("TextButton", frame, 180, 196, 60, 20, Color3.fromRGB(70, 60, 100))
clear.Text = "Clear"

local history, slots = {}, {}
for i = 1, 8 do
    slots[i] = new("Frame", frame, 11 + (i-1)*29, 224, 25, 25, Color3.fromRGB(45, 40, 70))
end
local function refresh()
    for i = 1, 8 do
        slots[i].BackgroundColor3 = history[i] and colors[history[i]] or Color3.fromRGB(45, 40, 70)
    end
end
for i = 1, 6 do
    local b = new("TextButton", frame, 12 + (i-1)*39, 160, 31, 31, colors[i])
    b.MouseButton1Click:Connect(function()
        table.insert(history, 1, i)
        history[9] = nil
        refresh()
    end)
end
clear.MouseButton1Click:Connect(function()
    history = {}
    refresh()
end)

local rolling = false
roll.MouseButton1Click:Connect(function()
    if rolling then return end
    rolling = true
    for i = 1, 16 do
        local n = i % 6 + 1
        if i == 16 then n = math.random(6) end
        result.Text, result.BackgroundColor3 = names[n], colors[n]
        task.wait(0.03 + i * 0.007)
    end
    rolling = false
end)

local drag, from, start
local function isPress(i)
    return i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1
end
title.InputBegan:Connect(function(i)
    if isPress(i) then drag, from, start = i, i.Position, frame.Position end
end)
local conns = {
    UIS.InputChanged:Connect(function(i)
        if drag and (i == drag or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - from
            frame.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y)
        end
    end),
    UIS.InputEnded:Connect(function(i) if isPress(i) then drag = nil end end),
    Run.RenderStepped:Connect(function() glow.Rotation = os.clock() * 120 % 360 end),
}
gui.Destroying:Connect(function()
    for _, c in ipairs(conns) do c:Disconnect() end
end)
