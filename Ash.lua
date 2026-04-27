-- [[ ASHISH HUB: FINAL GOD EDITION ]]
-- Features: Auto Clicker, Gamepass Giver, Movement, Combat, Visuals, Minimize UI

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local ContentFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

-- Setup UI
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "AshishHub_GodEdition"

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 255) -- Cyan Neon
MainFrame.Position = UDim2.new(0.5, -110, 0.3, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 300)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, -40, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.Text = "ASHISH HUB V2"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.SourceSansBold

-- Minimize Button
MinBtn.Parent = MainFrame
MinBtn.Position = UDim2.new(1, -35, 0, 5)
MinBtn.Size = UDim2.new(0, 30, 0, 25)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Content Frame (Scrolling)
ContentFrame.Parent = MainFrame
ContentFrame.Position = UDim2.new(0, 5, 0, 40)
ContentFrame.Size = UDim2.new(1, -10, 1, -45)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 4
ContentFrame.CanvasSize = UDim2.new(0, 0, 2, 0)

UIListLayout.Parent = ContentFrame
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Padding = UDim.new(0, 7)

-- Function to Create Buttons
local function CreateBtn(txt, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 180, 0, 35)
    btn.BackgroundColor3 = color
    btn.Text = txt
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = ContentFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(callback)
    return btn
end

--- [[ LOGIC & FEATURES ]] ---

-- 1. AUTO CLICKER
local clicking = false
CreateBtn("Auto Clicker (OFF)", Color3.fromRGB(80, 0, 0), function(self)
    clicking = not clicking
    if clicking then
        self.Text = "Auto Clicker (ON)"
        self.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        task.spawn(function()
            while clicking do
                local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then tool:Activate() end
                game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                task.wait(0.01)
            end
        end)
    else
        self.Text = "Auto Clicker (OFF)"
        self.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    end
end)

-- 2. GAMEPASS GIVER
CreateBtn("Force Unlock Gamepasses", Color3.fromRGB(0, 100, 200), function()
    for _, item in pairs(game:GetDescendants()) do
        if item:IsA("Tool") and (item.Parent.Name == "ReplicatedStorage" or item.Parent.Name == "Lighting") then
            item:Clone().Parent = game.Players.LocalPlayer.Backpack
        end
    end
    print("Bypass Attempted!")
end)

-- 3. HITBOX EXPANDER
CreateBtn("Hitbox Expander (Big Head)", Color3.fromRGB(150, 100, 0), function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Name ~= game.Players.LocalPlayer.Name then
            pcall(function()
                v.Character.Head.Size = Vector3.new(5, 5, 5)
                v.Character.Head.Transparency = 0.5
                v.Character.Head.CanCollide = false
            end)
        end
    end
end)

-- 4. VIP SPEED & JUMP
local speedOn = false
CreateBtn("VIP Speed/Jump", Color3.fromRGB(100, 0, 150), function()
    speedOn = not speedOn
    if speedOn then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 80
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 150
    else
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
    end
end)

-- 5. ESP (WALLHACK)
CreateBtn("Enable ESP", Color3.fromRGB(0, 150, 150), function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Name ~= game.Players.LocalPlayer.Name then
            local highlight = Instance.new("Highlight")
            highlight.Parent = v.Character
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
        end
    end
end)

-- 6. INFINITE YIELD (ADMIN)
CreateBtn("Open Admin Panel", Color3.fromRGB(50, 50, 50), function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

-- 7. FULL BRIGHT
CreateBtn("Full Bright", Color3.fromRGB(200, 200, 200), function()
    game:GetService("Lighting").Brightness = 2
    game:GetService("Lighting").ClockTime = 14
    game:GetService("Lighting").GlobalShadows = false
end)

-- MINIMIZE LOGIC
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    if not minimized then
        ContentFrame.Visible = false
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 35), "Out", "Quad", 0.3, true)
        MinBtn.Text = "+"
        minimized = true
    else
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 300), "Out", "Quad", 0.3, true)
        task.wait(0.3)
        ContentFrame.Visible = true
        MinBtn.Text = "-"
        minimized = false
    end
end)

print("Ashish Hub: Final God Edition Loaded Successfully!")

