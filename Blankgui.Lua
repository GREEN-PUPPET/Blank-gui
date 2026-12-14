local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local guiName = "BlankBlackGui"

-- Remove previous instance so re-executing replaces it cleanly
local existingParent = (pcall(function() return CoreGui end) and CoreGui) or playerGui
if existingParent:FindFirstChild(guiName) then
	existingParent[guiName]:Destroy()
end
if playerGui:FindFirstChild(guiName) then
	playerGui[guiName]:Destroy()
end

-- BEAR (Alpha) map names (edit or add any others here)
local mapList = {
	"Monochrome",
	"Yorick's Resting Place",
	"Haunted Mansion",
	"Undead Coming",
	"Cheese Factory",
	"Labyrinth",
	"Purgatory",
	"Obby",
	"City",
	"Forest",
	"Arcade",
	"Desert",
	"Laboratory"
}
local selectedMap = mapList[1]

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
mainFrame.Size = UDim2.fromOffset(260, 235)
mainFrame.Position = UDim2.new(0.5, -130, 0.5, -117)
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
titleLabel.Text = "BEAR Map Voter"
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

-- Body container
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

-- Scrollable list of maps
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "MapScroll"
scrollFrame.Size = UDim2.new(1, -12, 1, -66)
scrollFrame.Position = UDim2.fromOffset(6, 6)
scrollFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 4
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(70, 70, 80)
scrollFrame.CanvasSize = UDim2.fromOffset(0, 0)
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollFrame.Parent = bodyFrame

local scrollCorner = Instance.new("UICorner")
scrollCorner.CornerRadius = UDim.new(0, 5)
scrollCorner.Parent = scrollFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scrollFrame

local listPadding = Instance.new("UIPadding")
listPadding.PaddingTop = UDim.new(0, 4)
listPadding.PaddingBottom = UDim.new(0, 4)
listPadding.PaddingLeft = UDim.new(0, 4)
listPadding.PaddingRight = UDim.new(0, 4)
listPadding.Parent = scrollFrame

-- Action button & status bar at bottom
local tpButton = Instance.new("TextButton")
tpButton.Name = "TpVoteButton"
tpButton.Size = UDim2.new(1, -12, 0, 30)
tpButton.Position = UDim2.new(0, 6, 1, -54)
tpButton.BackgroundColor3 = Color3.fromRGB(36, 36, 44)
tpButton.BorderSizePixel = 0
tpButton.Text = "TP to Vote: " .. selectedMap
tpButton.TextColor3 = Color3.fromRGB(235, 235, 242)
tpButton.TextSize = 12
tpButton.Font = Enum.Font.GothamBold
tpButton.TextTruncate = Enum.TextTruncate.AtEnd
tpButton.Parent = bodyFrame

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 5)
tpCorner.Parent = tpButton

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, -12, 0, 18)
statusLabel.Position = UDim2.new(0, 6, 1, -21)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Select a map and press TP"
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 162)
statusLabel.TextSize = 11
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
statusLabel.Parent = bodyFrame

-- Populate map buttons
local itemButtons = {}
local function refreshSelection()
	for name, btn in pairs(itemButtons) do
		if name == selectedMap then
			btn.BackgroundColor3 = Color3.fromRGB(52, 52, 64)
			btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		else
			btn.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
			btn.TextColor3 = Color3.fromRGB(190, 190, 200)
		end
	end
	tpButton.Text = "TP to Vote: " .. selectedMap
end

for i, mapName in ipairs(mapList) do
	local btn = Instance.new("TextButton")
	btn.Name = "Map_" .. i
	btn.LayoutOrder = i
	btn.Size = UDim2.new(1, 0, 0, 24)
	btn.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
	btn.BorderSizePixel = 0
	btn.Text = "  " .. mapName
	btn.TextColor3 = Color3.fromRGB(190, 190, 200)
	btn.TextSize = 12
	btn.Font = Enum.Font.Gotham
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = scrollFrame

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 4)
	c.Parent = btn

	btn.MouseButton1Click:Connect(function()
		selectedMap = mapName
		refreshSelection()
	end)

	itemButtons[mapName] = btn
end
refreshSelection()

-- Find matching vote pad in Workspace and TP once
local function findVotePad(targetName)
	local lowerTarget = string.lower(targetName)

	-- 1. Look for TextLabels/SurfaceGuis showing the map name near a vote pad
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("TextLabel") and string.find(string.lower(obj.Text), lowerTarget, 1, true) then
			local parentModel = obj:FindFirstAncestorOfClass("Model") or obj.Parent
			if parentModel then
				local pad = parentModel:FindFirstChildWhichIsA("BasePart", true)
				if pad then
					return pad
				end
			end
		end
	end

	-- 2. Fallback: look for any Part/Model named after the map
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and string.find(string.lower(obj.Name), lowerTarget, 1, true) then
			return obj
		end
	end

	return nil
end

tpButton.MouseButton1Click:Connect(function()
	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	if not hrp then
		statusLabel.Text = "Character not ready"
		return
	end

	local targetPad = findVotePad(selectedMap)
	if targetPad then
		hrp.CFrame = targetPad.CFrame + Vector3.new(0, 3.5, 0)
		statusLabel.Text = "TP'd to: " .. selectedMap
	else
		statusLabel.Text = "Vote pad not found (is voting active?)"
	end
end)

-- Dragging logic (touch + mouse)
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

UserInputService.InputChanged:Connect
