local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local guiName = "BlankBlackGui"

-- Remove any previous instance so re-executing doesn't stack duplicate windows
local existingParent = (pcall(function() return CoreGui end) and CoreGui) or playerGui
if existingParent:FindFirstChild(guiName) then
	existingParent[guiName]:Destroy()
end
if playerGui:FindFirstChild(guiName) then
	playerGui[guiName]:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = guiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local attached = pcall(function()
	screenGui.Parent = CoreGui
end)
if not attached then
	screenGui.Parent = playerGui
end

-- Main dark window
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(260, 170)
mainFrame.Position = UDim2.new(0.5, -130, 0.5, -85)
mainFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(42, 42, 48)
mainStroke.Thickness = 1
mainStroke.Parent = mainFrame

-- Drag bar at top
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 32)
topBar.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
topBar.BorderSizePixel = 0
topBar.Active = true
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = topBar

-- Square off bottom corners of top bar so it meets the body cleanly
local topFill = Instance.new("Frame")
topFill.Size = UDim2.new(1, 0, 0, 10)
topFill.Position = UDim2.new(0, 0, 1, -10)
topFill.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
topFill.BorderSizePixel = 0
topFill.Parent = topBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -44, 1, 0)
titleLabel.Position = UDim2.fromOffset(10, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Blank GUI"
titleLabel.TextColor3 = Color3.fromRGB(220, 220, 228)
titleLabel.TextSize = 13
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.fromOffset(26, 22)
toggleBtn.Position = UDim2.new(1, -32, 0.5, -11)
toggleBtn.BackgroundColor3 = Color3.fromRGB(34, 34, 40)
toggleBtn.BorderSizePixel = 0
toggleBtn.Text = "-"
toggleBtn.TextColor3 = Color3.fromRGB(220, 220, 228)
toggleBtn.TextSize = 15
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = topBar

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 5)
toggleCorner.Parent = toggleBtn

-- Blank dark body area for future controls
local bodyFrame = Instance.new("Frame")
bodyFrame.Name = "BodyFrame"
bodyFrame.Size = UDim2.new(1, -16, 1, -44)
bodyFrame.Position = UDim2.fromOffset(8, 38)
bodyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
bodyFrame.BorderSizePixel = 0
bodyFrame.Parent = mainFrame

local bodyCorner = Instance.new("UICorner")
bodyCorner.CornerRadius = UDim.new(0, 6)
bodyCorner.Parent = bodyFrame

-- Dragging logic supporting both touch and mouse
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function updateDrag(input)
	local delta = input.Position - dragStart
	mainFrame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

topBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
		dragInput = input

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

topBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		updateDrag(input)
	end
end)

-- Collapse / expand toggle
local collapsed = false
local fullSize = mainFrame.Size
local collapsedSize = UDim2.fromOffset(mainFrame.Size.X.Offset, 32)

toggleBtn.MouseButton1Click:Connect(function()
	collapsed = not collapsed
	bodyFrame.Visible = not collapsed
	mainFrame.Size = collapsed and collapsedSize or fullSize
	toggleBtn.Text = collapsed and "+" or "-"
end)
