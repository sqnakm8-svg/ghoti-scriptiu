-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0,200,0,200)
Frame.Position = UDim2.new(0,20,0,100)
Frame.BackgroundColor3 = Color3.fromRGB(30,30,30)

-- زر تصغير/تكبير
local Toggle = Instance.new("TextButton", ScreenGui)
Toggle.Size = UDim2.new(0,60,0,60)
Toggle.Position = UDim2.new(0,20,0,40)
Toggle.Text = "☰"

local open = true
Toggle.MouseButton1Click:Connect(function()
    open = not open
    Frame.Visible = open
end)

-- زر الطيران
local FlyBtn = Instance.new("TextButton", Frame)
FlyBtn.Size = UDim2.new(1,0,0,50)
FlyBtn.Position = UDim2.new(0,0,0,0)
FlyBtn.Text = "تشغيل الطيران"

-- متغيرات الطيران
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

local flying = false
local speed = 60

local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(1,1,1) * 1000000

local UIS = game:GetService("UserInputService")

-- زر الطيران داخل القائمة
FlyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    
    if flying then
        bv.Parent = hrp
        FlyBtn.Text = "ايقاف الطيران"
    else
        bv.Parent = nil
        FlyBtn.Text = "تشغيل الطيران"
    end
end)

-- حركة الطيران
game:GetService("RunService").RenderStepped:Connect(function()
    if flying then
        local cam = workspace.CurrentCamera
        local moveDir = Vector3.new()

        if UIS:IsKeyDown(Enum.KeyCode.W) then
            moveDir = moveDir + cam.CFrame.LookVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.S) then
            moveDir = moveDir - cam.CFrame.LookVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.A) then
            moveDir = moveDir - cam.CFrame.RightVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.D) then
            moveDir = moveDir + cam.CFrame.RightVector
        end

        bv.Velocity = moveDir * speed
    end
end)
