-- (Creator = Thanh Phuc)
-- 💟 Thanh Phuc - Boombox Cầu Vồng Ảo + Nút Mở Di Chuyển Được 💟
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")

-- Giữ nguyên bộ phát âm thanh chuẩn của bạn
local LocalSound = Instance.new("Sound")
LocalSound.Name = "ThanhPhucLocalSound"
LocalSound.Parent = LocalPlayer:WaitForChild("PlayerWorkspace", 5) or workspace
LocalSound.Volume = 2
LocalSound.Looped = true

-- TẠO BOOMBOX CẦU VỒNG ẢO (Chỉ mình bạn thấy)
local FakeBoombox = nil
local function CreateFakeBoombox()
    if FakeBoombox then FakeBoombox:Destroy() end
    
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("UpperTorso") and not character:FindFirstChild("Torso") then return end
    local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
    
    -- Tạo khối Mesh cho Boombox
    FakeBoombox = Instance.new("SpecialMesh")
    FakeBoombox.MeshId = "rbxassetid://114134812" -- Mesh ID gốc của Boombox Roblox
    FakeBoombox.TextureId = "rbxassetid://114134769" -- Texture gốc để chạy hiệu ứng màu
    
    local part = Instance.new("Part")
    part.Name = "ThanhPhucBoombox"
    part.Size = Vector3.new(2, 2, 2)
    part.CanCollide = false
    part.Massless = true
    FakeBoombox.Parent = part
    part.Parent = character
    
    -- Gắn chặt Boombox vào lưng nhân vật
    local weld = Instance.new("Weld")
    weld.Part0 = torso
    weld.Part1 = part
    weld.C0 = CFrame.new(0, 0, 0.7) * CFrame.Angles(0, math.rad(180), 0) -- Căn chuẩn sau lưng
    weld.Parent = part
    
    -- Hiệu ứng đổi màu cầu vồng liên tục
    coroutine.wrap(function()
        local hue = 0
        while part and part.Parent do
            hue = (hue + 1) % 360
            local color = Color3.fromHSV(hue/360, 1, 1)
            part.Color = color
            -- Nếu thích đổi màu cả vân texture thì dùng dòng dưới, không thì nó đổi màu thân loa:
            FakeBoombox.VertexColor = Vector3.new(color.R, color.G, color.B)
            RunService.RenderStepped:Wait()
        end
    end)()
end

-- Tự động đeo lại loa khi nhân vật hồi sinh
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    if LocalSound.IsPlaying then
        CreateFakeBoombox()
    end
end)

-- TẠO GIAO DIỆN GUI
local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 250, 0, 220)
MainFrame.Position = UDim2.new(0.5, -125, 0.4, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Draggable = true
MainFrame.Active = true
MainFrame.Visible = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

-- Nút ẨN MENU
local HideBtn = Instance.new("TextButton", MainFrame)
HideBtn.Size = UDim2.new(0, 30, 0, 30)
HideBtn.Position = UDim2.new(0.85, 0, 0.05, 0)
HideBtn.Text = "-"
HideBtn.TextColor3 = Color3.new(1, 1, 1)
HideBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
Instance.new("UICorner", HideBtn)
HideBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false 
end)

-- NÚT MỞ MENU (Đã được bật tính năng DRAGGABLE để di chuyển tự do)
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 10, 0.5, 0)
OpenBtn.Text = "TP 🎵"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
OpenBtn.Draggable = true -- Bật tính năng kéo rê nút khắp màn hình!
OpenBtn.Active = true
Instance.new("UICorner", OpenBtn)
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true 
end)

-- Tiêu đề Menu
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(0.8, 0, 0, 30)
Title.Position = UDim2.new(0.05, 0, 0.05, 0)
Title.Text = "🎵 THANH PHÚC MUSIC"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Ô nhập ID Nhạc
local InputBox = Instance.new("TextBox", MainFrame)
InputBox.Size = UDim2.new(0.9, 0, 0, 40)
InputBox.Position = UDim2.new(0.05, 0, 0.25, 0)
InputBox.PlaceholderText = "Nhập ID nhạc..."
InputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
InputBox.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", InputBox)

-- Nút PHÁT NHẠC
local PlayBtn = Instance.new("TextButton", MainFrame)
PlayBtn.Size = UDim2.new(0.9, 0, 0, 40)
PlayBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
PlayBtn.Text = "PHÁT NHẠC"
PlayBtn.TextColor3 = Color3.new(1, 1, 1)
PlayBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
Instance.new("UICorner", PlayBtn)

-- Xử lý khi nhấn Phát Nhạc
PlayBtn.MouseButton1Click:Connect(function()
    local cleanID = InputBox.Text:match("%d+")
    if cleanID then
        -- Giữ nguyên âm thanh chuẩn của bạn
        LocalSound.SoundId = "rbxassetid://" .. cleanID
        LocalSound:Play()
        
        -- Gọi Boombox cầu vồng xuất hiện
        CreateFakeBoombox()
        print("Thanh Phuc đang phát nhạc + Đeo Boombox Cầu Vồng!")
    else
        InputBox.Text = ""
        InputBox.PlaceholderText = "ID không hợp lệ!"
    end
end)

