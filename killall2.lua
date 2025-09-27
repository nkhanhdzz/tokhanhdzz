local player = game:GetService("Players").LocalPlayer
local runService = game:GetService("RunService")

-- GUI chính
local gui = Instance.new("ScreenGui")
gui.Name = "KhánhScriptGUI"
gui.Parent = game.CoreGui

-- 7 màu cầu vồng
local rainbowColors = {
    Color3.fromRGB(255,0,0),
    Color3.fromRGB(255,127,0),
    Color3.fromRGB(255,255,0),
    Color3.fromRGB(0,255,0),
    Color3.fromRGB(0,0,255),
    Color3.fromRGB(75,0,130),
    Color3.fromRGB(148,0,211)
}
local function randomColor()
    return rainbowColors[math.random(1,#rainbowColors)]
end

-- Chữ trung tâm
local centerLabel = Instance.new("TextLabel")
centerLabel.Size = UDim2.new(1, 0, 0, 40) -- nhỏ gọn
centerLabel.Position = UDim2.new(0, 0, 0.45, 0)
centerLabel.BackgroundTransparency = 1
centerLabel.Text = "SICRIP BY TÔ NGỌC KHÁNH"
centerLabel.Font = Enum.Font.SourceSansBold
centerLabel.TextScaled = true
centerLabel.TextColor3 = Color3.fromRGB(255,255,255)
centerLabel.Parent = gui

-- Hiệu ứng chữ trung tâm
local angle = 0
runService.RenderStepped:Connect(function()
    centerLabel.TextColor3 = randomColor()
    centerLabel.Rotation = math.sin(angle) * 10
    centerLabel.TextTransparency = (math.sin(angle*2)+1)/4
    angle = angle + 0.1
end)

-- Hàm tạo chữ viền
local function createBorderLabel(text,pos,size)
    local lbl = Instance.new("TextLabel")
    lbl.Size = size
    lbl.Position = pos
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.Font = Enum.Font.SourceSansBold
    lbl.TextScaled = true
    lbl.TextColor3 = Color3.fromRGB(255,255,255)
    lbl.Parent = gui
    return lbl
end

-- Viền bốn cạnh
local borders = {}
table.insert(borders, createBorderLabel("SICRIP BY TÔ NGỌC KHÁNH", UDim2.new(0,0,0,0), UDim2.new(1,0,0,30))) -- top
table.insert(borders, createBorderLabel("SICRIP BY TÔ NGỌC KHÁNH", UDim2.new(0,0,0.95,0), UDim2.new(1,0,0,30))) -- bottom
table.insert(borders, createBorderLabel("SICRIP BY TÔ NGỌC KHÁNH", UDim2.new(0,0,0,0), UDim2.new(0,30,1,0))) -- left
table.insert(borders, createBorderLabel("SICRIP BY TÔ NGỌC KHÁNH", UDim2.new(0.97,0,0,0), UDim2.new(0,30,1,0))) -- right

-- Đổi màu chữ viền
task.spawn(function()
    while true do
        for _, lbl in ipairs(borders) do
            lbl.TextColor3 = randomColor()
        end
        task.wait(0.2)
    end
end)

-- Nút ON/OFF auto đánh
local isActive = false
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 100, 0, 50)
toggleButton.Position = UDim2.new(0.5, -50, 0.9, -30)
toggleButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
toggleButton.Text = "OFF"
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.TextSize = 20
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Parent = gui

toggleButton.MouseButton1Click:Connect(function()
    isActive = not isActive
    if isActive then
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        toggleButton.Text = "ON"
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        toggleButton.Text = "OFF"
    end
end)

-- Auto đánh full server
local lastTick = 0
runService.RenderStepped:Connect(function()
    if isActive and (tick() - lastTick > 0.5) then
        lastTick = tick()
        for _, otherPlayer in ipairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player and otherPlayer.Character then
                local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("Handle") then
                    tool:Activate()
                    for _, part in ipairs(otherPlayer.Character:GetChildren()) do
                        if part:IsA("BasePart") then
                            firetouchinterest(tool.Handle, part, 0)
                            firetouchinterest(tool.Handle, part, 1)
                        end
                    end
                end
            end
        end
    end
end)