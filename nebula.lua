--// Cool Blank Client GUI (Roblox)
--// Put this in StarterPlayerScripts (LocalScript)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local playerGui = plr:WaitForChild("PlayerGui")

--// ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "CoolClientGUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

--// Blur Effect (optional)
local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = game:GetService("Lighting")

--// Main Frame
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 650, 0, 400)
main.Position = UDim2.new(0.5, -325, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
main.BorderSizePixel = 0
main.Visible = true
main.Parent = gui

--// Round Corners
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = main

--// Outline Glow
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(140, 80, 255)
stroke.Transparency = 0.2
stroke.Parent = main

--// Shadow
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.Size = UDim2.new(1, 40, 1, 40)
shadow.Position = UDim2.new(0, -20, 0, -20)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.4
shadow.ZIndex = 0
shadow.Parent = main

--// Top Bar
local topbar = Instance.new("Frame")
topbar.Name = "TopBar"
topbar.Size = UDim2.new(1, 0, 0, 45)
topbar.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
topbar.BorderSizePixel = 0
topbar.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 14)
topCorner.Parent = topbar

--// Fix corner cut (overlay)
local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 20)
topFix.Position = UDim2.new(0, 0, 1, -10)
topFix.BackgroundColor3 = topbar.BackgroundColor3
topFix.BorderSizePixel = 0
topFix.Parent = topbar

--// Client Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -120, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Nebula Client"
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topbar

--// Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "Close"
closeBtn.Size = UDim2.new(0, 35, 0, 30)
closeBtn.Position = UDim2.new(1, -45, 0.5, -15)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BorderSizePixel = 0
closeBtn.Parent = topbar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

--// Minimize Button
local miniBtn = Instance.new("TextButton")
miniBtn.Name = "Minimize"
miniBtn.Size = UDim2.new(0, 35, 0, 30)
miniBtn.Position = UDim2.new(1, -90, 0.5, -15)
miniBtn.BackgroundColor3 = Color3.fromRGB(80, 160, 255)
miniBtn.Text = "-"
miniBtn.Font = Enum.Font.GothamBold
miniBtn.TextSize = 20
miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
miniBtn.BorderSizePixel = 0
miniBtn.Parent = topbar

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(0, 8)
miniCorner.Parent = miniBtn

--// Sidebar
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 160, 1, -45)
sidebar.Position = UDim2.new(0, 0, 0, 45)
sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 30)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

--// Sidebar stroke
local sideStroke = Instance.new("UIStroke")
sideStroke.Thickness = 1
sideStroke.Color = Color3.fromRGB(140, 80, 255)
sideStroke.Transparency = 0.7
sideStroke.Parent = sidebar

--// Sidebar layout
local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = sidebar

local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 15)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingRight = UDim.new(0, 10)
pad.Parent = sidebar

--// Content Area
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -160, 1, -45)
content.Position = UDim2.new(0, 160, 0, 45)
content.BackgroundColor3 = Color3.fromRGB(12, 12, 22)
content.BorderSizePixel = 0
content.Parent = main

--// Search Bar
local searchBox = Instance.new("TextBox")
searchBox.Name = "Search"
searchBox.Size = UDim2.new(1, -30, 0, 35)
searchBox.Position = UDim2.new(0, 15, 0, 15)
searchBox.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
searchBox.PlaceholderText = "Search Modules..."
searchBox.Text = ""
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 14
searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
searchBox.BorderSizePixel = 0
searchBox.Parent = content

local searchCorner = Instance.new("UICorner")
searchCorner.CornerRadius = UDim.new(0, 10)
searchCorner.Parent = searchBox

local searchStroke = Instance.new("UIStroke")
searchStroke.Thickness = 1
searchStroke.Color = Color3.fromRGB(140, 80, 255)
searchStroke.Transparency = 0.7
searchStroke.Parent = searchBox

--// Modules Panel (Blank Area)
local modulesPanel = Instance.new("Frame")
modulesPanel.Name = "ModulesPanel"
modulesPanel.Size = UDim2.new(1, -30, 1, -90)
modulesPanel.Position = UDim2.new(0, 15, 0, 60)
modulesPanel.BackgroundColor3 = Color3.fromRGB(16, 16, 28)
modulesPanel.BorderSizePixel = 0
modulesPanel.Parent = content

local modulesCorner = Instance.new("UICorner")
modulesCorner.CornerRadius = UDim.new(0, 12)
modulesCorner.Parent = modulesPanel

local modulesStroke = Instance.new("UIStroke")
modulesStroke.Thickness = 1
modulesStroke.Color = Color3.fromRGB(140, 80, 255)
modulesStroke.Transparency = 0.8
modulesStroke.Parent = modulesPanel

--// Bottom Bar
local bottomBar = Instance.new("TextLabel")
bottomBar.Name = "BottomInfo"
bottomBar.Size = UDim2.new(1, -30, 0, 25)
bottomBar.Position = UDim2.new(0, 15, 1, -30)
bottomBar.BackgroundTransparency = 1
bottomBar.Text = "FPS: 60   |   Ping: 40ms   |   Build: v1.0"
bottomBar.Font = Enum.Font.Gotham
bottomBar.TextSize = 12
bottomBar.TextColor3 = Color3.fromRGB(170, 170, 170)
bottomBar.TextXAlignment = Enum.TextXAlignment.Left
bottomBar.Parent = content

--// Sidebar Button Maker
local function makeCategory(text)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 38)
	btn.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
	btn.Text = text
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 14
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.BorderSizePixel = 0
	btn.Parent = sidebar

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 10)
	c.Parent = btn

	local st = Instance.new("UIStroke")
	st.Thickness = 1
	st.Color = Color3.fromRGB(140, 80, 255)
	st.Transparency = 0.8
	st.Parent = btn

	-- Hover glow effect
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(140, 80, 255)
		}):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = Color3.fromRGB(25, 25, 45)
		}):Play()
	end)

	return btn
end

--// Add categories
makeCategory("Combat")
makeCategory("Movement")
makeCategory("Render")
makeCategory("Player")
makeCategory("Misc")
makeCategory("Settings")

--// Dragging system
local dragging = false
local dragStart, startPos

topbar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)

topbar.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

--// Open Animation
main.BackgroundTransparency = 1
stroke.Transparency = 1
topbar.BackgroundTransparency = 1
sidebar.BackgroundTransparency = 1
content.BackgroundTransparency = 1

TweenService:Create(blur, TweenInfo.new(0.4), {Size = 12}):Play()
TweenService:Create(main, TweenInfo.new(0.4), {BackgroundTransparency = 0}):Play()
TweenService:Create(stroke, TweenInfo.new(0.4), {Transparency = 0.2}):Play()
TweenService:Create(topbar, TweenInfo.new(0.4), {BackgroundTransparency = 0}):Play()
TweenService:Create(sidebar, TweenInfo.new(0.4), {BackgroundTransparency = 0}):Play()
TweenService:Create(content, TweenInfo.new(0.4), {BackgroundTransparency = 0}):Play()

--// Close button
closeBtn.MouseButton1Click:Connect(function()
	TweenService:Create(blur, TweenInfo.new(0.3), {Size = 0}):Play()
	TweenService:Create(main, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
	TweenService:Create(stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()

	wait(0.3)
	gui:Destroy()
	blur:Destroy()
end)

--// Minimize button
local minimized = false
miniBtn.MouseButton1Click:Connect(function()
	minimized = not minimized

	if minimized then
		TweenService:Create(main, TweenInfo.new(0.25), {Size = UDim2.new(0, 650, 0, 45)}):Play()
	else
		TweenService:Create(main, TweenInfo.new(0.25), {Size = UDim2.new(0, 650, 0, 400)}):Play()
	end
end)
