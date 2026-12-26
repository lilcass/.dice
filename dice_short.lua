local UIS = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local c = {GREEN={46,204,113}, BLUE={52,120,246}, RED={231,60,60}, ORANGE={255,140,0}, YELLOW={250,210,40}, PURPLE={155,80,220}}
local names = {"GREEN","BLUE","RED","ORANGE","YELLOW","PURPLE"}

local parent = gethui and gethui() or game.Players.LocalPlayer.PlayerGui
if parent:FindFirstChild("DiceGui") then parent.DiceGui:Destroy() end

local function new(class, props, p)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = p
    return o
end
local function round(o, r) new("UICorner", {CornerRadius = UDim.new(0, r)}, o) end
local white = Color3.new(1, 1, 1)

local gui = new("ScreenGui", {Name="DiceGui", ResetOnSpawn=false}, parent)
local frame = new("Frame", {Size=UDim2.fromOffset(240, 200), Position=UDim2.new(0.5, -120, 0.25, 0), BackgroundColor3=Color3.fromRGB(20, 16, 35), Active=true}, gui)
round(frame, 16)
local stroke = new("UIStroke", {Thickness=4, Color=white}, frame)

local keys = {}
for i = 0, 6 do keys[i+1] = ColorSequenceKeypoint.new(i/6, Color3.fromHSV((i % 6)/6, 0.9, 1)) end
local glow = new("UIGradient", {Color=ColorSequence.new(keys)}, stroke)

local title = new("TextLabel", {Size=UDim2.new(1, -16, 0, 28), Position=UDim2.fromOffset(8, 2), BackgroundTransparency=1, Text="✨ Cass's Dice Color Predictor ✨", Font=Enum.Font.FredokaOne, TextScaled=true, TextColor3=white, Active=true}, frame)
new("TextLabel", {Size=UDim2.new(1, 0, 0, 14), Position=UDim2.fromOffset(0, 29), BackgroundTransparency=1, Text="random guess, just for fun", Font=Enum.Font.Gotham, TextSize=12, TextColor3=white}, frame)
local result = new("TextLabel", {Size=UDim2.new(1, -24, 0, 80), Position=UDim2.fromOffset(12, 45), BackgroundColor3=Color3.fromRGB(45, 40, 70), Text="???", Font=Enum.Font.FredokaOne, TextSize=36, TextColor3=white, TextStrokeTransparency=0}, frame)
round(result, 12)
local button = new("TextButton", {Size=UDim2.new(1, -24, 0, 50), Position=UDim2.fromOffset(12, 137), BackgroundColor3=Color3.fromRGB(255, 45, 150), Text="🔥 ROLL 🔥", Font=Enum.Font.FredokaOne, TextSize=22, TextColor3=white, TextStrokeTransparency=0}, frame)
round(button, 12)

local anim = Run.RenderStepped:Connect(function()
    glow.Rotation = (os.clock() * 120) % 360
    title.TextColor3 = Color3.fromHSV((os.clock() * 0.3) % 1, 0.6, 1)
end)

local function show(n)
    result.Text = n
    result.BackgroundColor3 = Color3.fromRGB(unpack(c[n]))
end

local rolling = false
button.MouseButton1Click:Connect(function()
    if rolling then return end
    rolling = true
    for i = 1, 18 do
        show(names[i % 6 + 1])
        task.wait(0.03 + i * 0.007)
    end
    show(names[math.random(#names)])
    rolling = false
end)

local drag, from, start
local function isPress(i)
    return i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1
end
title.InputBegan:Connect(function(i)
    if isPress(i) then drag, from, start = i, i.Position, frame.Position end
end)
local move = UIS.InputChanged:Connect(function(i)
    if drag and (i == drag or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - from
        frame.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y)
    end
end)
local stop = UIS.InputEnded:Connect(function(i)
    if isPress(i) then drag = nil end
end)

gui.Destroying:Connect(function()
    anim:Disconnect()
    move:Disconnect()
    stop:Disconnect()
end)
