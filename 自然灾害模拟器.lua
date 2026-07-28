local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/KingScriptAE/No-sirve-nada./refs/heads/main/main.lua"))()

function gradient(text, startColor, endColor)
    local result = ""
    local chars = {}
    
    for uchar in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        table.insert(chars, uchar)
    end
    
    local length = #chars
    
    for i = 1, length do
        local t = (i - 1) / math.max(length - 1, 1)
        local r = startColor.R + (endColor.R - startColor.R) * t
        local g = startColor.G + (endColor.G - startColor.G) * t
        local b = startColor.B + (endColor.B - startColor.B) * t
        
        result = result .. string.format('<font color="rgb(%d,%d,%d)">%s</font>', 
            math.floor(r * 255), 
            math.floor(g * 255), 
            math.floor(b * 255), 
            chars[i])
    end
    
    return result
end

-- ⭐ 简易右下角通知系统
local NotificationLibrary = {}
function NotificationLibrary:Notification(data)
    local Title = data.Title or "通知"
    local Text = data.Text or ""
    local Duration = data.Duration or 3
    local Icon = data.Icon or ""
    
    -- 创建通知GUI
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "NotificationGui"
    ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    
    local Frame = Instance.new("Frame")
    Frame.Name = "NotificationFrame"
    Frame.Size = UDim2.new(0, 300, 0, 80)
    Frame.Position = UDim2.new(1, -320, 1, -100)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame.BackgroundTransparency = 0.2
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = Frame
    
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 100, 100)
    UIStroke.Thickness = 1.5
    UIStroke.Parent = Frame
    
    -- 图标（如果有）
    if Icon ~= "" then
        local IconImage = Instance.new("ImageLabel")
        IconImage.Name = "Icon"
        IconImage.Size = UDim2.new(0, 40, 0, 40)
        IconImage.Position = UDim2.new(0, 15, 0.5, -20)
        IconImage.BackgroundTransparency = 1
        IconImage.Image = Icon
        IconImage.Parent = Frame
    end
    
    -- 标题
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "Title"
    TitleLabel.Size = UDim2.new(1, -70, 0, 25)
    TitleLabel.Position = UDim2.new(0, 60, 0, 12)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = Title
    TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleLabel.TextSize = 16
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Frame
    
    -- 内容
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Text"
    TextLabel.Size = UDim2.new(1, -70, 0, 25)
    TextLabel.Position = UDim2.new(0, 60, 0, 40)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = Text
    TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel.TextSize = 13
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Frame
    
    -- 动画：从右侧滑入
    Frame.Position = UDim2.new(1, 0, 1, -100)
    Frame:TweenPosition(
        UDim2.new(1, -320, 1, -100),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        0.5,
        true
    )
    
    -- 持续时间后消失
    task.delay(Duration, function()
        Frame:TweenPosition(
            UDim2.new(1, 0, 1, -100),
            Enum.EasingDirection.In,
            Enum.EasingStyle.Quad,
            0.5,
            true,
            function()
                ScreenGui:Destroy()
            end
        )
    end)
end

local Window = WindUI:CreateWindow({
    Title = gradient("自然灾害模拟器", Color3.fromHex("#8B0000"), Color3.fromHex("#FF4500")),
    Author = gradient("AI", Color3.fromHex("#FF6347"), Color3.fromHex("#FFD700")),
    Icon = "rbxassetid://8732036547",
    IconThemed = true,
    Folder = "NaturalDisasterHub",
    Size = UDim2.fromOffset(320, 290),
    Transparent = true,
    Theme = "Sky",
    SideBarWidth = 200,
    HideSearchBar = false,
    ScrollBarEnabled = true,
})

Window:EditOpenButton({
    Title = "打开灾害模拟器",
    Icon = "cloud-lightning",
    CornerRadius = UDim.new(0, 8),
    StrokeThickness = 3,
    Color = ColorSequence.new(
        Color3.fromHex("8B0000"),
        Color3.fromHex("FF4500")
    ),
    Draggable = true,
})

-- 初始UI：只有信息标签
local InfoTab = Window:Tab({ Title = gradient("加载脚本", Color3.fromHex("#FFFFFF"), Color3.fromHex("#FFD700")), Icon = "download" })

InfoTab:Section({Title = "脚本加载"})

InfoTab:Paragraph({
    Title = "加载脚本",
    Desc = "点击下方按钮加载完整脚本",
    Image = "rbxassetid://8732036547",
    ImageSize = 42,
    ThumbnailSize = 120
})

-- 加载按钮
InfoTab:Button({
    Title = "加载脚本",
    Callback = function() 
        print("正在加载脚本...")
        
        wait(0.5)
        
        -- ⭐ 加载完成后显示完整UI
        local Tabs = {
            InfoTab = Window:Tab({ Title = gradient("信息", Color3.fromHex("#FFFFFF"), Color3.fromHex("#FFD700")), Icon = "info" }),
            MainFunctionTab = Window:Tab({ Title = gradient("主要功能", Color3.fromHex("#FFFFFF"), Color3.fromHex("#00FF00")), Icon = "star" }),
            PredictTab = Window:Tab({ Title = gradient("预测灾害", Color3.fromHex("#FFFFFF"), Color3.fromHex("#FF4500")), Icon = "cloud-rain" }),
            TeleportTab = Window:Tab({ Title = gradient("传送功能", Color3.fromHex("#FFFFFF"), Color3.fromHex("#00BFFF")), Icon = "rbxassetid://8732036547" }),
            BlackHoleTab = Window:Tab({ Title = gradient("神秘黑洞", Color3.fromHex("#FFFFFF"), Color3.fromHex("#8B00FF")), Icon = "rbxassetid://8732036547" }),
            SettingsTab = Window:Tab({ Title = gradient("设置", Color3.fromHex("#FFFFFF"), Color3.fromHex("#00CED1")), Icon = "settings" }),
        }
        
        -- 信息选项卡
        Tabs.InfoTab:Section({Title = "脚本信息"})
        Tabs.InfoTab:Paragraph({
            Title = "自然灾害模拟器",
            Desc = "体验各种自然灾害，感受大自然的威力！",
            Image = "rbxassetid://8732036547",
            ImageSize = 42,
            ThumbnailSize = 120
        })
        Tabs.InfoTab:Paragraph({
            Title = "更新日志",
            Desc = "v1.0.0 - 初始版本发布\n- 添加多种自然灾害\n- 优化UI界面\n- 修复已知问题",
            Image = "rbxassetid://8732036547",
            ImageSize = 42,
            ThumbnailSize = 120
        })
        
        -- ⭐ 主要功能选项卡
        local LocalPlayer = game.Players.LocalPlayer
        local RunService = game:GetService("RunService")
        
        Tabs.MainFunctionTab:Section({Title = "界面功能"})
        
        -- 地图投票用户界面
        Tabs.MainFunctionTab:Toggle({
            Title = "地图投票用户界面",
            Description = "Map Voting UI",
            Default = false,
            Callback = function(ToggleValue)
                local CurrentPlayer = game.Players.LocalPlayer
                if CurrentPlayer and (CurrentPlayer.PlayerGui and CurrentPlayer.PlayerGui.MainGui) then
                    local MapVotePage = CurrentPlayer.PlayerGui.MainGui:FindFirstChild("MapVotePage")
                    if MapVotePage then
                        MapVotePage.Visible = ToggleValue
                    else
                        warn("在MainGui中找不到MapVotePage")
                    end
                else
                    warn("找不到MainGui或PlayerGui")
                end
            end
        })
        
        Tabs.MainFunctionTab:Section({Title = "角色功能"})
        
        -- 刹除跌落伤害
        local FallDamageConnection = nil
        local CharacterAddedConnection = nil
        
        local function SetupFallDamageProtection(Character)
            local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
            if HumanoidRootPart then
                if FallDamageConnection then
                    FallDamageConnection:Disconnect()
                    FallDamageConnection = nil
                end
                FallDamageConnection = RunService.Heartbeat:Connect(function()
                    if HumanoidRootPart.Parent then
                        local CurrentVelocity = HumanoidRootPart.AssemblyLinearVelocity
                        HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                        RunService.RenderStepped:Wait()
                        HumanoidRootPart.AssemblyLinearVelocity = CurrentVelocity
                    else
                        FallDamageConnection:Disconnect()
                        FallDamageConnection = nil
                    end
                end)
            end
        end
        
        Tabs.MainFunctionTab:Toggle({
            Title = "刹除跌落伤害",
            Description = "",
            Default = false,
            Callback = function(ToggleValue)
                if ToggleValue then
                    SetupFallDamageProtection(LocalPlayer.Character)
                    if not CharacterAddedConnection then
                        CharacterAddedConnection = LocalPlayer.CharacterAdded:Connect(SetupFallDamageProtection)
                    end
                    NotificationLibrary:Notification({
                        Title = "主要功能",
                        Text = "刹除跌落伤害 已开启",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                else
                    if FallDamageConnection then
                        FallDamageConnection:Disconnect()
                        FallDamageConnection = nil
                    end
                    if CharacterAddedConnection then
                        CharacterAddedConnection:Disconnect()
                        CharacterAddedConnection = nil
                    end
                    NotificationLibrary:Notification({
                        Title = "主要功能",
                        Text = "刹除跌落伤害 已关闭",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                end
            end
        })
        
        Tabs.MainFunctionTab:Section({Title = "天气控制"})
        
        -- 刹除暴风雪和沙尘暴
        Tabs.MainFunctionTab:Toggle({
            Title = "刹除暴风雪和沙尘暴",
            Description = "移除天气特效界面",
            Default = false,
            Callback = function(ToggleValue)
                _G.RemoveWeatherEffects = ToggleValue
                if ToggleValue then
                    if game.Players.LocalPlayer.PlayerGui:FindFirstChild("BlizzardGui") then
                        game.Players.LocalPlayer.PlayerGui.BlizzardGui:destroy()
                    end
                    if game.Players.LocalPlayer.PlayerGui:FindFirstChild("SandStormGui") then
                        game.Players.LocalPlayer.PlayerGui.SandStormGui:destroy()
                    end
                    if not _G.WeatherEffectConnection then
                        _G.WeatherEffectConnection = game:GetService("RunService").Heartbeat:Connect(function()
                            if _G.RemoveWeatherEffects then
                                if game.Players.LocalPlayer.PlayerGui:FindFirstChild("BlizzardGui") then
                                    game.Players.LocalPlayer.PlayerGui.BlizzardGui:destroy()
                                end
                                if game.Players.LocalPlayer.PlayerGui:FindFirstChild("SandStormGui") then
                                    game.Players.LocalPlayer.PlayerGui.SandStormGui:destroy()
                                end
                            elseif _G.WeatherEffectConnection then
                                _G.WeatherEffectConnection:Disconnect()
                                _G.WeatherEffectConnection = nil
                            end
                        end)
                    end
                    NotificationLibrary:Notification({
                        Title = "主要功能",
                        Text = "刹除暴风雪和沙尘暴 已开启",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                else
                    _G.RemoveWeatherEffects = false
                    if _G.WeatherEffectConnection then
                        _G.WeatherEffectConnection:Disconnect()
                        _G.WeatherEffectConnection = nil
                    end
                    NotificationLibrary:Notification({
                        Title = "主要功能",
                        Text = "刹除暴风雪和沙尘暴 已关闭",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                end
            end
        })
        
        -- ⭐ 传送功能选项卡
        Tabs.TeleportTab:Section({Title = "传送点"})
        
        Tabs.TeleportTab:Button({
            Title = "传送到地图",
            Icon = "map",
            Callback = function()
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-115.828506, 65.4863434, 18.8461514, 0.00697017973, 0.0789371505, -0.996855199, -3.13589936e-7, 0.996879458, 0.0789390653, 0.999975681, -0.000549906865, 0.00694845384)
            end
        })
        
        Tabs.TeleportTab:Button({
            Title = "传送到游戏岛",
            Icon = "island",
            Callback = function()
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-83.5, 38.5, -27.5, -1, 0, 0, 0, 1, 0, 0, 0, -1)
            end
        })
        
        Tabs.TeleportTab:Button({
            Title = "传送到出生塔",
            Icon = "tower",
            Callback = function()
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-279.6720275878906, 180.40802001953125, 340.8188171386719)
            end
        })
        
        -- ⭐ 神秘黑洞选项卡
        Tabs.BlackHoleTab:Section({Title = "黑洞脚本"})
        
        Tabs.BlackHoleTab:Paragraph({
            Title = "［皮脚本］黑洞脚本",
            Desc = "点击下方按钮加载黑洞脚本\n可以在游戏中制造黑洞效果",
            Image = "rbxassetid://8732036547",
            ImageSize = 42,
            ThumbnailSize = 120
        })
        
        Tabs.BlackHoleTab:Button({
            Title = "加载黑洞脚本",
            Icon = "zap",
            Callback = function()
                loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/%F0%9F%98%A1%F0%9F%98%A1%F0%9F%98%A1blackhole.lua"))()
            end
        })
        
        -- ⭐ 预测灾害选项卡
        Tabs.PredictTab:Section({Title = "预测灾害"})
        
        local LastDisasterType = ""
        local DisasterDetectionEnabled = false
        local NotificationDisasterEnabled = false
        local LastNotificationDisaster = ""
        
        local DisasterParagraph = Tabs.PredictTab:Paragraph({
            Title = "预测灾难",
            Desc = "当前灾难: 无",
            Image = "star",
            ImageSize = 20,
            Color = "White"
        })
        
        Tabs.PredictTab:Toggle({
            Title = "预测灾害文字显示",
            Description = "",
            Default = false,
            Callback = function(ToggleValue)
                DisasterDetectionEnabled = ToggleValue
                if ToggleValue then
                    DisasterParagraph:SetDesc("当前灾难: 检测中...")
                else
                    DisasterParagraph:SetDesc("当前灾难: 已关闭")
                end
                LastDisasterType = ""
                while wait(1) and DisasterDetectionEnabled do
                    local CurrentPlayer = game.Players.LocalPlayer
                    if CurrentPlayer then
                        local PlayerDisplayName = CurrentPlayer.DisplayName
                        local PlayerWorkspaceModel = workspace:FindFirstChild(PlayerDisplayName)
                        if PlayerWorkspaceModel then
                            local SurvivalTagValue = PlayerWorkspaceModel:FindFirstChild("SurvivalTag")
                            if SurvivalTagValue then
                                local DisasterEnglishName = SurvivalTagValue.Value
                                local DisasterChineseName = DisasterEnglishName == "Blizzard" and "暴风雪" or (DisasterEnglishName == "Sandstorm" and "沙尘暴" or (DisasterEnglishName == "Tornado" and "龙卷风" or (DisasterEnglishName == "Volcanic Eruption" and "火山" or (DisasterEnglishName == "Flash Flood" and "洪水" or (DisasterEnglishName == "Deadly Virus" and "病毒" or (DisasterEnglishName == "Tsunami" and "海啸" or (DisasterEnglishName == "Acid Rain" and "酸雨" or (DisasterEnglishName == "Fire" and "火焰" or (DisasterEnglishName == "Meteor Shower" and "流星雨" or (DisasterEnglishName == "Earthquake" and "地震" or (DisasterEnglishName == "Thunder Storm" and "暴风雨" or "未知灾难")))))))))))
                                if DisasterChineseName ~= "" and DisasterEnglishName ~= LastDisasterType then
                                    DisasterParagraph:SetDesc("当前灾难: " .. DisasterChineseName)
                                    LastDisasterType = DisasterEnglishName
                                end
                            else
                                DisasterParagraph:SetDesc("当前灾难: 无标签")
                            end
                        else
                            DisasterParagraph:SetDesc("当前灾难: 未找到玩家对象")
                        end
                    else
                        DisasterParagraph:SetDesc("当前灾难: 玩家不存在")
                    end
                end
            end
        })
        
        Tabs.PredictTab:Toggle({
            Title = "预测灾害通知提醒",
            Description = "",
            Default = false,
            Callback = function(ToggleValue)
                NotificationDisasterEnabled = ToggleValue
                if ToggleValue then
                    NotificationLibrary:Notification({
                        Title = "预测灾害",
                        Text = "预测灾害通知 已开启",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                else
                    NotificationLibrary:Notification({
                        Title = "预测灾害",
                        Text = "预测灾害通知 已关闭",
                        Icon = "rbxassetid://8732036547",
                        Duration = 3
                    })
                end
                LastNotificationDisaster = ""
                while wait(1) and NotificationDisasterEnabled do
                    local CurrentPlayer = game.Players.LocalPlayer
                    if CurrentPlayer then
                        local PlayerDisplayName = CurrentPlayer.DisplayName
                        local PlayerWorkspaceModel = workspace:FindFirstChild(PlayerDisplayName)
                        local SurvivalTagValue = PlayerWorkspaceModel and PlayerWorkspaceModel:FindFirstChild("SurvivalTag")
                        if SurvivalTagValue then
                            local DisasterEnglishName = SurvivalTagValue.Value
                            local DisasterNotificationText = DisasterEnglishName == "Blizzard" and "本局灾害：暴风雪" or (DisasterEnglishName == "Sandstorm" and "本局灾害：沙尘暴" or (DisasterEnglishName == "Tornado" and "本局灾害：龙卷风" or (DisasterEnglishName == "Volcanic Eruption" and "本局灾害：火山" or (DisasterEnglishName == "Flash Flood" and "本局灾害：洪水" or (DisasterEnglishName == "Deadly Virus" and "本局灾害：病毒" or (DisasterEnglishName == "Tsunami" and "本局灾害：海啸" or (DisasterEnglishName == "Acid Rain" and "本局灾害：酸雨" or (DisasterEnglishName == "Fire" and "本局灾害：火焰" or (DisasterEnglishName == "Meteor Shower" and "本局灾害：流星雨" or (DisasterEnglishName == "Earthquake" and "本局灾害：地震" or (DisasterEnglishName == "Thunder Storm" and "本局灾害：暴风雨" or "")))))))))))
                            if DisasterNotificationText ~= "" and DisasterEnglishName ~= LastNotificationDisaster then
                                NotificationLibrary:Notification({
                                    Title = "预测灾害",
                                    Text = DisasterNotificationText,
                                    Icon = "rbxassetid://8732036547",
                                    Duration = 3
                                })
                                LastNotificationDisaster = DisasterEnglishName
                            end
                        end
                    end
                end
            end
        })
        
        -- 设置选项卡
        Tabs.SettingsTab:Section({Title = "视觉效果"})
        Tabs.SettingsTab:Toggle({
            Title = "启用粒子效果",
            Icon = "sparkles",
            Value = true,
            Callback = function(state) 
                print("粒子效果: " .. tostring(state))
            end
        })
        
        Tabs.SettingsTab:Toggle({
            Title = "启用屏幕震动",
            Icon = "maximize",
            Value = true,
            Callback = function(state) 
                print("屏幕震动: " .. tostring(state))
            end
        })
        
        Tabs.SettingsTab:Section({Title = "音效设置"})
        Tabs.SettingsTab:Toggle({
            Title = "启用灾害音效",
            Icon = "volume-2",
            Value = true,
            Callback = function(state) 
                print("灾害音效: " .. tostring(state))
            end
        })
        
        Tabs.SettingsTab:Slider({
            Title = "音效音量",
            Value = {Min = 0, Max = 100, Default = 50},
            Callback = function(value) 
                print("音量设置为: " .. value .. "%")
            end
        })
        
        Tabs.SettingsTab:Section({Title = "玩家设置"})
        Tabs.SettingsTab:Input({
            Title = "玩家名称",
            Value = "Player",
            Placeholder = "输入玩家名称",
            Callback = function(input) 
                print("玩家名称设置为: " .. input)
            end
        })
        
        Tabs.SettingsTab:Colorpicker({
            Title = "灾害警告颜色",
            Callback = function(color) 
                print("警告颜色设置: R:" .. math.floor(color.R*255) .. " G:" .. math.floor(color.G*255) .. " B:" .. math.floor(color.B*255))
            end
        })
        
        print("脚本加载完成！完整UI已显示")
    end
})

print("加载脚本UI已就绪！")