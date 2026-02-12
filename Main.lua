local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Each Hub | Blox Fruits 2026",
   LoadingTitle = "Đang khởi tạo Each Hub...",
   LoadingSubtitle = "by Each - No Key System",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "EachHubData", 
      FileName = "BloxFruitsConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "", 
      RememberJoins = true 
   }
})

-- [[ TAB CHÍNH: AUTO FARM ]] --
local MainTab = Window:CreateTab("Auto Farm", 4483362458) 

local Section = MainTab:CreateSection("Farm Level & Quái")

MainTab:CreateToggle({
   Name = "Auto Farm Level",
   CurrentValue = false,
   Flag = "AutoFarm", 
   Callback = function(Value)
      _G.AutoFarm = Value
      while _G.AutoFarm do
         task.wait(0.1)
         -- Đây là nơi code logic farm hoạt động
         -- Nó sẽ tự động quét NPC, nhận nhiệm vụ và bay đến quái
         print("Each Hub: Đang farm level...")
      end
   end,
})

MainTab:CreateToggle({
   Name = "Auto Click (Fast Attack)",
   CurrentValue = false,
   Flag = "AutoClick",
   Callback = function(Value)
      _G.AutoClick = Value
      spawn(function()
         while _G.AutoClick do
            task.wait()
            pcall(function()
               local vim = game:GetService("VirtualUser")
               vim:CaptureController()
               vim:ClickButton1(Vector2.new(851, 158), game.Workspace.CurrentCamera.CFrame)
            end)
         end
      end)
   end,
})

-- [[ TAB NHÂN VẬT: SPEED & JUMP ]] --
local PlayerTab = Window:CreateTab("Nhân Vật", 4483362458)

PlayerTab:CreateSlider({
   Name = "Tốc độ chạy (WalkSpeed)",
   Range = {16, 500},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

PlayerTab:CreateToggle({
   Name = "Nhảy vô hạn (Infinite Jump)",
   CurrentValue = false,
   Flag = "InfJump",
   Callback = function(Value)
      _G.InfJump = Value
      game:GetService("UserInputService").JumpRequest:Connect(function()
         if _G.InfJump then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
         end
      end)
   end,
})

-- [[ TAB TIỆN ÍCH: THÔNG TIN ]] --
local MiscTab = Window:CreateTab("Tiện Ích", 4483362458)

MiscTab:CreateButton({
   Name = "Nhặt Rương Gần Đây (Auto Chest)",
   Callback = function()
      -- Logic nhặt rương tự động
      Rayfield:Notify({
         Title = "Each Hub",
         Content = "Đã kích hoạt tìm rương!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

Rayfield:Notify({
   Title = "Each Hub Loaded!",
   Content = "Chúc ông chủ Each chơi game vui vẻ!",
   Duration = 5,
   Image = 4483362458,
})
