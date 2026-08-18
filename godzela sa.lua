-- =============================================
-- سكربت قودزيلا - BlockSpin
-- حقوق خاصة: by@RWL
-- المفتاح: by@RWL123
-- واجهة مطابقة للأصل ✅
-- =============================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

-- 🔐 المفتاح
local CorrectKey = "by@RWL123"
local KeyVerified = false

-- =============================================
-- واجهة قودزيلا
-- =============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodzillaUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 15, 20)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(200, 0, 0)
MainFrame.CornerRadius = UDim.new(0, 12)
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 15)
Title.BackgroundTransparency = 1
Title.Text = "welcome to the"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.Gotham
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = MainFrame

local NameLbl = Instance.new("TextLabel")
NameLbl.Size = UDim2.new(1, -20, 0, 50)
NameLbl.Position = UDim2.new(0, 10, 0, 50)
NameLbl.BackgroundTransparency = 1
NameLbl.Text = "GODZILLA"
NameLbl.TextColor3 = Color3.fromRGB(255,0,0)
NameLbl.Font = Enum.Font.GothamBlack
NameLbl.TextSize = 36
NameLbl.TextXAlignment = Enum.TextXAlignment.Center
NameLbl.Parent = MainFrame

local Credit = Instance.new("TextLabel")
Credit.Size = UDim2.new(1, -20, 0, 20)
Credit.Position = UDim2.new(0, 10, 0, 105)
Credit.BackgroundTransparency = 1
Credit.Text = "حقوق خاصة: by@RWL"
Credit.TextColor3 = Color3.fromRGB(150,150,150)
Credit.Font = Enum.Font.Gotham
Credit.TextSize = 12
Credit.TextXAlignment = Enum.TextXAlignment.Center
Credit.Parent = MainFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -30, 0, 50)
KeyBox.Position = UDim2.new(0, 15, 0, 140)
KeyBox.BackgroundColor3 = Color3.fromRGB(60,25,25)
KeyBox.BorderSizePixel = 2
KeyBox.BorderColor3 = Color3.fromRGB(150,0,0)
KeyBox.CornerRadius = UDim.new(0, 8)
KeyBox.Text = ""
KeyBox.PlaceholderText = "أدخل المفتاح..."
KeyBox.TextColor3 = Color3.fromRGB(255,255,255)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = MainFrame

local Redeem = Instance.new("TextButton")
Redeem.Size = UDim2.new(1, -30, 0, 55)
Redeem.Position = UDim2.new(0, 15, 0, 210)
Redeem.BackgroundColor3 = Color3.fromRGB(255,0,0)
Redeem.CornerRadius = UDim.new(0, 8)
Redeem.Text = "> Redeem"
Redeem.TextColor3 = Color3.fromRGB(255,255,255)
Redeem.Font = Enum.Font.GothamBold
Redeem.TextSize = 16
Redeem.AutoLocalize = false
Redeem.Parent = MainFrame

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 0, 280)
Status.BackgroundTransparency = 1
Status.Text = ""
Status.TextColor3 = Color3.fromRGB(0,255,100)
Status.Font = Enum.Font.Gotham
Status.TextSize = 14
Status.TextXAlignment = Enum.TextXAlignment.Center
Status.Parent = MainFrame

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 35, 0, 35)
Close.Position = UDim2.new(1, -45, 0, 10)
Close.BackgroundColor3 = Color3.fromRGB(180,0,0)
Close.CornerRadius = UDim.new(1,0)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255,255,255)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.Parent = MainFrame

-- =============================================
-- الأحداث
-- =============================================
Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

Redeem.MouseButton1Click:Connect(function()
    if KeyBox.Text == CorrectKey then
        Status.Text = "✅ Key Correct!"
        Status.TextColor3 = Color3.fromRGB(0,255,100)
        KeyVerified = true
        task.wait(1.5)
        ScreenGui:Destroy()
        StartScript()
    else
        Status.Text = "❌ Wrong Key!"
        Status.TextColor3 = Color3.fromRGB(255,50,50)
    end
end)

-- =============================================
-- تشغيل السكربت
-- =============================================
function StartScript()
    print("✅ GODZILLA Running | by@RWL")

    local RunService = game:GetService("RunService")
    local WS = game:GetService("Workspace")

    local Settings = {
        Speed=1.5,JumpPower=6.5,Smooth=5,MaxDist=1000,
        AimActive=true,ESP_Active=true
    }
    local Drawings = {}

    local function ClearDraw()
        for i=#Drawings,1,-1 do
            local d=Drawings[i]
            if d and d.Remove then d:Remove() end
            Drawings[i]=nil
        end
    end

    local function Dist(p)
        if not LP.Character or not p.Character then return 9999 end
        local A=LP.Character:FindFirstChild("HumanoidRootPart")
        local B=p.Character:FindFirstChild("HumanoidRootPart")
        if not A or not B then return 9999 end
        return math.floor((A.Position-B.Position).Magnitude)
    end

    local function GetTarget()
        local T,Dmin=nil,math.huge
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LP and p.Character then
                local H=p.Character:FindFirstChild("Humanoid")
                local Hd=p.Character:FindFirstChild("Head")
                if H and H.Health>0 and Hd then
                    local d=Dist(p)
                    if d<Dmin and d<Settings.MaxDist then Dmin=d;T=Hd end
                end
            end
        end
        return T
    end

    local function DrawESP(p)
        if not Settings.ESP_Active then return end
        if not p.Character then return end
        local H=p.Character:FindFirstChild("Humanoid")
        local Hd=p.Character:FindFirstChild("Head")
        if not H or H.Health<=0 or not Hd then return end
        local d=Dist(p)
        if d>Settings.MaxDist then return end

        local Pos,OnScr=WS.CurrentCamera:WorldToScreenPoint(Hd.Position)
        if not OnScr then return end
        local X,Y=Pos.X,Pos.Y
        local Oy=-60

        local function Txt(t)
            local Tx=Drawing.new("Text")
            for k,v in pairs(t) do Tx[k]=v end
            table.insert(Drawings,Tx)
        end

        Txt({Text=p.Name,Position=Vector2.new(X-40,Y+Oy),Color=Color3.fromRGB(255,255,255),Size=14,Center=true}) Oy+=15
        Txt({Text="HP: "..math.floor(H.Health),Position=Vector2.new(X-40,Y+Oy),Color=Color3.fromRGB(255,50,50),Size=12,Center=true}) Oy+=15
        Txt({Text=d.."m",Position=Vector2.new(X-40,Y+Oy),Color=Color3.fromRGB(255,200,0),Size=12,Center=true})

        if LP.Character and LP.Character.Head then
            local MP=WS.CurrentCamera:WorldToScreenPoint(LP.Character.Head.Position)
            local Ln=Drawing.new("Line")
            Ln.From=Vector2.new(MP.X,MP.Y)
            Ln.To=Vector2.new(X,Y)
            Ln.Color=Color3.fromRGB(255,0,0)
            Ln.Thickness=1.5
            table.insert(Drawings,Ln)
        end
    end

    local JumpState=0
    RunService.RenderStepped:Connect(function()
        if not KeyVerified then return end
        ClearDraw()

        -- حركة
        local C=LP.Character
        if C then
            local H=C:FindFirstChild("Humanoid")
            if H then
                if H.Floor~=Enum.NormalId.Top then
                    if JumpState==0 then JumpState=1
                    elseif JumpState==1 and UIS:IsKeyDown(Enum.KeyCode.Space) then
                        H:ChangeState(Enum.HumanoidStateType.Jumping)
                        C.HumanoidRootPart.Velocity=Vector3.new(0,Settings.JumpPower,0)
                        JumpState=2
                    end
                else JumpState=0 end
                H.WalkSpeed=Settings.Speed*16
            end
        end

        -- ايم بوت
        if Settings.AimActive and UIS:IsKeyDown(Enum.UserInputType.MouseButton1) then
            local T=GetTarget()
            if T then
                local Cam=WS.CurrentCamera
                local Dir=(T.Position-Cam.CFrame.Position).Unit
                Cam.CFrame=Cam.CFrame:Lerp(CFrame.new(Cam.CFrame.Position,Cam.CFrame.Position+Dir),1/Settings.Smooth)
            end
        end

        -- ESP
        for _,p in ipairs(Players:GetPlayers()) do
            task.spawn(DrawESP,p)
        end
    end)
end
