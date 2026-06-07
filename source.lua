local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Lighting = game:GetService("Lighting")

local Window = Rayfield:CreateWindow({
   Name = "M7nk Apocalypse Hub 🌋 | 🗿",
   LoadingTitle = "مرحبا يا أسطورة!",
   LoadingSubtitle = "شكرا لاختيارك لسكربتنا !! استمتع في التخريب 👌"
})

local Tab = Window:CreateTab("التحكم الشامل", nil)

-- [إضافة ميزة التشغيل والإيقاف]
Tab:CreateButton({Name = "تشغيل سماعات الدمار (الإزعاج) 🔊", Callback = function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local sound = Instance.new("Sound", plr.Character.HumanoidRootPart)
            sound.Name = "M7nkSound" -- عشان نقدر نمسحه بعدين
            sound.SoundId = "rbxassetid://12221967"
            sound.Volume = 10
            sound.Looped = true
            sound:Play()
        end
    end
end})

Tab:CreateButton({Name = "إيقاف كل الأصوات 🔇", Callback = function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character then
            for _, v in pairs(plr.Character:GetDescendants()) do
                if v:IsA("Sound") and v.Name == "M7nkSound" then v:Destroy() end
            end
        end
    end
end})

-- باقي الميزات
Tab:CreateSlider({Name = "السرعة الخارقة", Range = {16, 200}, Increment = 10, Callback = function(v) 
    LocalPlayer.Character.Humanoid.WalkSpeed = v 
end})

Tab:CreateButton({Name = "مود يوم القيامة (البركان) 🌋", Callback = function()
    Lighting.Ambient = Color3.fromRGB(255, 0, 0)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 0, 0)
    Lighting.Brightness = 5
    local fog = Instance.new("Atmosphere", Lighting)
    fog.Density = 0.5; fog.Color = Color3.fromRGB(255, 0, 0)
end})

Rayfield:Notify({
    Title = "تم التحديث!", 
    Content = "الآن يمكنك تشغيل وإيقاف الأصوات متى شئت يا أسطورة! 🗿", 
    Duration = 5
})
