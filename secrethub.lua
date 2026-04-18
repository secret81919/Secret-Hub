local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "SECRET PROJECT 2026",
   LoadingTitle = "System Loading...",
   LoadingSubtitle = "by Secret",
   ConfigurationSaving = { Enabled = false },
   KeySystem = true,
   KeySettings = {
      Title = "Access Required",
      Subtitle = "Protected System",
      Note = "", 
      FileName = "SecretKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"Secrethub"} 
   }
})

local MainTab = Window:CreateTab("Movement", 4483362458)

-- Настройка WalkSpeed
local SpeedValue = 16
MainTab:CreateSlider({
   Name = "Walk Speed",
   Range = {16, 500},
   Increment = 1,
   Suffix = " studs/s",
   CurrentValue = 16,
   Flag = "WS_Slider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

-- Настройка Fly
local Flying = false
local FlySpeed = 50
MainTab:CreateToggle({
   Name = "Enable Flight",
   CurrentValue = false,
   Flag = "Fly_Toggle",
   Callback = function(Value)
      Flying = Value
      if Flying then
          local LP = game.Players.LocalPlayer
          local Mouse = LP:GetMouse()
          local Root = LP.Character:WaitForChild("HumanoidRootPart")
          
          task.spawn(function()
              local BV = Instance.new("BodyVelocity")
              BV.Parent = Root
              BV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
              while Flying do
                  BV.Velocity = Mouse.Hit.LookVector * FlySpeed
                  task.wait()
              end
              BV:Destroy()
          end)
      end
   end,
})

MainTab:CreateSlider({
   Name = "Flight Speed",
   Range = {10, 1000},
   Increment = 10,
   Suffix = " speed",
   CurrentValue = 50,
   Flag = "FS_Slider",
   Callback = function(Value)
      FlySpeed = Value
   end,
})

Rayfield:Notify({
   Title = "Authorized",
   Content = "Welcome back.",
   Duration = 3,
   Image = 4483362458,
})
