-- KingAlan - MOBILE + PC SUPPORT + FIXED GUI (Menu Pasti Muncul)
-- Sudah dioptimasi khusus Handphone + Delta Executor

local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()
local RunService = game:GetService("RunService")
local Players = game.Players
local UserInputService = game:GetService("UserInputService")

local aimbotEnabled = true
local silentAimEnabled = true
local triggerbotEnabled = true
local espEnabled = true
local wallbangEnabled = true
local fov = 120
local smoothness = 0.75
local targetPart = "Head"

-- === GUI MOBILE + PC FIX ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KingAlanMobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999

-- Paksa ke CoreGui atau PlayerGui
if game:GetService("CoreGui"):FindFirstChild("KingAlanMobile") then
    game:GetService("CoreGui").KingAlanMobile:Destroy()
end

ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 460)  -- Lebih lebar untuk HP
MainFrame.Position = UDim2.new(0.5, -240, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 4
UIStroke.Color = Color3.fromRGB(255, 30, 30)
UIStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Text = "KINGALAN"
Title.Size = UDim2.new(1, 0, 0, 55)
Title.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = MainFrame

Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 12)

-- Toggle ON/OFF
local function createToggle(text, yPos, varName)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -40, 0, 42)
    frame.Position = UDim2.new(0, 20, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    frame.Parent = MainFrame
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1,1,1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 17
    label.Parent = frame

    local status = Instance.new("TextButton")
    status.Size = UDim2.new(0.28, 0, 0.85, 0)
    status.Position = UDim2.new(0.7, 0, 0.08, 0)
    status.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    status.Text = "ON"
    status.TextColor3 = Color3.new(1,1,1)
    status.Font = Enum.Font.GothamBold
    status.TextSize = 16
    status.Parent = frame
    Instance.new("UICorner", status).CornerRadius = UDim.new(0, 8)

    status.MouseButton1Click:Connect(function()
        _G[varName] = not _G[varName]
        if _G[varName] then
            status.Text = "ON"
            status.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        else
            status.Text = "OFF"
            status.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        end
    end)
end

_G.aimbotEnabled = true
_G.silentAimEnabled = true
_G.triggerbotEnabled = true
_G.espEnabled = true
_G.wallbangEnabled = true

createToggle("1. Visible Aimbot", 70, "aimbotEnabled")
createToggle("2. Silent Aim", 120, "silentAimEnabled")
createToggle("3. Triggerbot", 170, "triggerbotEnabled")
createToggle("4. ESP + Info", 220, "espEnabled")
createToggle("5. Wallbang", 270, "wallbangEnabled")

-- Target Buttons (lebih besar untuk HP)
local function createTargetBtn(text, x, part)
    local btn = Instance.new("TextButton")
    btn.Text = text
    btn.Size = UDim2.new(0, 140, 0, 45)
    btn.Position = UDim2.new(0, x, 0, 330)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    btn.Parent = MainFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    btn.MouseButton1Click:Connect(function() targetPart = part end)
end

createTargetBtn("🎯 Head", 30, "Head")
createTargetBtn("🛡️ Body", 175, "UpperTorso")
createTargetBtn("🦵 Legs", 320, "LowerTorso")

-- Hide & Close (besar untuk sentuh HP)
local HideBtn = Instance.new("TextButton")
HideBtn.Text = "HIDE GUI (-)"
HideBtn.Size = UDim2.new(0, 210, 0, 50)
HideBtn.Position = UDim2.new(0, 30, 0, 390)
HideBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
HideBtn.TextColor3 = Color3.new(1,1,1)
HideBtn.Font = Enum.Font.GothamBold
HideBtn.TextSize = 18
HideBtn.Parent = MainFrame
Instance.new("UICorner", HideBtn).CornerRadius = UDim.new(0, 10)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Text = "CLOSE ALL"
CloseBtn.Size = UDim2.new(0, 210, 0, 50)
CloseBtn.Position = UDim2.new(0, 250, 0, 390)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 10)

local EyeIcon = Instance.new("ImageButton")
EyeIcon.Size = UDim2.new(0, 130, 0, 130)
EyeIcon.Position = UDim2.new(0.5, -65, 0.35, 0)
EyeIcon.BackgroundTransparency = 1
EyeIcon.Image = "rbxassetid://21041884"
EyeIcon.Visible = false
EyeIcon.Parent = ScreenGui

MainFrame.Visible = true

local function toggleGUI()
    MainFrame.Visible = not MainFrame.Visible
    EyeIcon.Visible = not EyeIcon.Visible
end

HideBtn.MouseButton1Click:Connect(toggleGUI)
EyeIcon.MouseButton1Click:Connect(toggleGUI)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Keybind PC + Touch Support
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Minus then
        toggleGUI()
    end
end)

-- Force Menu Muncul
wait(0.5)
MainFrame.Visible = true

-- === AIMBOT LOGIC (tetap sama) ===
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 2
fovCircle.Color = Color3.fromRGB(255, 0, 0)
fovCircle.Radius = fov
fovCircle.Transparency = 0.7
fovCircle.Filled = false
fovCircle.NumSides = 64

local espObjects = {}

local function createESP(char)
    if espObjects[char] then return end
    local box = Drawing.new("Square")
    box.Thickness = 2; box.Color = Color3.fromRGB(255,0,0); box.Transparency = 1; box.Filled = false
    local name = Drawing.new("Text")
    name.Size = 16; name.Color = Color3.new(1,1,1); name.Outline = true; name.Center = true
    local health = Drawing.new("Text")
    health.Size = 14; health.Color = Color3.new(0,1,0); health.Outline = true; health.Center = true
    espObjects[char] = {box = box, name = name, health = health}
end

local function updateESP()
    for _, obj in pairs(espObjects) do
        obj.box.Visible = false; obj.name.Visible = false; obj.health.Visible = false
    end
    if not _G.espEnabled then return end
    for _, enemy in ipairs(Players:GetPlayers()) do
        if enemy \~= player and enemy.Character and enemy.Character:FindFirstChild("HumanoidRootPart") then
            local char = enemy.Character
            local root = char.HumanoidRootPart
            local humanoid = char:FindFirstChild("Humanoid")
            local success, pos, onScreen = pcall(function() return camera:WorldToViewportPoint(root.Position) end)
            if success and onScreen then
                createESP(char)
                local esp = espObjects[char]
                local top = camera:WorldToViewportPoint(root.Position + Vector3.new(0,3,0))
                local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0,3,0))
                local height = bottom.Y - top.Y
                local width = height * 0.6
                esp.box.Size = Vector2.new(width, height)
                esp.box.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                esp.box.Visible = true
                local distance = (root.Position - (player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character.HumanoidRootPart.Position or Vector3.new())).Magnitude
                esp.name.Text = enemy.Name .. " [" .. math.floor(distance) .. "m]"
                esp.name.Position = Vector2.new(pos.X, pos.Y - height/2 - 15)
                esp.name.Visible = true
                if humanoid then
                    local hpRatio = humanoid.Health / humanoid.MaxHealth
                    esp.health.Text = math.floor(humanoid.Health)
                    esp.health.Color = Color3.fromRGB(255*(1-hpRatio), 255*hpRatio, 0)
                    esp.health.Position = Vector2.new(pos.X, pos.Y + height/2 + 5)
                    esp.health.Visible = true
                end
            end
        end
    end
end

local function getClosestTarget()
    local closest, shortest = nil, fov
    for _, enemy in ipairs(Players:GetPlayers()) do
        if enemy \~= player and enemy.Character and enemy.Character:FindFirstChild("Humanoid") and enemy.Character.Humanoid.Health > 0 then
            local part = enemy.Character:FindFirstChild(targetPart) or enemy.Character:FindFirstChild("Head")
            if part then
                local success, screenPos, onScreen = pcall(function() return camera:WorldToViewportPoint(part.Position) end)
                if success and onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
                    if dist < shortest then
                        shortest = dist
                        closest = part
                    end
                end
            end
        end
    end
    return closest
end

local aimConnection = RunService.Heartbeat:Connect(function()
    fovCircle.Position = Vector2.new(mouse.X, mouse.Y)
    fovCircle.Visible = true
    updateESP()
    
    if _G.triggerbotEnabled then
        local target = mouse.Target
        if target and target.Parent and target.Parent:FindFirstChild("Humanoid") and target.Parent.Humanoid.Health > 0 and target.Parent \~= player.Character then
            mouse1click()
            task.wait(0.08)
        end
    end
    
    if not _G.aimbotEnabled then return end
    local target = getClosestTarget()
    if target then
        pcall(function()
            local current = camera.CFrame
            camera.CFrame = current:Lerp(CFrame.lookAt(current.Position, target.Position + target.Velocity * 0.05), smoothness)
        end)
    end
    task.wait(math.random(1,4)/100)
end)

local mt = getrawmetatable(game)
local old = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local args = {...}
    if _G.silentAimEnabled and getnamecallmethod() == "FireServer" then
        local target = getClosestTarget()
        if target and (self.Name:lower():find("bullet") or self.Name:lower():find("hit") or self.Name:lower():find("shoot") or self.Name:lower():find("damage")) then
            local offset = Vector3.new(math.random(-2,2), math.random(-2,2), math.random(-2,2)) * 0.2
            args[1] = target.Position + (target.Velocity * 0.08) + offset
        end
    end
    return old(self, unpack(args))
end)
setreadonly(mt, true)

print("KingAlan Mobile Version Loaded 🔥")
print("Menu harusnya langsung muncul. Tekan '-' atau klik Eye Icon.")
